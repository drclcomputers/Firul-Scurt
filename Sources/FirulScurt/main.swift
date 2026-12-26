// Copyright (c) 2026 @drclcomputers. All rights reserved.
//
// This work is licensed under the terms of the MIT license.
// For a copy, see <https://opensource.org/licenses/MIT>.

import AVFoundation
import AppKit
import Core
import SpriteKit

// The Mac shell. Everything about the game itself lives in the Core target;
// this file shows its 640x360 picture through SpriteKit, plays its sounds and feeds it input.

// MARK: - Sound
final class SoundOut {
    private let engine = AVAudioEngine()
    private let format = AVAudioFormat(standardFormatWithSampleRate: Synth.rate, channels: 1)!
    private var players: [AVAudioPlayerNode] = []
    private var nextPlayer = 0
    private let music = AVAudioPlayerNode()
    private var effects: [Sfx: AVAudioPCMBuffer] = [:]
    private var voices: [Int: AVAudioPCMBuffer] = [:]
    private var tracks: [Track: AVAudioPCMBuffer] = [:]
    private var wanted = Track.none, playing = Track.none
    private var musicVolume: Float = 0
    var muted = false

    init() {
        for _ in 0..<14 {
            let p = AVAudioPlayerNode()
            engine.attach(p)
            engine.connect(p, to: engine.mainMixerNode, format: format)
            players.append(p)
        }
        engine.attach(music)
        engine.connect(music, to: engine.mainMixerNode, format: format)
        for s in Sfx.allCases { effects[s] = buffer(Synth.sfx(s)) }
        for i in 0..<Synth.voiceCount { voices[i] = buffer(Synth.voice(i)) }
        try? engine.start()
        // Changing headphones or output device stops the engine; start it again and resume the music.
        _ = NotificationCenter.default.addObserver(
            forName: .AVAudioEngineConfigurationChange, object: engine, queue: .main
        ) { [weak self] _ in
            guard let self = self else { return }
            try? self.engine.start()
            self.playing = .none
        }
        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
            for t in Track.allCases where t != .none {
                let samples = Synth.track(t)
                DispatchQueue.main.async {
                    guard let self = self else { return }
                    self.tracks[t] = self.buffer(samples)
                }
            }
        }
    }
    private func buffer(_ s: [Float]) -> AVAudioPCMBuffer? {
        guard
            let b = AVAudioPCMBuffer(pcmFormat: format, frameCapacity: AVAudioFrameCount(s.count)),
            let ch = b.floatChannelData
        else { return nil }
        b.frameLength = AVAudioFrameCount(s.count)
        for i in 0..<s.count { ch[0][i] = s[i] }
        return b
    }
    func handle(_ cue: Cue) {
        switch cue {
        case .music(let t): wanted = t
        case .sfx(let s, let volume): play(effects[s], volume * 0.8)
        case .voice(let i, let volume): play(voices[i], volume * 0.8)
        }
    }
    private func play(_ b: AVAudioPCMBuffer?, _ volume: Float) {
        guard !muted, engine.isRunning, let b = b else { return }
        let p = players[nextPlayer]
        nextPlayer = (nextPlayer + 1) % players.count
        p.stop()
        p.volume = volume
        p.scheduleBuffer(b, at: nil, options: [], completionHandler: nil)
        p.play()
    }
    /// Called every frame: cross-fades between tracks.
    func tick(_ dt: Double) {
        guard engine.isRunning else { return }
        let step = Float(dt) * 1.2
        if playing != wanted {
            musicVolume = max(0, musicVolume - step)
            if musicVolume <= 0 || playing == .none {
                music.stop()
                if wanted == .none {
                    playing = .none
                } else if let b = tracks[wanted] {
                    music.scheduleBuffer(b, at: nil, options: [.loops], completionHandler: nil)
                    music.play()
                    playing = wanted
                    musicVolume = 0
                }
            }
        } else {
            musicVolume = min(0.8, musicVolume + step)
        }
        music.volume = muted ? 0 : musicVolume
    }
}

// MARK: - Picture and input
final class SwitchboardScene: SKScene {
    let game: Game
    let sound = SoundOut()
    private let picture = SKSpriteNode()
    private let lines = SKSpriteNode()
    private var last: TimeInterval = 0
    private let space = CGColorSpace(name: CGColorSpace.sRGB)!

    init(_ g: Game) {
        game = g
        super.init(size: CGSize(width: Game.W * 2, height: Game.H * 2))
    }
    required init?(coder: NSCoder) { fatalError("not used") }

    override func didMove(to view: SKView) {
        scaleMode = .resizeFill
        backgroundColor = .black
        anchorPoint = CGPoint(x: 0.5, y: 0.5)
        var px = [UInt8](repeating: 0, count: 4 * Game.H * 2)  // one column: every second half-row slightly darker
        for y in 0..<(Game.H * 2) where y % 2 == 1 { px[y * 4 + 3] = 44 }
        if let img = image(Data(px), 1, Game.H * 2, .premultipliedLast) {
            let t = SKTexture(cgImage: img)
            t.filteringMode = .nearest
            lines.texture = t
        }
        lines.zPosition = 1
        addChild(picture)
        addChild(lines)
        layout()
    }
    override func didChangeSize(_ oldSize: CGSize) { layout() }
    private func layout() {
        let k = min(size.width / CGFloat(Game.W), size.height / CGFloat(Game.H))
        let s = CGSize(width: CGFloat(Game.W) * k, height: CGFloat(Game.H) * k)
        picture.size = s
        lines.size = s
    }
    private func image(_ d: Data, _ w: Int, _ h: Int, _ alpha: CGImageAlphaInfo) -> CGImage? {
        guard let p = CGDataProvider(data: d as CFData) else { return nil }
        return CGImage(
            width: w, height: h, bitsPerComponent: 8, bitsPerPixel: 32, bytesPerRow: w * 4,
            space: space, bitmapInfo: CGBitmapInfo(rawValue: alpha.rawValue),
            provider: p, decode: nil, shouldInterpolate: false, intent: .defaultIntent)
    }
    override func update(_ now: TimeInterval) {
        let dt = last == 0 ? 1.0 / 60 : min(0.1, now - last)
        last = now
        if let v = view, let w = v.window {
            let p = convertPoint(
                fromView: v.convert(w.mouseLocationOutsideOfEventStream, from: nil))
            let q = pixel(p)
            game.mouse(q.0, q.1)
        }
        game.update(dt)
        game.render()
        let d = Data(bytes: game.canvas.px, count: Game.W * Game.H * 4)
        if let img = image(d, Game.W, Game.H, .noneSkipLast) {
            let t = SKTexture(cgImage: img)
            t.filteringMode = .nearest
            picture.texture = t
        }
        lines.isHidden = !game.scanlines
        sound.muted = !game.sound
        for c in game.cues { sound.handle(c) }
        game.cues.removeAll()
        sound.tick(dt)
        if game.quit { NSApp.terminate(nil) }
    }
    private func pixel(_ p: CGPoint) -> (Int, Int) {
        guard picture.size.width > 0 else { return (0, 0) }
        return (
            Int(((p.x / picture.size.width + 0.5) * CGFloat(Game.W)).rounded(.down)),
            Int(((0.5 - p.y / picture.size.height) * CGFloat(Game.H)).rounded(.down))
        )
    }
    override func mouseDown(with event: NSEvent) {
        let p = pixel(event.location(in: self))
        game.mouse(p.0, p.1)
        game.down(game.mx, game.my)
    }
    override func mouseUp(with event: NSEvent) {
        let p = pixel(event.location(in: self))
        game.mouse(p.0, p.1)
        game.up(game.mx, game.my)
    }
    override func keyDown(with event: NSEvent) {
        if event.keyCode == 49 { game.fast = true }
        if event.isARepeat { return }
        switch event.keyCode {
        case 53: game.key("esc")
        case 36, 76: game.key("enter")
        case 48: game.key("tab")
        case 49: game.key("space")
        case 123: game.key("left")
        case 124: game.key("right")
        default:
            if let c = event.charactersIgnoringModifiers?.lowercased(), !c.isEmpty { game.key(c) }
        }
    }
    override func keyUp(with event: NSEvent) { if event.keyCode == 49 { game.fast = false } }
}

/// The game draws its own pointer, so the system one is hidden over the picture.
final class GameView: SKView {
    private let blank = NSCursor(
        image: NSImage(size: NSSize(width: 16, height: 16), flipped: false) { _ in true },
        hotSpot: .zero)
    override func resetCursorRects() { addCursorRect(bounds, cursor: blank) }
    override var acceptsFirstResponder: Bool { true }
}

// MARK: - App
final class AppDelegate: NSObject, NSApplicationDelegate {
    var window: NSWindow!
    var game: Game!
    func applicationDidFinishLaunching(_ note: Notification) {
        let support = FileManager.default.urls(
            for: .applicationSupportDirectory, in: .userDomainMask
        ).first
        game = Game(saveURL: support?.appendingPathComponent("FirulScurt/save.json"))
        let frame = NSRect(x: 0, y: 0, width: 1280, height: 720)
        window = NSWindow(
            contentRect: frame, styleMask: [.titled, .closable, .miniaturizable, .resizable],
            backing: .buffered, defer: false)
        window.title = "Firul Scurt"
        window.contentAspectRatio = NSSize(width: 16, height: 9)
        window.contentMinSize = NSSize(width: 640, height: 360)
        window.collectionBehavior = [.fullScreenPrimary]
        window.backgroundColor = .black
        window.isReleasedWhenClosed = false
        let view = GameView(frame: frame)
        view.preferredFramesPerSecond = 60
        window.contentView = view
        view.presentScene(SwitchboardScene(game))
        window.center()
        window.makeKeyAndOrderFront(nil)
        window.makeFirstResponder(view)
        NSApp.activate(ignoringOtherApps: true)
    }
    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool { true }
    func applicationDidResignActive(_ note: Notification) {
        game.fast = false
        game.hold()
    }
}

let app = NSApplication.shared
app.setActivationPolicy(.regular)
let menu = NSMenu()
let appItem = NSMenuItem()
let viewItem = NSMenuItem()
let appMenu = NSMenu(title: "Firul Scurt")
let viewMenu = NSMenu(title: "View")
appMenu.addItem(
    withTitle: "Hide Firul Scurt", action: #selector(NSApplication.hide(_:)), keyEquivalent: "h")
appMenu.addItem(
    withTitle: "Quit Firul Scurt", action: #selector(NSApplication.terminate(_:)),
    keyEquivalent: "q")
viewMenu.addItem(
    withTitle: "Toggle Full Screen", action: #selector(NSWindow.toggleFullScreen(_:)),
    keyEquivalent: "f")
appItem.submenu = appMenu
viewItem.submenu = viewMenu
menu.addItem(appItem)
menu.addItem(viewItem)
app.mainMenu = menu
let delegate = AppDelegate()
app.delegate = delegate
app.run()
