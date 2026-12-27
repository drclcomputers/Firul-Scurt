// Copyright (c) 2026 @drclcomputers. All rights reserved.
//
// This work is licensed under the terms of the MIT license.
// For a copy, see <https://opensource.org/licenses/MIT>.

import Foundation

public enum Cue {
    case sfx(Sfx, Float)
    case voice(Int, Float)
    case music(Track)
}

struct Button {
    var x: Int, y: Int, w: Int, h: Int, label: String, on = true
    func hit(_ mx: Int, _ my: Int) -> Bool { on && mx >= x && mx < x + w && my >= y && my < y + h }
    func draw(
        _ c: Canvas, _ g: Game, face: Px = P.brass, hi: Px = P.brassHi, lo: Px = P.brassLo,
        ink: Px = P.ink
    ) {
        let hov = hit(g.mx, g.my)
        if on {
            c.bevel(x, y, w, h, hov ? hi : face, hi, lo)
        } else {
            c.bevel(x, y, w, h, P.greyLo, P.grey, P.ink)
        }
        c.textC(label, x + w / 2, y + (h - 7) / 2, .body, on ? ink : P.black)
    }
}

class Scene {
    unowned let g: Game
    var t = 0.0
    init(_ g: Game) { self.g = g }
    var music: Track { .none }
    func enter() {}
    func update(_ dt: Double) {}
    func draw(_ c: Canvas) {}
    func down(_ x: Int, _ y: Int) {}
    func up(_ x: Int, _ y: Int) {}
    func key(_ k: String) {}
}

struct Settings: Codable {
    var lang = Lang.system, sound = true, scanlines = true
    var endings: [String]? = nil  // ids of the endings reached so far; missing in files from older versions
    var voices: Voices? = nil
    var heard: [String]? = nil  // ambient calls heard in any game, so that the next one starts with others
    static func file(_ save: URL?) -> URL? {
        save?.deletingLastPathComponent().appendingPathComponent("settings.json")
    }
    static func load(_ save: URL?) -> Settings {
        guard let u = file(save) else { return Settings(lang: .en) }
        guard let d = try? Data(contentsOf: u),
            let s = try? JSONDecoder().decode(Settings.self, from: d)
        else { return Settings() }
        return s
    }
    func store(_ save: URL?) {
        guard let u = Settings.file(save), let d = try? JSONEncoder().encode(self) else { return }
        try? FileManager.default.createDirectory(
            at: u.deletingLastPathComponent(), withIntermediateDirectories: true)
        try? d.write(to: u)
    }
}

public final class Game {
    /// Shown on the title screen. For a new release, change it here and in
    /// Support/Info.plist, then push the tag "v" + version.
    public static let version = "1.7"
    public static let build = "11"
    public static let W = 640, H = 360
    public let canvas = Canvas(W, H)
    public var cues: [Cue] = []
    public var state = GameState()
    public var scanlines = true, sound = true, quit = false
    public var voices = Voices.few
    public var mx = 320, my = 180
    public var fast = false  // Space held: conversations run faster
    public internal(set) var endings: [String] = []
    public private(set) var heard: Set<String> = []
    let saveURL: URL?
    var scene: Scene!
    var paused = false
    var fade = 0.0, next: (() -> Scene)?
    var clock = 0.0

    public init(saveURL: URL?, lang: Lang? = nil) {
        self.saveURL = saveURL
        let s = Settings.load(saveURL)
        scanlines = s.scanlines
        sound = s.sound
        endings = s.endings ?? []
        heard = Set(s.heard ?? [])
        voices = s.voices ?? .few
        if lang != Loc.lang || Content.home.isEmpty { Loc.set(lang ?? s.lang) }
        scene = Title(self)
        cues.append(.music(.title))
    }

    func sfx(_ s: Sfx, _ v: Float = 1) { cues.append(.sfx(s, v)) }
    func go(_ f: @escaping () -> Scene) {
        if next == nil {
            next = f
            fade = 0
        }
    }

    // MARK: flow
    func saveSettings() {
        Settings(
            lang: Loc.lang, sound: sound, scanlines: scanlines, endings: endings, voices: voices,
            heard: heard.sorted()
        ).store(saveURL)
    }
    func save() {
        heard.formUnion(state.usedAmbient)
        saveSettings()
        guard let u = saveURL, let d = try? JSONEncoder().encode(state) else { return }
        try? FileManager.default.createDirectory(
            at: u.deletingLastPathComponent(), withIntermediateDirectories: true)
        try? d.write(to: u)
    }
    func loadSave() -> GameState? {
        guard let u = saveURL, let d = try? Data(contentsOf: u) else { return nil }
        return try? JSONDecoder().decode(GameState.self, from: d)
    }
    func clearSave() { if let u = saveURL { try? FileManager.default.removeItem(at: u) } }
    public func newGame(seed: UInt64) {
        state = GameState()
        state.rng = Rng(seed)
        morning()
    }
    func resume() {
        if let s = loadSave() {
            state = s
            go { Newspaper(self) }
        }
    }
    public func resumeForCheck() { resume() }
    func morning() {
        save()
        go { Newspaper(self) }
    }
    func afterShift(_ s: Shift) { go { Audit(self, s) } }
    func afterAudit() {
        if state.night == 9 {
            go { Talk(self, Content.special[0]) { self.afterRooster() } }
        } else if state.night == 14 {
            go { Talk(self, Content.special[1]) { self.finish(self.finalEnding()) } }
        } else {
            afterRooster()
        }
    }
    /// Reporting the doctor comes back to you on the last night.
    func lastNightCost() {
        if state.night == 14 && state.flags.contains("marcu_taken") { state.apply(["ana:-22"]) }
    }
    func afterRooster() {
        if state.sus >= 50 {
            go { Interrogation(self) }
        } else {
            state.hurt = false
            home()
        }
    }
    func home() { go { Home(self) } }
    func nextNight() {
        if state.ana <= 0 {
            finish("e_dead")
            return
        }
        state.night += 1
        save()
        go { DayGap(self) }
    }
    func finalEnding() -> String {
        lastNightCost()
        if state.ana <= 0 { return "e_dead" }
        let f = state.flags
        if f.contains("order_through") { return "e_blood" }
        if f.contains("informer") { return "e_informer" }
        if f.contains("pulled") { return "e_dark" }
        if f.contains("file") { return "e_file" }
        return state.trust >= 10 && state.reported < 7 ? "e_free" : "e_through"
    }
    func finish(_ id: String) {
        clearSave()
        if !endings.contains(id) { endings.append(id) }
        heard.formUnion(state.usedAmbient)
        saveSettings()
        let e = Content.endings.first { $0.id == id }!
        state.flags.insert(id)
        go { Ending(self, e) }
    }

    // MARK: loop
    public func update(_ dt0: Double) {
        let dt = min(dt0, 0.1)
        clock += dt
        if let n = next {
            fade += dt * 3.4
            if fade >= 1 {
                scene = n()
                next = nil
                fade = 1
                cues.append(.music(scene.music))
                scene.enter()
            }
            return
        }
        if fade > 0 { fade = max(0, fade - dt * 3.4) }
        if paused { return }
        scene.t += dt
        scene.update(dt)
    }
    public func render() {
        let c = canvas
        c.unclip()
        scene.draw(c)
        c.unclip()
        if paused { drawPause(c) }
        if fade > 0 { c.dither(0, 0, c.w, c.h, P.black, Int(fade * 16.9)) }
        c.sprite(Game.pointer, mx, my, ["#": P.black, "o": P.creamHi, "r": P.red])
    }
    static let pointer = [
        "##.......", "#o#......", "#oo#.....", "#ooo#....", "#oooo#...", "#ooooo#..", "#oooooo#.",
        "#ooooooo#", "#oooo####", "#o##oo#..", "##..#oo#.", "....#rr#.", ".....##..",
    ]
    var pauseButtons: [Button] {
        [
            Button(x: 235, y: 110, w: 170, h: 20, label: L("Resume")),
            Button(x: 235, y: 136, w: 170, h: 20, label: sound ? L("Sound: on") : L("Sound: off")),
            Button(
                x: 235, y: 162, w: 170, h: 20, label: L(Game.voiceLabels[voices.rawValue]),
                on: sound),
            Button(
                x: 235, y: 188, w: 170, h: 20,
                label: scanlines ? L("Scanlines: on") : L("Scanlines: off")),
            Button(x: 235, y: 214, w: 170, h: 20, label: L("Leave the shift")),
        ]
    }
    static let voiceLabels = ["Voices: everything", "Voices: a few syllables", "Voices: none"]
    func drawPause(_ c: Canvas) {
        c.dither(0, 0, 640, 360, P.black, 10)
        c.bevel(216, 74, 208, 174, P.wood2, P.woodHi, P.black)
        c.textC(L("LINE ON HOLD"), 320, 88, .head, P.creamHi)
        for b in pauseButtons { b.draw(c, self) }
        c.textC(L("Progress is saved at the start of each night."), 320, 254, .tiny, P.snow2)
    }
    public func mouse(_ x: Int, _ y: Int) {
        mx = max(0, min(639, x))
        my = max(0, min(359, y))
    }
    public func down(_ x: Int, _ y: Int) {
        mx = x
        my = y
        if next != nil { return }
        if paused {
            let b = pauseButtons
            if b[0].hit(x, y) {
                paused = false
            } else if b[1].hit(x, y) {
                sound.toggle()
            } else if b[2].hit(x, y) {
                if sound { voices = Voices(rawValue: (voices.rawValue + 1) % 3)! }
            } else if b[3].hit(x, y) {
                scanlines.toggle()
            } else if b[4].hit(x, y) {
                paused = false
                go { Title(self) }
            }
            sfx(.click)
            saveSettings()
            return
        }
        scene.down(x, y)
    }
    public func up(_ x: Int, _ y: Int) {
        mx = x
        my = y
        if next == nil && !paused { scene.up(x, y) }
    }
    /// Puts a running shift on hold, for example when the window loses focus.
    public func hold() { if scene is Shift && next == nil { paused = true } }
    public func key(_ k: String) {
        if next != nil { return }
        if k == "esc" {
            if scene is EndingsPage {
                scene.key(k)
                return
            }
            if !(scene is Title) {
                paused.toggle()
                sfx(.click)
            }
            return
        }
        if !paused { scene.key(k) }
    }
}

// MARK: - Title
final class Title: Scene {
    override var music: Track { .title }
    var buttons: [Button] {
        [
            Button(x: 43, y: 158, w: 220, h: 20, label: L("New shift")),
            Button(
                x: 43, y: 182, w: 220, h: 20,
                label: progress.map { L("Continue - %@% complete", $0) } ?? L("Continue"),
                on: hasSave), Button(x: 43, y: 206, w: 220, h: 20, label: L("Quit")),
        ]
    }
    var langs: [(Lang, Button)] {
        Lang.allCases.enumerated().map { (i, l) in
            (l, Button(x: 43 + i % 3 * 74, y: 240 + i / 3 * 20, w: 72, h: 17, label: l.title))
        }
    }
    /// Shifts already worked, out of fourteen. Nil without a saved game.
    lazy var progress: Int? = g.loadSave().map { Title.percent($0.night) }
    static func percent(_ night: Int) -> Int { max(0, night - 1) * 100 / Nights.all.count }
    var hasSave: Bool { progress != nil }
    override func draw(_ c: Canvas) {
        Art.draw(c, "title", t)
        c.big("FIRUL SCURT", 45, 77, 4, P.black)
        c.big("FIRUL SCURT", 42, 74, 4, P.creamHi)
        c.rect(42, 120, 300, 3, P.red)
        c.text(
            L("Night-Shift Switchboard Operator. Valea Rece, Romania, 1989."), 43, 131, .body,
            P.snow)
        c.text("v" + Game.version, 12, 12, .body, P.snow)
        let all = Content.endings
        let seen = all.filter { g.endings.contains($0.id) }.count
        let e = Title.endingsButton
        c.bevel(e.x, e.y, e.w, e.h, e.hit(g.mx, g.my) ? P.woodHi : P.wood, P.woodHi, P.wood3)
        c.textC(L("Endings: %@/%@", seen, all.count), e.x + e.w / 2, e.y + 6, .body, P.creamHi)
        for i in 0..<all.count {
            let x = e.x + e.w / 2 - all.count * 5 + 1 + i * 10
            c.rect(x, e.y + 20, 8, 4, P.ink)
            c.rect(x + 1, e.y + 21, 6, 2, i < seen ? P.brassHi : P.grey)
        }
        for b in buttons { b.draw(c, g) }
        for (l, b) in langs {
            let on = l == Loc.lang
            b.draw(
                c, g, face: on ? P.red : P.wood, hi: on ? P.redHi : P.woodHi, lo: P.wood3,
                ink: P.creamHi)
        }
    }
    /// Opens the page with the endings found so far and hints for the others.
    static let endingsButton = Button(x: 508, y: 8, w: 122, h: 29, label: "")
    override func down(_ x: Int, _ y: Int) {
        if Title.endingsButton.hit(x, y) {
            g.sfx(.paper)
            g.go { EndingsPage(self.g) }
            return
        }
        for (l, k) in langs where k.hit(x, y) && l != Loc.lang {
            Loc.set(l)
            g.saveSettings()
            g.sfx(.plug)
            return
        }
        let b = buttons
        if b[0].hit(x, y) {
            g.sfx(.plug)
            g.newGame(seed: UInt64(Date().timeIntervalSince1970 * 1000))
        } else if b[1].hit(x, y) {
            g.sfx(.plug)
            g.resume()
        } else if b[2].hit(x, y) {
            g.quit = true
        }
    }
}

// MARK: - Endings found, and hints for the rest
final class EndingsPage: Scene {
    override var music: Track { .title }
    /// One for each ending, in the order of Content.endings.
    static let hints = [
        "Somebody's waiting for you at home, in the cold. Forget about her.",
        "The Major doesn't stay annoyed for ever. Find out what he does the fourth time.",
        "A good pen, given as a present, gets paid for later.",
        "On the last night, ask for something to read.",
        "Few slips, many friends. And a certain order never arrives.",
        "At first light, do exactly as you're told.",
        "There's a lever behind your chair. Have you never wondered what it's for?",
        "Don't stand out. Not for good, not for bad. Just hold on.",
    ]
    override func draw(_ c: Canvas) {
        Art.draw(c, "title", t)
        c.mul(0, 0, 640, 360, 70)
        c.rect(75, 11, 496, 340, P.black)
        c.bevel(72, 8, 496, 340, P.paper, P.creamHi, P.paper3)
        c.textC(L("ENDINGS"), 320, 18, .head, P.redLo)
        c.rect(92, 38, 456, 1, P.paper3)
        for (i, e) in Content.endings.enumerated() {
            let y = 45 + i * 36
            let found = g.endings.contains(e.id)
            c.rect(92, y + 3, 10, 10, P.ink)
            c.rect(93, y + 4, 8, 8, found ? P.brassHi : P.paper3)
            if found {
                c.text(e.title, 112, y, .head, P.ink)
            } else {
                c.text(L("Not found yet"), 112, y, .body, P.redLo)
                c.para(L(EndingsPage.hints[i]), 112, y + 12, 440, .body, P.ink)
            }
        }
        c.textC(L("Click anywhere to go back."), 320, 334, .tiny, P.ink)
    }
    override func down(_ x: Int, _ y: Int) {
        g.sfx(.paper)
        g.go { Title(self.g) }
    }
    override func key(_ k: String) { down(0, 0) }
}

// MARK: - The days between two shifts
/// A wall calendar loses one page for every day that passes.
final class DayGap: Scene {
    /// Day of each shift, counted from 1 November.
    static let days = [20, 22, 24, 28, 31, 34, 36, 39, 42, 44, 47, 49, 50, 51]
    static let tear = 0.62
    let from: Int, to: Int
    var torn = 0, left = false
    override var music: Track { .home }
    override init(_ g: Game) {
        from = DayGap.days[g.state.night - 2]
        to = DayGap.days[g.state.night - 1]
        super.init(g)
    }
    var gap: Int { to - from }
    var flips: Double { 0.7 + Double(gap) * DayGap.tear }
    override func update(_ dt: Double) {
        let k = min(gap, max(0, Int((t - 0.7) / DayGap.tear) + (t >= 0.7 ? 1 : 0)))
        if k > torn {
            torn = k
            g.sfx(.paper)
        }
        if t > flips + 2.6 { leave() }
    }
    func leave() {
        if !left {
            left = true
            g.go { Newspaper(self.g) }
        }
    }
    func page(_ c: Canvas, _ x: Int, _ y: Int, _ day: Int) {
        let d = day > 30 ? day - 30 : day
        let s = "\(d)"
        let sunday = day % 7 == 5  // 5 November 1989 was a Sunday
        c.rect(x, y, 96, 104, P.paper)
        c.dither(x, y, 96, 104, P.paper2, 2)
        c.frame(x, y, 96, 104, P.paper3)
        c.rect(x, y, 96, 16, P.red)
        c.rect(x, y + 15, 96, 1, P.redLo)
        let w = (Font.head.width(s) + 1) * 5
        c.big(s, x + 50 - w / 2, y + 34, 5, sunday ? P.red : P.ink)
    }
    override func draw(_ c: Canvas) {
        c.rect(0, 0, 640, 360, P.wall3)
        c.dither(0, 0, 640, 360, P.wall2, 6)
        c.spotlight(320, 150, 300, 210, 90)
        let x = 272
        let y = 82
        c.rect(x + 5, y + 5, 96, 104, P.ink)
        c.rect(x + 47, y - 12, 2, 12, P.greyLo)
        c.disc(x + 48, y - 13, 2, P.brass)
        for q in 0..<3 {
            c.rect(x + 2 + q, y + 104 + q * 2, 96 - q * 2, 2, q % 2 == 0 ? P.paper2 : P.paper3)
        }
        page(c, x, y, from + torn)
        if torn > 0 {  // the page that has just been torn off
            let u = t - 0.7 - Double(torn - 1) * DayGap.tear
            if u < 1.4 {
                page(
                    c, x + Int(sin(u * 5) * 16 * u + u * 34), y + Int(u * u * 300), from + torn - 1)
            }
        }
        c.rect(x - 2, y - 3, 100, 6, P.wood)
        c.rect(x - 2, y - 3, 100, 1, P.woodHi)
        if t > flips {
            c.textC(
                [
                    L("The next day"), L("Two days later"), L("Three days later"),
                    L("Four days later"),
                ][min(3, gap - 1)], 320, 226, .head, P.creamHi)
            c.textC(Nights.all[g.state.night - 1].date, 320, 248, .body, P.brassHi)
        }
    }
    override func down(_ x: Int, _ y: Int) {
        if t < flips {
            t = flips
            torn = gap
            g.sfx(.paper)
        } else {
            leave()
        }
    }
    override func key(_ k: String) { down(0, 0) }
}

// MARK: - Newspaper
final class Newspaper: Scene {
    let items: [(String, String)], n: NightInfo
    let blank: Bool
    override init(_ g: Game) {
        n = Nights.all[g.state.night - 1]
        blank = g.state.night == 14 && g.state.flags.contains("blank")
        items = g.state.news.prefix(3).map { r in
            let s = Content.news(r)
            let p = s.components(separatedBy: " | ")
            return (p[0], p.count > 1 ? p[1] : "")
        }
        super.init(g)
        g.state.news = []
    }
    override func enter() { g.sfx(.paper) }
    override func draw(_ c: Canvas) {
        c.rect(0, 0, 640, 360, P.wood2)
        for y in stride(from: 0, to: 360, by: 45) {
            c.rect(0, y, 640, 1, P.wood3)
            c.dither(0, y + 1, 640, 6, P.wood, 4)
        }
        let slide = Int(max(0, 1 - t * 4) * 200)
        let x = 96
        let y = 8 + slide
        let w = 448
        c.rect(x + 5, y + 5, w, 352, P.wood3)
        c.rect(x, y, w, 360, P.news)
        c.dither(x, y, w, 360, P.paper2, 2)
        c.textC("Steagul Văii", x + w / 2, y + 12, .goth, P.newsInk)
        c.rect(x + 12, y + 32, w - 24, 1, P.newsInk)
        c.text(n.date, x + 14, y + 36, .tiny, P.newsInk)
        c.textR(L("Workers of the county, unite!  50 bani"), x + w - 14, y + 36, .tiny, P.newsInk)
        c.rect(x + 12, y + 45, w - 24, 1, P.newsInk)
        if blank {
            c.textC(
                L("(The page is white. All four thousand copies of it.)"), x + w / 2, y + 160,
                .body, P.paper3)
            c.textC(L("The baker has hung it in his window."), x + w / 2, y + 176, .body, P.paper3)
        } else {
            let head =
                g.state.night == 14
                ? L("GREAT RALLY IN BUCHAREST PROVES UNITY; ENTHUSIASM INTERRUPTS BROADCAST")
                : n.head
            var yy = c.para(head, x + 14, y + 52, w - 28, .head, P.newsInk, center: true) + 2
            c.rect(x + 12, yy, w - 24, 1, P.newsInk)
            yy += 6
            picture(c, x + 14, yy, 150, 92)
            let lead =
                g.state.night == 14
                ? L(
                    "There was a noise in the square. The Leader raised his hand. The noise did not understand the hand. Patriotic music followed."
                ) : n.lead
            _ = c.para(lead, x + 172, yy, w - 186, .body, P.newsInk)
            let s =
                (g.state.night == 14
                ? L("WEATHER|Unusually mild for December. Citizens may wish to go outside.")
                : n.side).components(separatedBy: "|")
            var y2 = max(
                yy + 98, c.para(lead, x + 172, 2000, w - 186, .body, P.newsInk) - 2000 + yy + 6)
            c.rect(x + 12, y2 - 2, w - 24, 1, P.newsInk)
            y2 += 4
            let colW = items.isEmpty ? w - 28 : 200
            let y3 = c.para(s[0], x + 14, y2, colW, .body, P.redLo) + 2
            _ = c.para(s[1], x + 14, y3, colW, .body, P.newsInk)
            let tv = [
                L("Song and dance about steel."), L("The Leader visits a hen farm."),
                L("The hen farm thanks the Leader."), L("A film. The end is missing."),
                L("A test card, by candlelight."),
            ][g.state.night % 5]
            if y3 < 268 {
                c.frame(x + 14, 306, 200, 44, P.newsInk)
                c.text(L("TELEVISION TONIGHT"), x + 20, 311, .tiny, P.redLo)
                c.text(L("20:00  News.  20:20  Good news."), x + 20, 321, .tiny, P.newsInk)
                c.text("20:40  " + tv, x + 20, 330, .tiny, P.newsInk)
                c.text(L("22:00  End of programme. Bulbs off."), x + 20, 339, .tiny, P.newsInk)
            }
            if !items.isEmpty {
                c.rect(x + 222, y2, 1, 350 - y2, P.newsInk)
                var q = y2
                for (h, b) in items {
                    q = c.para(h, x + 230, q, 204, .tiny, P.redLo) + 1
                    q = c.para(b, x + 230, q, 204, .tiny, P.newsInk) + 5
                }
            }
        }
        if t > 0.8 && Int(t * 2) % 2 == 0 { c.textR(L("click"), 632, 346, .tiny, P.creamHi) }
    }
    func picture(_ c: Canvas, _ x: Int, _ y: Int, _ w: Int, _ h: Int) {
        c.rect(x, y, w, h, P.paper3)
        c.frame(x, y, w, h, P.newsInk)
        c.clip(x + 1, y + 1, w - 2, h - 2)
        let k = P.newsInk
        let l = P.news
        switch g.state.night {
        case 1, 3, 14:
            c.gradV(x, y, w, h, [k, P.paper3])
            for r in 0..<7 {
                for q in 0..<16 {
                    let xx = x + q * 10 + (r % 2) * 5
                    let yy = y + 26 + r * 10
                    c.ellipse(xx, yy + 8, 5, 6, k)
                    c.disc(xx, yy, 3, l)
                    if (q + r) % 2 == 0 { c.rect(xx + 2, yy - 6, 2, 5, l) }
                }
            }
            c.rect(x + 20, y + 4, 110, 11, l)
            c.textC(g.state.night == 14 ? L("UNITY?") : L("UNITY"), x + 75, y + 6, .body, k)
        case 2:
            c.rect(x, y + 58, w, 40, l)
            c.dither(x, y + 58, w, 40, k, 5)
            c.rect(x + 40, y + 34, 60, 22, k)
            c.rect(x + 74, y + 16, 24, 20, k)
            c.rect(x + 78, y + 20, 15, 12, l)
            c.disc(x + 54, y + 60, 9, k)
            c.disc(x + 54, y + 60, 4, l)
            c.disc(x + 92, y + 56, 16, k)
            c.disc(x + 92, y + 56, 8, l)
            c.rect(x + 48, y + 20, 4, 14, k)
        case 5:
            c.rect(x, y, w, h, k)
            c.disc(x + 75, y + 40, 20, l)
            c.rect(x + 67, y + 58, 17, 14, P.paper2)
            c.line(x + 67, y + 63, x + 83, y + 63, k)
            c.line(x + 67, y + 68, x + 83, y + 68, k)
            c.line(x + 40, y + 78, x + 110, y + 8, P.redLo, 5)
        case 9:
            c.rect(x, y, w, h, l)
            c.poly(
                [
                    (x + 40, y + 60), (x + 52, y + 36), (x + 84, y + 44), (x + 112, y + 18),
                    (x + 108, y + 52), (x + 84, y + 72), (x + 54, y + 72),
                ], k)
            c.disc(x + 50, y + 32, 10, k)
            c.poly([(x + 30, y + 32), (x + 42, y + 27), (x + 42, y + 36)], P.redLo)
            for q in 0..<3 { c.disc(x + 45 + q * 5, y + 20, 3, P.redLo) }
            c.set(x + 47, y + 30, l)
            c.line(x + 64, y + 72, x + 62, y + 86, k, 2)
            c.line(x + 78, y + 72, x + 80, y + 86, k, 2)
        case 10, 4:
            c.gradV(x, y, w, h, [k, P.paper3])
            c.rect(x, y + 66, w, 30, l)
            c.rect(x + 20, y + 46, 40, 20, k)
            c.rect(x + 64, y + 46, 40, 20, k)
            c.rect(x + 108, y + 40, 26, 26, k)
            for q in 0..<6 { c.rect(x + 24 + q * 14, y + 50, 6, 6, l) }
            for i in 0..<60 { c.set(x + Art.hash(i, 1) % w, y + Art.hash(i, 2) % h, l) }
        case 11, 12:
            c.rect(x, y, w, h, k)
            c.textC(L("PHOTOGRAPH"), x + 75, y + 34, .body, l)
            c.textC(L("NOT AVAILABLE"), x + 75, y + 46, .body, l)
        case 13:
            c.rect(x, y, w, h, l)
            c.disc(x + 75, y + 46, 34, P.redLo)
            c.disc(x + 75, y + 46, 27, l)
            c.rect(x + 50, y + 41, 50, 10, P.redLo)
        default:
            c.gradV(x, y, w, h, [P.paper3, l])
            for q in 0..<4 {
                let xx = x + 12 + q * 34
                c.rect(xx, y + 30, 14, 60, k)
                c.disc(xx + 7 + 4, y + 20, 7, k)
                c.disc(xx + 16, y + 12, 8, k)
                c.disc(xx + 24, y + 6, 8, k)
                c.dither(xx, y + 40, 14, 4, l, 16)
            }
            c.rect(x, y + 74, w, 20, k)
        }
        c.unclip()
    }
    override func down(_ x: Int, _ y: Int) {
        if t > 0.4 {
            g.sfx(.paper)
            g.go { Briefing(self.g) }
        }
    }
    override func key(_ k: String) { down(0, 0) }
}

// MARK: - The Major's call
final class Briefing: Scene {
    var page = 0, shown = 0.0, speech = Speech()
    let n: NightInfo
    override init(_ g: Game) {
        n = Nights.all[g.state.night - 1]
        super.init(g)
    }
    override func enter() { g.sfx(.phone) }
    override func update(_ dt: Double) {
        guard page < n.brief.count, t > 1.2 else { return }
        let was = Int(shown)
        shown += dt * 26
        speech.say(g, n.brief[page], was, Int(shown), .dark, dt)
    }
    override func draw(_ c: Canvas) {
        c.copy(Art.background("board"))
        c.mul(0, 0, 640, 360, 110)
        let shake = t < 1.2 ? Int(sin(t * 70) * 2) : 0
        // black telephone
        let x = 132 + shake
        let y = 176
        c.ellipse(x, y + 62, 74, 12, P.black)
        c.poly([(x - 60, y + 56), (x - 40, y - 4), (x + 40, y - 4), (x + 60, y + 56)], P.ink)
        c.rect(x - 64, y + 54, 128, 9, P.black)
        c.line(x - 40, y - 3, x - 58, y + 52, P.greyLo, 2)
        c.disc(x, y + 26, 22, P.greyLo)
        c.disc(x, y + 26, 20, P.black)
        for q in 0..<10 {
            let a = Double(q) * 0.55 - 0.6
            c.disc(x + Int(cos(a) * 14), y + 26 + Int(sin(a) * 14), 3, P.greyLo)
        }
        c.disc(x, y + 26, 6, P.redLo)
        let up = t > 1.2 ? 26 : 0
        c.rect(x - 58, y - 24 - up, 116, 12, P.ink)
        c.ellipse(x - 56, y - 14 - up, 17, 11, P.ink)
        c.ellipse(x + 56, y - 14 - up, 17, 11, P.ink)
        c.rect(x - 52, y - 23 - up, 104, 2, P.greyLo)
        c.bevel(246, 70, 360, 214, P.paper, P.creamHi, P.paper3)
        if t <= 1.2 {
            c.textC(L("The black telephone."), 426, 170, .body, P.paper3)
            return
        }
        if page < n.brief.count {
            c.text(L("MAJOR DOBRE"), 262, 84, .head, P.redLo)
            c.rect(262, 100, 328, 1, P.paper3)
            let l = n.brief[page]
            _ = typed(c, l, Int(shown), 262, 112, 328, .body, P.ink)
        } else {
            c.text(
                g.state.night == 14 ? L("TONIGHT") : L("DIRECTIVE No. %@", g.state.night), 262, 84,
                .head, P.redLo)
            c.rect(262, 100, 328, 1, P.paper3)
            _ = c.para(n.rule, 262, 112, 328, .body, P.ink, pitch: 12)
            if g.state.night > 1 {
                c.frame(500, 226, 88, 34, P.red)
                c.frame(502, 228, 84, 30, P.red)
                c.textC(L("APPROVED"), 544, 240, .body, P.red)
            }
        }
        if Int(t * 2) % 2 == 0 {
            c.textR(
                page < n.brief.count ? L("click to go on") : L("click to start the shift"), 596,
                270, .tiny, P.paper3)
        }
    }
    override func down(_ x: Int, _ y: Int) {
        if t < 1.2 {
            t = 1.2
            return
        }
        if page < n.brief.count && Int(shown) < n.brief[page].count {
            shown = 9999
            return
        }
        page += 1
        shown = 0
        g.sfx(page == n.brief.count ? .stamp : .click)
        if page > n.brief.count { g.go { Shift(self.g) } }
    }
    override func key(_ k: String) { down(0, 0) }
}

/// Typewriter text with stable wrapping.
@discardableResult
func typed(
    _ c: Canvas, _ s: String, _ n: Int, _ x: Int, _ y: Int, _ w: Int, _ f: Font, _ col: Px,
    pitch: Int = 12
) -> Int {
    var left = n
    var yy = y
    for l in f.wrap(s, w) {
        if left > 0 { c.text(String(l.prefix(left)), x, yy, f, col) }
        left -= l.count + 1
        yy += pitch
    }
    return yy
}

// MARK: - End-of-shift audit
final class Audit: Scene {
    var rows: [(String, String, Px)] = []
    var shown = 0
    let night: Int
    init(_ g: Game, _ s: Shift) {
        night = g.state.night
        super.init(g)
        rows = s.settle()
    }
    override func update(_ dt: Double) {
        let k = min(rows.count, Int(t / 0.42))
        if k > shown {
            shown = k
            g.sfx(rows[k - 1].2 == P.red ? .stamp : .tick)
        }
    }
    override func draw(_ c: Canvas) {
        c.copy(Art.background("board"))
        c.mul(0, 0, 640, 360, 90)
        c.bevel(150, 14, 340, 332, P.paper, P.creamHi, P.paper3)
        c.text(L("SHIFT REPORT"), 166, 26, .head, P.ink)
        c.textR(Nights.all[night - 1].date, 474, 30, .tiny, P.paper3)
        c.rect(166, 43, 308, 1, P.ink)
        var y = 50
        for r in rows.prefix(shown) {
            let ls = Font.body.wrap(r.0, 262)
            for l in ls {
                c.text(l, 166, y, .body, r.2 == P.green ? P.greenLo : r.2)
                y += 9
            }
            c.textR(r.1, 474, y - 9, .body, r.2 == P.green ? P.greenLo : r.2)
            y += 3
        }
        if shown == rows.count {
            let s = g.state.sus
            c.rect(166, 306, 308, 1, P.ink)
            c.text(L("Your file: %@", susWord(s)), 166, 313, .body, s >= 50 ? P.red : P.ink)
            c.text(L("Purse: %@ lei, %@ Kent", g.state.lei, g.state.kent), 166, 325, .body, P.ink)
            for i in 0..<(1 + s / 7) {
                c.rect(420, 336 - i * 2, 52, 1, i % 2 == 0 ? P.paper3 : P.brass)
            }
            Button(x: 330, y: 312, w: 78, h: 20, label: L("Go")).draw(c, g)
        }
    }
    override func down(_ x: Int, _ y: Int) {
        if shown < rows.count {
            shown = rows.count
            t = 99
            return
        }
        g.sfx(.click)
        g.afterAudit()
    }
    override func key(_ k: String) { down(0, 0) }
}
func susWord(_ s: Int) -> String {
    s < 15 ? L("thin") : s < 30 ? L("a few pages") : s < 50 ? L("thick") : L("on the Major's desk")
}
func anaWord(_ a: Int) -> String {
    a > 75 ? L("well") : a > 50 ? L("tired") : a > 28 ? L("weak") : L("in danger")
}

// MARK: - Choice scenes
class Talk: Scene {
    var ev: EventDef
    let done: () -> Void
    var result: String?, shown = 0.0, speech = Speech()
    let boxX: Int, boxW: Int
    init(_ g: Game, _ e: EventDef, x: Int = 90, w: Int = 460, _ done: @escaping () -> Void) {
        ev = e
        self.done = done
        boxX = x
        boxW = w
        super.init(g)
    }
    override var music: Track { ev.art == "cell" ? .cell : ev.art == "board" ? .shift : .home }
    var textH: Int { Font.body.wrap(ev.text, boxW - 28).count * 11 }
    var top: Int { 350 - boxH }
    var boxH: Int { textH + 18 + ev.choices.reduce(0) { $0 + rowH($1) + 3 } + 4 }
    func rowH(_ c: Choice) -> Int { Font.body.wrap(c.text, boxW - 40).count * 10 + 6 }
    func buttons() -> [(Choice, Button)] {
        var y = top + textH + 14
        return ev.choices.map { ch in
            defer { y += rowH(ch) + 3 }
            return (
                ch,
                Button(
                    x: boxX + 10, y: y, w: boxW - 20, h: rowH(ch), label: "",
                    on: ch.affordable(g.state))
            )
        }
    }
    /// The narrator is silent; whoever is quoted has a voice.
    override func update(_ dt: Double) {
        let s = result ?? ev.text
        let was = Int(shown)
        let inside = was < s.count && Loc.quoted(s.prefix(was + 1))
        shown += dt * (inside ? 30 : 60)
        if inside {
            speech.say(
                g, s, was, Int(shown),
                ["cell", "office", "board"].contains(ev.art) ? .dark : speaker, dt)
        }
    }
    var speaker: Voice { ["h3": .man, "h8": .man, "h12": .dark][ev.id] ?? .woman }
    override func draw(_ c: Canvas) {
        Art.draw(c, ev.art, t)
        drawBox(c)
    }
    func drawBox(_ c: Canvas) {
        c.rect(boxX + 3, top + 3, boxW, boxH, P.black)
        c.bevel(boxX, top, boxW, boxH, P.paper, P.creamHi, P.paper3)
        if let r = result {
            typed(c, r, Int(shown), boxX + 14, top + 12, boxW - 28, .body, P.ink, pitch: 11)
            if Int(t * 2) % 2 == 0 {
                c.textR(L("click"), boxX + boxW - 10, top + boxH - 10, .tiny, P.paper3)
            }
        } else {
            typed(c, ev.text, Int(shown), boxX + 14, top + 10, boxW - 28, .body, P.ink, pitch: 11)
            for (ch, b) in buttons() {
                let h = b.hit(g.mx, g.my)
                c.rect(b.x, b.y, b.w, b.h, h ? P.brassHi : P.paper2)
                c.rect(b.x, b.y, 3, b.h, b.on ? P.red : P.greyLo)
                _ = c.para(ch.text, b.x + 10, b.y + 4, b.w - 20, .body, b.on ? P.ink : P.paper3)
            }
        }
    }
    override func down(_ x: Int, _ y: Int) {
        if result != nil {
            if Int(shown) < result!.count {
                shown = 9999
            } else {
                g.sfx(.click)
                finished()
            }
            return
        }
        if t < 0.25 { return }
        for (ch, b) in buttons() where b.hit(x, y) {
            g.state.apply(ch.effects)
            picked(ch)
            result = ch.result
            shown = 0
            g.sfx(.click)
            return
        }
        shown = 9999
    }
    func picked(_ c: Choice) {}
    func finished() { done() }
}

final class Interrogation: Talk {
    var left: [EventDef], pain = 0, price = 0, clever = 0, summary = false
    init(_ g: Game) {
        var pool = Content.questions.filter { !g.state.usedQuestions.contains($0.id) }
        if pool.count < 2 {
            g.state.usedQuestions = []
            pool = Content.questions
        }
        var pick: [EventDef] = []
        for _ in 0..<2 { pick.append(pool.remove(at: g.state.rng.int(pool.count))) }
        for p in pick { g.state.usedQuestions.insert(p.id) }
        left = [pick[1]]
        g.state.strikes += 1
        super.init(g, pick[0]) {}
        ev.choices = ev.choices.filter {
            !$0.effects.contains {
                $0.hasPrefix("name:") && g.state.flags.contains(String($0.dropFirst(5)) + "_taken")
            }
        }
    }
    override func enter() { g.sfx(.thud) }
    override func picked(_ c: Choice) {
        for e in c.effects {
            let p = e.split(separator: ":")
            if p.count == 2, let v = Int(p[1]) {
                if p[0] == "pain" {
                    pain += v
                    g.sfx(.thud)
                }
                if p[0] == "price" {
                    price += v
                    g.sfx(.coin)
                }
                if p[0] == "clever" { clever += v }
            }
        }
    }
    override func finished() {
        if let n = left.popLast() {
            ev = n
            ev.choices = ev.choices.filter {
                !$0.effects.contains {
                    $0.hasPrefix("name:")
                        && self.g.state.flags.contains(String($0.dropFirst(5)) + "_taken")
                }
            }
            result = nil
            shown = 0
            return
        }
        if summary {
            if g.state.strikes >= 4 { g.finish("e_arrest") } else { g.home() }
            return
        }
        summary = true
        var s = ""
        if g.state.strikes >= 4 {
            s = L(
                "\"This is our fourth talk,\" says the Major, and he closes the file. It has to be tied shut, by now. \"I don't enjoy repeating myself. Take his shoelaces.\""
            )
        } else {
            if pain > 0 {
                g.state.hurt = true
                g.state.apply(["ana:-\(4 + pain * 2)"])
                s +=
                    L(
                        "They bring you home at dawn. One eye has closed. Your hands won't stop shaking, and tomorrow they'll have to thread plugs into holes. Ana washes your face, and doesn't ask anything, very loudly."
                    ) + " "
            } else {
                g.state.hurt = false
            }
            if price > 0 {
                let l = g.state.lei * min(80, 30 + price * 20) / 100
                g.state.apply(["lei:-\(l)"])
                s +=
                    L(
                        "A contribution of %@ lei was made to the fund for public order. You weren't given a receipt.",
                        l) + " "
            }
            if pain == 0 && price == 0 {
                s +=
                    L(
                        "At four in the morning he gets bored of you. \"Go home, operator,\" he says. \"You talk well. It'll catch up with you.\""
                    ) + " "
            }
            s +=
                g.state.strikes == 3
                ? L(
                    "At the door he says: \"There won't be another conversation. Only another one.\""
                ) : L("Your file goes back in the drawer. The drawer stays open a little.")
            g.state.sus = max(12, 30 - clever * 8)
        }
        result = s
        shown = 0
    }
}

final class Home: Scene {
    override var music: Track { .home }
    var talk: Talk?
    var food = true, heat = true, med = false, rent = false, kentSold = 0
    let rentDue: Bool, sick: Bool
    // Prices climb with the winter; losing the shopkeeper makes food dearer still.
    var foodCost: Int { 28 + g.state.night * 2 + (g.state.flags.contains("pana_taken") ? 8 : 0) }
    var heatCost: Int { 20 + g.state.night * 2 }
    var medCost: Int { g.state.flags.contains("marcu_taken") ? 60 : 35 }
    var rentCost: Int { 55 }
    var shunned: Bool { g.state.trust <= -7 }
    var helped: Bool { g.state.trust >= 9 }
    override init(_ g: Game) {
        rentDue = [4, 8, 12].contains(g.state.night)
        sick = g.state.ana < 60
        super.init(g)
        if let e = Content.home.first(where: { $0.night == g.state.night && g.state.has($0.ifs) }) {
            talk = Talk(g, e, x: 12, w: 408) { [unowned self] in
                self.talk = nil
                self.plan()
            }
        } else {
            plan()
        }
    }
    func plan() {
        food = false
        heat = false
        med = false
        rent = false
        med = sick && g.state.lei >= medCost
        food = g.state.lei >= total + foodCost
        heat = g.state.lei >= total + heatCost
        rent = rentDue && g.state.lei >= total + rentCost
    }
    var total: Int {
        (food ? foodCost : 0) + (heat ? heatCost : 0) + (med ? medCost : 0) + (rent ? rentCost : 0)
    }
    override func update(_ dt: Double) {
        talk?.t += dt
        talk?.update(dt)
    }
    var art: String {
        talk?.ev.art == "office" ? "office" : [5, 11].contains(g.state.night) ? "dark" : "home"
    }
    func rows() -> [(String, Int, Bool, Int)] {  // label, cost, ticked, id
        var r = [(L("Food"), foodCost, food, 0), (L("Heating"), heatCost, heat, 1)]
        if sick { r.append((L("Medicine for Ana"), medCost, med, 2)) }
        if rentDue { r.append((L("Rent, block B2"), rentCost, rent, 3)) }
        return r
    }
    override func draw(_ c: Canvas) {
        Art.draw(c, art, t)
        let x = 436
        c.rect(x + 4, 24, 192, 320, P.black)
        c.bevel(x, 20, 192, 320, P.paper, P.creamHi, P.paper3)
        for y in stride(from: 58, to: 330, by: 12) { c.rect(x + 8, y, 176, 1, P.paper2) }
        c.text(L("HOME"), x + 12, 32, .head, P.ink)
        c.textR(L("night %@ of 14", g.state.night), x + 180, 36, .tiny, P.paper3)
        c.text(L("Purse"), x + 12, 62, .body, P.ink)
        c.textR("\(g.state.lei) \(coin)", x + 180, 62, .body, P.ink)
        c.text(kentWord, x + 12, 74, .body, P.ink)
        c.textR(L("%@ packets", g.state.kent), x + 180, 74, .body, P.ink)
        c.text(
            L("Ana is %@", anaWord(g.state.ana)), x + 12, 92, .body,
            g.state.ana <= 28 ? P.red : P.ink)
        c.rect(x + 12, 104, 168, 6, P.paper3)
        c.rect(x + 12, 104, 168 * g.state.ana / 100, 6, g.state.ana <= 28 ? P.red : P.teal)
        if talk != nil {
            talk!.drawBox(c)
            return
        }
        for (i, r) in rows().enumerated() {
            let y = 122 + i * 20
            let h = g.mx > x + 6 && g.mx < x + 186 && g.my >= y - 5 && g.my < y + 13
            if h { c.rect(x + 6, y - 5, 180, 18, P.paper2) }
            c.frame(x + 12, y - 1, 9, 9, P.ink)
            if r.2 {
                c.line(x + 13, y + 3, x + 16, y + 6, P.red, 2)
                c.line(x + 16, y + 6, x + 22, y - 3, P.red, 2)
            }
            c.text(r.0, x + 28, y, .body, P.ink)
            c.textR("-\(r.1)", x + 180, y, .body, P.ink)
        }
        c.rect(x + 12, 208, 168, 1, P.ink)
        c.text(L("Left over"), x + 12, 214, .body, P.ink)
        let l = g.state.lei - total
        c.textR("\(l) \(coin)", x + 180, 214, .body, l < 0 ? P.red : P.ink)
        sell.draw(c, g)
        sleep.draw(c, g, face: P.red, hi: P.redHi, lo: P.redLo, ink: P.creamHi)
        _ = c.para(hint, x + 12, 256, 168, .tiny, P.paper3)
        let m = mood
        let hh = Font.body.wrap(m, 380).count * 11 + 16
        c.rect(15, 349 - hh, 408, hh, P.black)
        c.bevel(12, 346 - hh, 408, hh, P.paper, P.creamHi, P.paper3)
        typed(c, m, Int(t * 70), 26, 355 - hh, 380, .body, P.ink, pitch: 11)
    }
    var hint: String {
        rentDue && !rent
            ? L("Unpaid rent goes into your file.")
            : sick && !med
                ? L("Ana needs medicine.")
                : !food
                    ? L("Ana will go hungry.")
                    : !heat
                        ? L("It will be cold tonight.")
                        : shunned
                            ? L(
                                "On the stairs, people stop talking when you pass. Nobody keeps Ana a place in the queue any more."
                            )
                            : helped
                                ? L("Somebody's left potatoes at the door again. No note.")
                                : L("Everything's paid for. Nobody's knocked.")
    }
    var mood: String {
        let a = g.state.ana
        let n = g.state.night
        if g.state.hurt {
            return L(
                "Ana holds a cold spoon against your eye. \"Did they at least let you sit down?\" she says."
            )
        }
        if a <= 28 {
            return L(
                "Ana hasn't got up today. She says the ceiling's quite interesting once you get to know it."
            )
        }
        if a <= 50 {
            return L("Ana's hands are cold, and she's hiding them, so that you won't notice.")
        }
        return [
            L("Ana says good evening the way you say it at work, and laughs at herself."),
            L("Ana's asleep in the chair with a ration card for a bookmark."),
            L("Ana puts your hand on her belly. \"Wait,\" she says. You both wait."),
            L("Ana's been singing to the radiator again."),
            L("Ana asks if anyone nice rang tonight."),
            L("Ana's learned to knit from Mrs. Popa. It isn't clear what it is yet."),
            L("Ana says it's got the hiccups. You listen. It's true."),
            L("Ana has moved the cot next to the stove, then away from it, then back."),
        ][(n * 3) % 8]
    }
    var sell: Button {
        Button(
            x: 448, y: 230, w: 168, h: 17, label: L("Sell 1 packet of Kent (+25)"),
            on: g.state.kent > 0)
    }
    var sleep: Button {
        Button(x: 448, y: 306, w: 168, h: 22, label: L("Sleep"), on: total <= g.state.lei)
    }
    override func down(_ x: Int, _ y: Int) {
        if let k = talk {
            k.down(x, y)
            return
        }
        if sell.hit(x, y) {
            g.state.apply(["kent:-1", "lei:25"])
            g.sfx(.coin)
            return
        }
        if sleep.hit(x, y) {
            rest()
            return
        }
        for (i, r) in rows().enumerated()
        where x > 442 && x < 622 && y >= 117 + i * 20 && y < 135 + i * 20 {
            switch r.3 {
            case 0: food.toggle()
            case 1: heat.toggle()
            case 2: med.toggle()
            default: rent.toggle()
            }
            g.sfx(.tick)
        }
    }
    func rest() {
        var d = -5 - g.state.night / 4 + (shunned ? -4 : helped ? 2 : 0)
        var s = g.state
        s.lei -= total
        if food {
            d += 4
            s.hungry = 0
        } else {
            s.hungry += 1
            d -= 8 + 4 * s.hungry
        }
        if heat {
            d += 2
            s.cold = 0
        } else {
            s.cold += 1
            d -= 6 + 3 * s.cold
        }
        if sick { d += med ? 12 : -5 }
        if rentDue && !rent { s.sus = min(100, s.sus + 8) }
        s.ana = max(0, min(100, s.ana + d))
        g.state = s
        g.sfx(.power, 0.5)
        g.nextNight()
    }
}

final class Ending: Scene {
    let e: EventDef
    var page = 0
    init(_ g: Game, _ e0: EventDef) {
        var v = e0
        if v.id == "e_through" && g.state.reported >= 8 {  // an informer doesn't get the gentle paragraph
            var p = v.text.components(separatedBy: "\n")
            p[1] = L(
                "You sent %@ slips up that tube. You used to know them as numbers. In the queue for bread, now that there's bread, you're learning the names.",
                g.state.reported)
            v.text = p.joined(separator: "\n")
        }
        e = v
        super.init(g)
    }
    override var music: Track {
        ["e_free", "e_file", "e_through"].contains(e.id) ? .morning : .title
    }
    lazy var fates: [String] = {
        let f = g.state.flags
        func t(_ k: String) -> Bool { f.contains(k + "_taken") }
        let n = g.state.night
        var o: [String] = []
        if n >= 5 {
            o.append(
                t("prof")
                    ? L(
                        "Emil Harap came back in January, without his glasses. He asked for the thirty-one essays."
                    )
                    : L("Emil Harap published the poem about snow. Critics found it very obedient.")
            )
        }
        if n >= 4 {
            o.append(
                t("couple")
                    ? L(
                        "Mihaela and Radu were let out in different months, from different towns. Neither has a telephone."
                    )
                    : f.contains("mihaela_free")
                        ? L(
                            "Mihaela opened a tailor's in Linz. There's a pair of trousers in the window that isn't for sale."
                        )
                        : L(
                            "Mihaela and Radu live in Linz. They've a son who isn't allowed to swim."
                        ))
        }
        if n >= 3 {
            o.append(
                t("pana")
                    ? L("Gogu Pană never sold meat again. He sells telephones.")
                    : L(
                        "Gogu Pană opened the first private butcher's in the county. He gives you neck, and never writes it down."
                    ))
        }
        if n >= 12 {
            o.append(
                t("marcu")
                    ? L("Dr. Marcu's name was on the twelfth certificate. It said pneumonia.")
                    : L("Dr. Marcu still cycles to work. The girl from bed nine is her assistant."))
        }
        if n >= 6 {
            o.append(
                t("veta")
                    ? L(
                        "Tanti Veta never came home. Nineteen families have a jar of quince jam on the shelf, unopened."
                    )
                    : L(
                        "Tanti Veta has no sister. At her name day there were nineteen guests, and nobody explained why."
                    ))
        }
        if t("dumitru") {
            o.append(L("Private Dumitru's mother still lays two pairs of socks on the radiator."))
        } else if f.contains("soldiers") {
            o.append(L("Private Dumitru got his helmet back, washed."))
        }
        if t("tudor") {
            o.append(
                L("The Patria cinema reopened in the spring. Nobody could work the projector."))
        }
        if t("iustin") {
            o.append(
                L("The boulevard was never finished. It stops at the place where the church was."))
        }
        if f.contains("kid_orange") {
            o.append(
                L(
                    "Ionuț works for the telephone company. He says it's because of an old man with a deep voice, and an orange."
                ))
        }
        if f.contains("name_ilinca") || f.contains("name_matei") {
            if e.id != "e_dead" && n == 14 {
                o.append(
                    L(
                        "The child was called %@, and talks all the time.",
                        f.contains("name_ilinca")
                            ? (Loc.lang == .ru ? "Илинка" : "Ilinca")
                            : (Loc.lang == .ru ? "Матей" : "Matei")))
            }
        }
        return o
    }()
    override func draw(_ c: Canvas) {
        Art.draw(c, e.art, t)
        c.mul(0, 0, 640, 360, page == 0 ? 170 : 60)
        if page == 0 {
            let h = Font.body.wrap(e.text, 452).count * 12 + 50
            c.rect(77, 353 - h, 492, h, P.black)
            c.bevel(74, 350 - h, 492, h, P.paper, P.creamHi, P.paper3)
            c.text(e.title, 94, 362 - h, .head, P.redLo)
            typed(c, e.text, Int(t * 38), 94, 382 - h, 452, .body, P.ink)
        } else {
            c.textC(L("WHAT BECAME OF THEM"), 320, 26, .head, P.creamHi)
            var y = 52
            let k = Int(t / 0.9)
            for f in fates.prefix(k + 1) { y = c.para(f, 110, y, 420, .body, P.cream) + 6 }
            if k >= fates.count {
                let s = g.state
                c.rect(110, 308, 420, 1, P.creamLo)
                c.text(
                    L(
                        "%@ calls connected.  %@ slips sent.  %@ of them for nothing.  %@ coughs.",
                        s.calls, s.reported, s.falseReports, s.coughs), 110, 316, .body, P.creamHi)
                c.text(
                    L("Eight endings. This was one. Click to return to the title."), 110, 332,
                    .tiny, P.snow2)
            }
        }
    }
    override func down(_ x: Int, _ y: Int) {
        if page == 0 {
            if Int(t * 38) < e.text.count {
                t = 99
            } else {
                page = 1
                t = 0
                g.sfx(.paper)
            }
        } else if Int(t / 0.9) < fates.count {
            t = 99
        } else {
            g.go { Title(self.g) }
        }
    }
    override func key(_ k: String) { down(0, 0) }
}
