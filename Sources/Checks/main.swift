// Copyright (c) 2026 @drclcomputers. All rights reserved.
//
// This work is licensed under the terms of the MIT license.
// For a copy, see <https://opensource.org/licenses/MIT>.

import Core
// Headless checks:  swift run -c release Checks [shots-folder]
import Foundation

func ppm(_ c: Canvas, _ path: String) {
    var d = Data("P6\n\(c.w) \(c.h)\n255\n".utf8)
    d.reserveCapacity(c.w * c.h * 3 + 20)
    for i in 0..<(c.w * c.h) {
        let p = c.px[i]
        d.append(UInt8(p & 255))
        d.append(UInt8(p >> 8 & 255))
        d.append(UInt8(p >> 16 & 255))
    }
    try! d.write(to: URL(fileURLWithPath: path))
}
var problems: [String] = []
for l in Lang.allCases {
    Loc.set(l)
    let p = Validate.run()
    if !p.isEmpty {
        print("  " + p.joined(separator: "\n  "))
        problems += p
    }
}
if let p = try? String(contentsOfFile: "Support/Info.plist", encoding: .utf8),
    !p.contains("<key>CFBundleShortVersionString</key><string>\(Game.version)</string>")
{
    problems.append("version")
    print("  Support/Info.plist and Game.version (\(Game.version)) don't match")
}
Loc.set(.en)
if CommandLine.arguments.contains("text") { exit(problems.isEmpty ? 0 : 1) }
if CommandLine.arguments.count > 2, CommandLine.arguments[1] == "gallery" {
    for l in Lang.allCases {
        Loc.set(l)
        let g = Game(saveURL: nil, lang: l)
        for (n, f) in Gallery.shots(g) {
            f()
            g.mouse(639, 359)
            g.render()
            ppm(g.canvas, "\(CommandLine.arguments[2])/\(l.rawValue)_\(n).ppm")
        }
    }
    exit(0)
}
if CommandLine.arguments.count > 2, CommandLine.arguments[1] == "film" {
    var n = 0
    Film.run(night: 3, seed: 11, seconds: 40, fps: 12) { g in
        ppm(g.canvas, String(format: "%@/f%04d.ppm", CommandLine.arguments[2], n))
        n += 1
    }
    exit(0)
}
if CommandLine.arguments.count > 2, CommandLine.arguments[1] == "voices" {  // raw 32-bit float samples, one file per voice
    for v in Voice.allCases {
        var o: [Float] = []
        for k in [0, 1, 3, 2, 4, 0, 3, 1] { o += Synth.voice(Synth.voiceIndex(v, k, k % 2)) }
        try! o.withUnsafeBytes { Data($0) }.write(
            to: URL(fileURLWithPath: "\(CommandLine.arguments[2])/\(v).f32"))
    }
    exit(0)
}
let dir =
    CommandLine.arguments.count > 1 && CommandLine.arguments[1] != "-"
    ? CommandLine.arguments[1] : nil
let seeds = CommandLine.arguments.count > 2 ? Int(CommandLine.arguments[2])! : 4
var failed = !problems.isEmpty
if let d = dir {
    let g = Game(saveURL: nil)
    for (n, f) in Gallery.shots(g) {
        f()
        g.render()
        ppm(g.canvas, "\(d)/g_\(n).ppm")
    }
}
for style in Bot.Style.allCases {
    for seed in 1...seeds {
        let g = Game(saveURL: nil)
        g.newGame(seed: UInt64(seed) * 7919)
        let b = Bot(g, style)
        if let d = dir, seed == 1 {
            b.shots = { n in
                g.render()
                ppm(g.canvas, "\(d)/\(style.rawValue)_\(n).ppm")
            }
        }
        var time = 0.0
        while b.step(1.0 / 30) {
            g.update(1.0 / 30)
            g.cues.removeAll()
            time += 1.0 / 30
            if time > 2.5 * 3600 {
                print("STUCK \(style) \(seed) \(b.dump())")
                failed = true
                break
            }
        }
        let s = g.state
        print(
            "\(style.rawValue) #\(seed): \(b.ending) night \(s.night), \(Int(time / 60)) min, ana \(s.ana) lei \(s.lei) sus \(s.sus) strikes \(s.strikes) trust \(s.trust) slips \(s.reported) false \(s.falseReports) calls \(s.calls) coughs \(s.coughs)"
        )
        if seed == 1 {
            print("   " + b.endedStates.joined(separator: " | "))
            for l in b.log where l.contains("FAILED") { print(l) }
        }
    }
}
// save and resume
let file = FileManager.default.temporaryDirectory.appendingPathComponent(
    "firul-check-\(UUID().uuidString).json")
let g1 = Game(saveURL: file)
g1.newGame(seed: 5)
let b1 = Bot(g1, .honest)
while g1.state.night < 6 {
    _ = b1.step(1.0 / 30)
    g1.update(1.0 / 30)
    g1.cues.removeAll()
}
let g2 = Game(saveURL: file)
g2.resumeForCheck()
let same =
    g2.state.night == g1.state.night && g2.state.lei == g1.state.lei
    && g2.state.flags == g1.state.flags && g2.state.usedAmbient == g1.state.usedAmbient
print("save and resume: \(same ? "ok" : "BROKEN")")
if !same { failed = true }
// the tally of endings survives a restart, and settings from older versions still load
let folder = FileManager.default.temporaryDirectory.appendingPathComponent(
    "firul-check-\(UUID().uuidString)")
let file2 = folder.appendingPathComponent("save.json")
try! FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
try! Data(#"{"lang":"en","sound":false,"scanlines":true}"#.utf8).write(
    to: folder.appendingPathComponent("settings.json"))
let g3 = Game(saveURL: file2, lang: .en)
var tally = !g3.sound && g3.endings.isEmpty
for (i, style) in [Bot.Style.honest, .honest, Bot.Style.allCases.last!].enumerated() {
    g3.newGame(seed: UInt64(i / 2 + 1) * 7919)
    let b = Bot(g3, style)
    while b.step(1.0 / 30) {
        g3.update(1.0 / 30)
        g3.cues.removeAll()
    }
    if i == 1 && g3.endings.count != 1 { tally = false }  // the same ending twice counts once
}
let g4 = Game(saveURL: file2, lang: .en)
tally = tally && !g3.endings.isEmpty && g4.endings == g3.endings && !g4.sound
print("endings: \(g4.endings) \(tally ? "ok" : "BROKEN")")
if !tally { failed = true }
try? FileManager.default.removeItem(at: folder)
// a second game should start with calls that weren't in the first
var echoes: [String: Int] = [:]
for style in Bot.Style.allCases {
    let g = Game(saveURL: nil, lang: .en)
    var before: Set<String> = []
    var repeats: [String] = []
    for game in 1...3 {
        g.newGame(seed: UInt64(game) * 104_729)
        let b = Bot(g, style)
        while b.step(1.0 / 30) {
            g.update(1.0 / 30)
            g.cues.removeAll()
        }
        let small = g.state.usedAmbient
        for id in small where id.hasPrefix("d_") { echoes[id, default: 0] += 1 }
        repeats.append("\(small.intersection(before).count) of \(small.count)")
        before.formUnion(small)
    }
    print(
        "small talk heard before, games 1 to 3, \(style.rawValue): \(repeats.joined(separator: ", "))"
    )
}
print("consequence calls that came up: \(echoes.count)")
if echoes.count < 20 { failed = true }
if let d = ProcessInfo.processInfo.environment["FIRUL_ECHOES"] {
    print(d, echoes.sorted { $0.key < $1.key })
}
// speed and sound
var t0 = Date()
for _ in 0..<600 {
    g1.update(1.0 / 60)
    g1.render()
}
print(String(format: "frame: %.2f ms", Date().timeIntervalSince(t0) / 600 * 1000))
for t in Track.allCases where t != .none {
    t0 = Date()
    let a = Synth.track(t)
    let peak = a.map { abs($0) }.max()!
    let rms = (a.reduce(0) { $0 + $1 * $1 } / Float(a.count)).squareRoot()
    print(
        "track \(t): \(a.count / Int(Synth.rate)) s, peak \(peak), rms \(rms), made in \(String(format: "%.2f", Date().timeIntervalSince(t0))) s"
    )
    if peak > 1 { failed = true }
}
for x in Sfx.allCases {
    let a = Synth.sfx(x)
    if a.contains(where: { !$0.isFinite }) || a.map({ abs($0) }).max()! < 0.02 {
        print("sound \(x) is broken")
        failed = true
    }
}
exit(failed ? 1 : 0)
