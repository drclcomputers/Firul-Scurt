// Copyright (c) 2026 @drclcomputers. All rights reserved.
//
// This work is licensed under the terms of the MIT license.
// For a copy, see <https://opensource.org/licenses/MIT>.

import CShell
import Core
// The Linux and Windows shell. The game itself is in Core; this only moves pixels, sound and input.
import Foundation

func dataFolder() -> URL {
    let env = ProcessInfo.processInfo.environment
    #if os(Windows)
        let base =
            env["APPDATA"].map { URL(fileURLWithPath: $0) }
            ?? FileManager.default.temporaryDirectory
    #else
        let base =
            env["XDG_DATA_HOME"].flatMap { $0.isEmpty ? nil : URL(fileURLWithPath: $0) }
            ?? FileManager.default.homeDirectoryForCurrentUser.appendingPathComponent(
                ".local/share")
    #endif
    return base.appendingPathComponent("FirulScurt")
}

guard shell_open("Firul Scurt", Int32(Game.W), Int32(Game.H), Int32(Synth.rate)) == 1 else {
    FileHandle.standardError.write(
        (String(cString: shell_error()) + "\nFirul Scurt needs SDL2. See the README.\n").data(
            using: .utf8)!)
    exit(1)
}
let game = Game(saveURL: dataFolder().appendingPathComponent("save.json"))
let mixer = Mixer()
let keys: [Int32: String] = [
    27: "esc", 13: "enter", 1_073_741_912: "enter", 9: "tab", 32: "space", 1_073_741_904: "left",
    1_073_741_903: "right",
]
let exitAfter = ProcessInfo.processInfo.environment["FIRUL_EXIT_AFTER"].flatMap(Double.init)  // used by the automated check
let started = Date()
var last = Date()
var running = true

while running && !game.quit {
    var e = ShellEvent()
    while shell_poll(&e) == 1 {
        switch Int(e.kind) {
        case Int(SHELL_QUIT): running = false
        case Int(SHELL_FOCUS_LOST):
            game.fast = false
            game.hold()
        case Int(SHELL_MOVE): game.mouse(Int(e.x), Int(e.y))
        case Int(SHELL_DOWN):
            game.mouse(Int(e.x), Int(e.y))
            game.down(game.mx, game.my)
        case Int(SHELL_UP):
            game.mouse(Int(e.x), Int(e.y))
            game.up(game.mx, game.my)
        case Int(SHELL_KEYUP): if e.key == 32 { game.fast = false }
        case Int(SHELL_KEYDOWN):
            if e.key == 32 { game.fast = true }
            if e.repeat != 0 { break }
            if e.key == 1_073_741_892 || (e.key == 13 && e.alt != 0) {
                shell_toggle_fullscreen()
                break
            }  // F11 or Alt+Enter
            if let k = keys[e.key] {
                game.key(k)
            } else if e.key > 32, e.key < 127 {
                game.key(String(UnicodeScalar(UInt8(e.key))))
            }
        default: break
        }
    }
    let now = Date()
    let dt = max(0.001, min(0.1, now.timeIntervalSince(last)))
    last = now
    game.update(dt)
    game.render()
    shell_present(game.canvas.px, game.scanlines ? 1 : 0)
    mixer.muted = !game.sound
    for c in game.cues { mixer.handle(c) }
    game.cues.removeAll()
    let ahead = Int(Synth.rate * 0.07)
    let queued = Int(shell_audio_queued())  // keep about 70 ms of sound ready
    if queued < ahead {
        let s = mixer.next(ahead - queued)
        shell_audio_push(s, Int32(s.count))
    }
    let spent = Date().timeIntervalSince(now)
    if spent < 0.012 { shell_sleep(Int32((0.0155 - spent) * 1000)) }
    if let x = exitAfter, now.timeIntervalSince(started) > x { running = false }
}
shell_close()
