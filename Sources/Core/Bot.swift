// Copyright (c) 2026 @drclcomputers. All rights reserved.
//
// This work is licensed under the terms of the MIT license.
// For a copy, see <https://opensource.org/licenses/MIT>.

import Foundation

/// Plays the game through the same mouse events a person would use. Used by the headless checks.
public final class Bot {
    public enum Style: String, CaseIterable {
        case informer, merciful, quiet, honest, sloppy, neglect, turncoat, muddle
    }
    let g: Game, style: Style
    public var log: [String] = [], shots: ((String) -> Void)?, ending = ""
    public var nightSeconds: [Int: Double] = [:], endedStates: [String] = []
    var cool = 0.0, reportedPages: Set<Int> = [], shotTimer = 0.0, last = ""
    public init(_ g: Game, _ s: Style) {
        self.g = g
        style = s
    }
    public func dump() -> String {
        guard let s = g.scene as? Shift else { return String(describing: type(of: g.scene!)) }
        return "q\(s.queue.count) "
            + s.calls.map { "\($0.def.id):\($0.phase)\($0.resolved)" }.joined(separator: " ")
            + " pairs "
            + s.pairs.map { "\($0.call?.def.id ?? "-") \(String(describing: $0.redAt)) \($0.red) " }
            .joined()
    }
    /// For filming: the pointer glides instead of jumping.
    public var smooth = false
    private var path: [(x: Double, y: Double, act: Int)] = [], px = 320.0, py = 300.0, rest = 0.0  // act: 0 move, 1 press, 2 release
    private func glide(_ dt: Double) -> Bool {
        if rest > 0 {
            rest -= dt
            g.mouse(Int(px), Int(py))
            return true
        }
        guard let t = path.first else {
            g.mouse(Int(px), Int(py))
            return false
        }
        let dx = t.x - px
        let dy = t.y - py
        let d = (dx * dx + dy * dy).squareRoot()
        let stepLen = max(60, d * 4.5) * dt
        if d > max(2, stepLen) {
            px += dx / d * stepLen
            py += dy / d * stepLen
            g.mouse(Int(px), Int(py))
            return true
        }
        px = t.x
        py = t.y
        g.mouse(Int(px), Int(py))
        path.removeFirst()
        if t.act == 1 {
            g.down(Int(px), Int(py))
            rest = 0.12
        } else if t.act == 2 {
            g.up(Int(px), Int(py))
            rest = 0.25
        }
        return true
    }
    func click(_ x: Int, _ y: Int) {
        if smooth {
            path += [(Double(x), Double(y), 1), (Double(x), Double(y), 2)]
            return
        }
        g.mouse(x, y)
        g.down(x, y)
        g.up(x, y)
    }
    func dragTo(_ a: (Int, Int), _ b: (Int, Int)) {
        if smooth {
            path += [(Double(a.0), Double(a.1), 1), (Double(b.0), Double(b.1), 2)]
            return
        }
        g.mouse(a.0, a.1)
        g.down(a.0, a.1)
        g.mouse(b.0, b.1)
        g.update(1.0 / 60)
        g.up(b.0, b.1)
    }
    public func step(_ dt: Double) -> Bool {  // false once an ending is on screen
        if smooth && glide(dt) { return true }
        cool -= dt
        nightSeconds[g.state.night, default: 0] += dt
        let name = String(describing: type(of: g.scene!)) + "\(g.state.night)"
        if name != last {
            last = name
            shotTimer = 0
            if g.scene is Audit {
                endedStates.append(
                    "n\(g.state.night) sus \(g.state.sus) ana \(g.state.ana) lei \(g.state.lei)")
            }
        }
        let was = shotTimer
        shotTimer += dt
        for (at, tag) in [(1.6, "a"), (14.0, "b"), (40.0, "c"), (75.0, "d")]
        where was < at && shotTimer >= at { shots?(name + tag) }
        if cool > 0 || g.next != nil { return true }
        cool = 0.35
        switch g.scene {
        case let e as Ending:
            ending = e.e.id
            return false
        case let s as Shift: shift(s)
        case let a as Audit: if a.t > 5 { click(1, 1) }
        case let h as Home:
            if let t = h.talk {
                talk(t)
                return true
            }
            if h.t < 2 { return true }
            // buy what matters most first
            let L = g.state.lei
            h.food = false
            h.heat = false
            h.med = false
            h.rent = false
            h.med = h.sick && L >= h.medCost
            h.food = L >= h.total + h.foodCost
            h.heat = L >= h.total + h.heatCost
            h.rent = h.rentDue && L >= h.total + h.rentCost
            if style == .neglect {
                h.food = false
                h.heat = false
                h.med = false
                h.rent = false
                click(h.sleep.x + 4, h.sleep.y + 4)
                return true
            }
            if g.state.kent > 0 && (g.state.lei < 60) {
                click(h.sell.x + 4, h.sell.y + 4)
            } else {
                click(h.sleep.x + 4, h.sleep.y + 4)
            }
        case let t as Talk: talk(t)
        default: if g.scene.t > 1.8 { click(5, 5) }
        }
        return true
    }
    func talk(_ t: Talk) {
        if t.t < 1.8 { return }
        if t.result != nil {
            click(1, 1)
            return
        }
        let ok = t.buttons().filter { $0.1.on }
        func score(_ c: Choice) -> Int {
            var s = 0
            for e in c.effects {
                let p = e.split(separator: ":")
                if e == "+informer" { s += style == .turncoat ? 90 : style == .informer ? 50 : -50 }
                if e == "+allopen" { s += style == .merciful || style == .muddle ? 60 : 0 }
                if e == "+file" { s += style == .honest ? 60 : 0 }
                if e == "+pulled" { s += style == .quiet ? 60 : 0 }
                guard p.count == 2, let v = Int(p[1]) else { continue }
                switch p[0] {
                case "ana": s += v
                case "trust": s += style == .informer ? 0 : style == .quiet ? v * 2 : v * 6
                case "sus": s -= v
                case "fav": s += style == .informer ? v * 8 : 0
                case "pain": s -= v * 8
                case "price": s -= v * 6
                case "clever": s += v * 8
                default: break
                }
            }
            return s
        }
        let b = ok.max { score($0.0) < score($1.0) }!
        log.append("  \(t.ev.id): \(b.0.text)")
        click(b.1.x + 5, b.1.y + 3)
    }
    func shift(_ s: Shift) {
        if s.ended {
            if s.t - s.endT > 1 { click(200, 130) }
            return
        }
        // reports
        for (k, p) in s.pages.enumerated()
        where !reportedPages.contains(p.id + s.night * 1000) && s.night > 1 && s.night < 14 {
            let tap = s.calls[p.id].def.tap
            if let l = p.lines.firstIndex(where: {
                s.active($0.offence) && Int($0.shown) >= $0.text.count
            }) {
                if style == .informer || style == .muddle
                    || (style == .honest || style == .turncoat) && tap || style == .quiet && tap
                    || style == .sloppy && s.g.state.rng.int(40) == 0
                {
                    s.pageIdx = k
                    if let r = s.lineRects(p).first(where: { $0.0 == l }) {
                        if p.marked != l { click(500, r.1.0 + 2) }
                        click(s.reportB.x + 4, s.reportB.y + 4)
                        reportedPages.insert(p.id + s.night * 1000)
                        if !p.reported && !smooth {
                            log.append("  REPORT FAILED \(s.calls[p.id].def.id)")
                        }
                    }
                    return
                }
            }
        }
        for i in s.pairs.indices {
            guard let a = s.pairs[i].call else { continue }
            if a.phase == .done {
                let p = Shift.jack(a.def.from)
                click(p.0, p.1)
                return
            }
            if a.phase == .asking && a.timer > 1.5 && s.pairs[i].creamAt == nil {
                if s.forbidden(a) != nil && style != .sloppy
                    || (s.night == 14 && a.def.id == "f_order" && style != .informer)
                {
                    let p = Shift.jack(a.def.from)
                    dragTo(p, (300, 240))
                    return
                }
                let h = Shift.hole(i)
                let to = style == .sloppy && s.g.state.rng.int(5) == 0 ? 27 : a.def.to
                dragTo((h.0 + 14, 250), Shift.jack(to))
                return
            }
            if a.phase == .talking && s.listening == i && style == .merciful && s.canCough
                && a.idx + 1 < a.def.lines.count && s.active(a.def.lines[a.idx + 1].offence)
                && a.def.tap
            {
                s.key("c")
                return
            }
        }
        if let a = s.calls.first(where: { $0.phase == .waiting }),
            let i = s.pairs.indices.first(where: { s.pairs[$0].call == nil && !s.pairs[$0].broken })
        {
            let h = Shift.hole(i)
            if abs(s.pairs[i].red.1 - 252) < 2 {
                dragTo((h.0 - 14, 250), Shift.jack(a.def.from))
                return
            }
        }
        // listen to tapped lines first
        if let i = s.pairs.indices.first(where: {
            s.pairs[$0].call?.phase == .talking && s.pairs[$0].call!.def.tap
        }), s.listening != i {
            let h = Shift.hole(i)
            click(h.0, 340)
        } else if s.listening == nil,
            let i = s.pairs.indices.first(where: { s.pairs[$0].call?.phase == .talking })
        {
            let h = Shift.hole(i)
            click(h.0, 340)
        }
    }
}
/// Plays one night on camera.
public enum Film {
    public static func run(
        night: Int, seed: UInt64, seconds: Double, fps: Double, _ frame: (Game) -> Void
    ) {
        let g = Game(saveURL: nil, lang: .en)
        g.state = GameState()
        g.state.rng = Rng(seed)
        g.state.night = night
        g.state.known = [15, 16, 21, 22, 24, 31, 33, 36, 46, 58]
        let s = Shift(g)
        g.scene = s
        let b = Bot(g, .informer)
        b.smooth = true
        var t = 0.0
        while t < seconds {
            // hurry through small talk, slow down for what matters
            let live = s.listening.flatMap { s.pairs[$0].call }
            g.fast =
                live.map {
                    $0.phase == .talking
                        && !($0.idx >= 0 && $0.idx < $0.def.lines.count
                            && s.active($0.def.lines[$0.idx].offence))
                        && $0.idx >= 0
                } ?? false
            let n = Int(60 / fps)
            for _ in 0..<n {
                _ = b.step(1.0 / 60)
                g.update(1.0 / 60)
                g.cues.removeAll()
            }
            let was = g.fast
            g.fast = false
            g.render()
            g.fast = was
            frame(g)
            t += 1 / fps
        }
    }
}
/// Puts single screens on stage for visual checks.
public enum Gallery {
    static func troubles(_ g: Game) -> [(String, () -> Void)] {
        func shift(_ n: Int, _ seconds: Double) -> Shift {
            g.state = GameState()
            g.state.night = n
            g.state.known = Set(Directory.lines.map { $0.n })
            let s = Shift(g)
            let b = Bot(g, .honest)
            g.scene = s
            for _ in 0..<Int(seconds * 30) {
                _ = b.step(1.0 / 30)
                g.update(1.0 / 30)
                g.cues.removeAll()
            }
            return s
        }
        func busiest(_ n: Int) -> Shift {
            let s = shift(n, 20)
            let b = Bot(g, .honest)
            for _ in 0..<3000 where s.pairs.filter({ $0.creamAt != nil }).count < 3 {
                _ = b.step(1.0 / 30)
                g.update(1.0 / 30)
                g.cues.removeAll()
            }
            return s
        }
        return [
            ("t_plain", { _ = busiest(7) }),
            (
                "t_lit",
                {
                    let s = busiest(7)
                    s.light(s.pairs.firstIndex { $0.creamAt != nil } ?? 0)
                }
            ),
            (
                "t_loss",
                {
                    let s = busiest(7)
                    if let i = s.pairs.firstIndex(where: { $0.call?.phase == .talking }) {
                        s.pull(i)
                    }
                    for _ in 0..<20 { g.update(1.0 / 30) }
                }
            ),
            (
                "t_frost",
                {
                    let s = shift(8, 25)
                    s.frostUntil = s.t + 60
                    g.mouse(620, 300)
                    for _ in 0..<400 { g.update(1.0 / 30) }
                    for x in 0..<30 {
                        g.mouse(60 + x * 9, 110 + x)
                        g.update(1.0 / 30)
                    }
                    s.tip = (
                        L(
                            "The heating's gone and the board's freezing over. Wipe it with the mouse."
                        ), s.t + 9
                    )
                }
            ),
            (
                "t_lamps",
                {
                    let s = shift(3, 0)
                    s.clockP = 0.41
                    for _ in 0..<150 { g.update(1.0 / 30) }
                }
            ),
            (
                "t_crossed",
                {
                    let s = busiest(6)
                    let b = Bot(g, .honest)
                    for _ in 0..<6000
                    where s.page?.lines.filter({ $0.text.hasPrefix("~") }).count ?? 0 < 2 {
                        s.crossedUntil = s.t + 60
                        _ = b.step(1.0 / 30)
                        g.update(1.0 / 30)
                        g.cues.removeAll()
                    }
                }
            ),
            (
                "t_sheet",
                {
                    let s = busiest(7)
                    s.wrongs = 2
                    s.dropped = 3
                    let a = Audit(g, s)
                    a.t = 99
                    a.shown = a.rows.count
                    g.scene = a
                }
            ),
            (
                "t_pause",
                {
                    _ = shift(8, 30)
                    g.hold()
                }
            ),
            (
                "t_major",
                {
                    g.paused = false
                    g.state.night = 1
                    let b = Briefing(g)
                    b.t = 9
                    b.page = 2
                    b.shown = 999
                    g.scene = b
                }
            ),
        ]
    }
    public static func shots(_ g: Game) -> [(String, () -> Void)] {
        var o: [(String, () -> Void)] = [
            ("title", { g.scene = Title(g) }),
            (
                "endings",
                {
                    g.endings = ["e_dead", "e_through", "e_blood"]
                    g.scene = EndingsPage(g)
                }
            ),
            (
                "title2",
                {
                    let s = Title(g)
                    s.progress = 64
                    g.scene = s
                }
            ),
        ]
        for e in Content.endings {
            o.append(
                (
                    e.id,
                    {
                        g.scene = Ending(g, e)
                        g.scene.t = 60
                    }
                ))
        }
        o.append(
            (
                "fates",
                {
                    g.state.night = 14
                    g.state.flags = [
                        "prof_taken", "couple_free", "tudor_taken", "iustin_taken", "kid_orange",
                        "name_ilinca", "soldiers",
                    ]
                    let e = Ending(g, Content.endings[4])
                    e.page = 1
                    e.t = 60
                    g.scene = e
                }
            ))
        for n in [8, 13] {
            o.append(
                (
                    "rules\(n)",
                    {
                        g.state.night = n
                        g.state.hurt = true
                        let s = Shift(g)
                        s.tab = 1
                        for _ in 0..<200 {
                            s.t += 0.05
                            s.update(0.05)
                        }
                        g.scene = s
                    }
                ))
        }
        for n in [2, 5, 13] {
            o.append(
                (
                    "gap\(n)",
                    {
                        g.state.night = n
                        let s = DayGap(g)
                        s.t = s.flips + 1
                        s.torn = s.gap
                        g.scene = s
                    }
                ))
            o.append(
                (
                    "tear\(n)",
                    {
                        g.state.night = n
                        let s = DayGap(g)
                        s.t = 1.15
                        s.torn = 1
                        g.scene = s
                    }
                ))
        }
        o += troubles(g)
        for h in Content.home where ["h3", "h6", "h9", "h10", "h13"].contains(h.id) {
            o.append(
                (
                    h.id,
                    {
                        g.state = GameState()
                        g.state.lei = 80
                        g.state.night = h.night
                        let s = Home(g)
                        s.talk?.shown = 9999
                        g.scene = s
                    }
                ))
        }
        o.append(
            (
                "shift",
                {
                    g.state = GameState()
                    g.state.night = 13
                    g.state.known = Set(Directory.lines.map { $0.n })
                    let s = Shift(g)
                    let b = Bot(g, .honest)
                    g.scene = s
                    for _ in 0..<900 {
                        _ = b.step(1.0 / 30)
                        g.update(1.0 / 30)
                        g.cues.removeAll()
                    }
                    s.listen(s.pairs.firstIndex { $0.call != nil } ?? 0)
                }
            ))
        for q in Content.questions + Content.special {
            o.append(
                (
                    q.id,
                    {
                        let s = Talk(g, q) {}
                        s.shown = 9999
                        g.scene = s
                    }
                ))
        }
        o.append(
            (
                "summary",
                {
                    let s = Interrogation(g)
                    s.pain = 2
                    s.price = 2
                    g.state.lei = 200
                    g.state.strikes = 3
                    s.left = []
                    s.finished()
                    s.shown = 9999
                    g.scene = s
                }
            ))
        o.append(
            (
                "ledger",
                {
                    g.state = GameState()
                    g.state.night = 12
                    g.state.ana = 26
                    g.state.lei = 120
                    let s = Home(g)
                    s.talk = nil
                    s.plan()
                    s.t = 60
                    g.scene = s
                }
            ))
        for n in [1, 6, 11, 13, 14] {
            o.append(
                (
                    "news\(n)",
                    {
                        g.state = GameState()
                        g.state.night = n
                        var all: [String] = []
                        for (_, v) in Content.nights {
                            for case .call(let c) in v {
                                for i in c.news.indices { all.append("@\(c.id)/\(i)") }
                            }
                        }
                        g.state.news = Array(
                            all.sorted { Content.news($0).count > Content.news($1).count }
                                .dropFirst(n).prefix(3))
                        if n == 14 { g.state.flags = ["blank"] }
                        let s = Newspaper(g)
                        s.t = 5
                        g.scene = s
                    }
                ))
        }
        return o
    }
}
public enum Validate {
    /// Things a simulated player never touches: lit cables, money shown on the spot, and the three troubles.
    static func controls(_ e: inout [String]) {
        func check(_ ok: Bool, _ what: String) { if !ok { e.append("shift: " + what) } }
        func start(_ night: Int) -> (Game, Shift) {
            let g = Game(saveURL: nil, lang: Loc.lang)
            g.state.night = night
            let s = Shift(g)
            g.scene = s
            return (g, s)
        }
        func wait(_ g: Game, _ seconds: Double) {
            for _ in 0..<Int(seconds * 60) { g.update(1.0 / 60) }
        }
        // answer, light the pair up from its instrument and from the cable itself
        let (g, s) = start(4)
        wait(g, 5)
        if let a = s.calls.first {
            s.answer(0, a.def.from)
            wait(g, 1)
            check(s.litPair == nil, "nothing is lit by itself")
            let h = Shift.hole(0)
            g.down(h.0, 320)
            check(s.litPair == 0, "the instrument lights its cables")
            wait(g, 6)
            check(s.litPair == 0, "they stay lit while the button is down")
            g.up(h.0, 320)
            wait(g, 5)
            check(s.litPair == nil, "and go out after a while")
            let r = s.pairs[0].ropeR
            check(s.cable(Int(r.x[6]), Int(r.y[6])) == 0, "the cable can be clicked")
            check(s.cable(20, 40) == nil, "the window isn't a cable")
            // refusing it costs five lei, there and then, and on the sheet
            let lawful = s.forbidden(a) == nil
            s.pull(0)
            check(s.lost == (lawful ? 5 : 0) && s.losses.count == s.lost / 5, "money lost is shown")
            let sheet = s.settle().filter { $0.1 == "-5" }.count
            check(sheet == s.lost / 5, "money lost is on the sheet")
        } else {
            e.append("shift: no call")
        }
        // frost comes, a sleeve clears it, and it goes
        let (f, z) = start(8)
        z.clockP = 0.26
        f.mouse(600, 300)
        wait(f, 12)
        check(z.frost.filter { $0 > 0.4 }.count > 900, "frost")
        for x in 0..<40 {
            f.mouse(10 + x * 10, 100)
            f.update(1.0 / 60)
        }
        check(z.frost[5 * 53 + 20] < 0.05, "frost is wiped")
        wait(f, 80)
        check(!z.frost.contains { $0 > 0 }, "frost melts")
        // the lamps go in the row of the next caller, and come back
        let (l, w) = start(3)
        w.clockP = 0.41
        wait(l, 6)
        check(w.deadRow != nil && w.deadRow == w.calls.last.map { $0.def.from / 10 }, "lamps")
        wait(l, 80)
        check(w.deadRow == nil, "lamps are changed")
        // voices
        for v in Voices.allCases {
            let q = Game(saveURL: nil, lang: Loc.lang)
            q.voices = v
            var sp = Speech()
            var n = 0
            let line = String(repeating: "la ", count: 40)
            for i in 0..<line.count { sp.say(q, line, i, i + 1, .man, 0.04) }
            for c in q.cues { if case .voice = c { n += 1 } }
            check(v == .all ? n > 8 : v == .few ? n == 4 : n == 0, "voices \(v)")
        }
    }
    public static func run() -> [String] {
        var e: [String] = Loc.problems
        let known = Set(Directory.lines.map { $0.n })
        var ids = Set<String>()
        var words = 0
        var n = 0
        func glyphs(_ q: String, _ id: String) {
            for u in q.unicodeScalars where u != "\n" && Font.body.glyphs[u.value] == nil {
                e.append("glyph \(u) in \(id)")
            }
        }
        var all: [CallDef] = Content.ambient
        for k in 1...14 {
            for s in Content.nights[k]! { if case .call(let c) = s { all.append(c) } }
        }
        var set = Set<String>()
        let events: [EventDef] =
            Content.home + Content.questions + Content.special + Content.endings
        for c in all {
            for ef in c.effects {
                for tok in ef.1 where tok.hasPrefix("+") { set.insert(String(tok.dropFirst())) }
            }
        }
        for ev in events {
            for ch in ev.choices {
                for tok in ch.effects where tok.hasPrefix("+") {
                    set.insert(String(tok.dropFirst()))
                }
            }
        }
        for c in all {
            n += 1
            words += (c.ask + c.lines.map { " " + $0.text }.joined()).split(separator: " ").count
            if !ids.insert(c.id).inserted { e.append("dup \(c.id)") }
            if !known.contains(c.from) || (c.to != 0 && !known.contains(c.to)) || c.from == c.to {
                e.append("line \(c.id)")
            }
            if c.ask.isEmpty || c.lines.isEmpty { e.append("empty \(c.id)") }
            for l in c.lines {
                if let o = l.offence, categoryFrom[o] == nil { e.append("cat \(o)") }
                if c.to == 0 && l.who == "B" { e.append("B in operator call \(c.id)") }
            }
            for i in c.ifs {
                let k = i.replacingOccurrences(of: "!", with: "")
                if !set.contains(k) && !["prof_taken", "pana_taken", "couple_split"].contains(k) {
                    e.append("unset flag \(k) in \(c.id)")
                }
            }
            var strs: [String] = [c.ask]
            for l in c.lines { strs.append(l.text) }
            for w in c.news { strs.append(w.1) }
            for q in strs { glyphs(q, c.id) }
        }
        var texts: [String] = []
        for k in Nights.all {
            texts += [k.head, k.lead, k.side, k.rule]
            texts += k.brief
        }
        for ev in events {
            texts += [ev.text, ev.title]
            for ch in ev.choices { texts += [ch.text, ch.result] }
        }
        for q in texts {
            words += q.split(separator: " ").count
            glyphs(q, String(q.prefix(24)))
        }
        for q in Loc.ui.values {
            words += q.split(separator: " ").count
            glyphs(q, "ui")
        }
        for l in Directory.lines {
            glyphs(l.name, "directory")
            if Font.tiny.width(l.name) > 86 {
                e.append("too wide: \(l.name) \(Font.tiny.width(l.name))")
            }
            if Font.tiny.width(l.tag) > 45 {
                e.append("too wide: \(l.tag) \(Font.tiny.width(l.tag))")
            }
        }
        // does everything fit?
        let F = Font.body
        func fits(_ what: String, _ size: Int, _ max: Int) {
            if size > max { e.append("doesn't fit: \(what) (\(size) of \(max))") }
        }
        let g = Game(saveURL: nil, lang: Loc.lang)
        for ev in Content.home + Content.questions + Content.special {
            let home = Content.home.contains { $0.id == ev.id }
            let t = Talk(g, ev, x: 12, w: home ? 408 : 460) {}
            fits("event \(ev.id)", t.boxH, home ? 178 : 196)
            for c in ev.choices {
                fits(
                    "result \(ev.id)", F.wrap(c.result, t.boxW - 28).count * 11 + 20,
                    max(t.boxH, 60))
            }
        }
        for ev in Content.endings {
            fits("ending \(ev.id)", F.wrap(ev.text, 452).count * 12 + 50, 300)
            fits("title \(ev.id)", Font.head.width(ev.title), 450)
        }
        for (i, n) in Nights.all.enumerated() {
            let head =
                i == 13
                ? L("GREAT RALLY IN BUCHAREST PROVES UNITY; ENTHUSIASM INTERRUPTS BROADCAST")
                : n.head
            fits("headline \(i + 1)", Font.head.wrap(head, 420).count, 2)
            fits("article \(i + 1)", F.wrap(n.lead, 262).count, 9)
            let sd = n.side.components(separatedBy: "|")
            if sd.count == 2 {
                fits(
                    "side \(i + 1)", F.wrap(sd[0], 200).count * 10 + F.wrap(sd[1], 200).count * 10,
                    135)
            }
            for b in n.brief { fits("briefing \(i + 1)", F.wrap(b, 328).count * 12, 150) }
            fits("rule \(i + 1)", Font.tiny.wrap(n.rule, 200).count, 4)
        }
        controls(&e)
        for s in Game.voiceLabels { fits(s, F.width(L(s)), 160) }
        for s in [
            L("The lamps in row %@ have burnt out. Watch for a number plate that rattles.", 5),
            L("Crossed lines. For a while you'll hear bits of the other calls too."),
            L("The heating's gone and the board's freezing over. Wipe it with the mouse."),
        ] { fits("tip", F.wrap(s, 196).count, 5) }
        let five = "  -5 \(coin)"
        for s in [
            L("Line %@ gave up waiting.", 58), L("You refused line %@.", 58),
            L("You cut line %@ off.", 58), L("Wrong line: %@.", 58),
        ] { fits("message \(s)", F.width(s + five), 400) }
        for s in ["Wrong numbers: %@", "Lost, cut or refused: %@"] {
            fits(s, F.width(L(s, "10 x 5 \(coin)")), 262)
        }
        fits("purse", Font.tiny.width("999 \(coin)-45"), 48)
        fits("continue", F.width(L("Continue - %@% complete", 100)), 210)
        if EndingsPage.hints.count != Content.endings.count { e.append("ending hints") }
        for h in EndingsPage.hints { fits("hint", F.wrap(L(h), 440).count, 1) }
        fits("not found", F.width(L("Not found yet")), 440)
        fits("go back", Font.tiny.width(L("Click anywhere to go back.")), 440)
        let people = [
            31: "prof", 34: "pana", 36: "veta", 47: "tudor", 35: "iustin", 32: "marcu",
        ]
        for c in Content.ambient where !c.ifs.isEmpty {  // conditional calls must know who may be missing
            for n in [c.from, c.to] {
                if let p = people[n], !c.ifs.contains(where: { $0.hasSuffix(p + "_taken") }) {
                    e.append("\(c.id) ignores \(p)_taken")
                }
            }
        }
        for c in Content.ambient where !c.ifs.isEmpty {
            for n in c.lo...c.hi {
                let t = Game(saveURL: nil, lang: Loc.lang)
                t.state.night = n
                t.state.flags = Set(c.ifs.filter { !$0.hasPrefix("!") })
                if !Shift(t).fits(c) { e.append("\(c.id) can never come on night \(n)") }
            }
        }
        for c in Content.ambient where c.to == 0 && c.hi > 12 { e.append("password for \(c.id)") }
        fits("endings", F.width(L("Endings: %@/%@", 8, 8)), 200)
        for k in ["The next day", "Two days later", "Three days later", "Four days later"] {
            fits(L(k), Font.head.width(L(k)), 500)
        }
        for i in 1..<14 {
            let d = DayGap.days[i] - DayGap.days[i - 1]
            if d < 1 || d > 4 { e.append("calendar \(i + 1)") }
        }
        for (i, n) in Nights.all.enumerated() {
            let d = DayGap.days[i]
            if !n.date.contains("\(d > 30 ? d - 30 : d)") {
                e.append("calendar and date differ: \(n.date)")
            }
        }
        for (k, w) in [
            ("Send slip (R)", 96), ("Cough (C)", 96), ("Sign the report", 156), ("New shift", 214),
            ("Leave the shift", 116), ("Sound: off", 116), ("Scanlines: off", 116), ("Go", 74),
            ("Sell 1 packet of Kent (+25)", 164), ("Sleep", 164), ("REPORTED", 80), ("UNITY?", 108),
        ] { fits("button \(L(k))", F.width(L(k)), w) }
        for k in ["BROKEN", "WHO TO?", "RINGING", "WRONG", "TALKING", "FINISHED", "FREE"] {
            fits(L(k), Font.tiny.width(L(k)), 50)
        }
        for r in Directory.rows { fits(L(r), Font.tiny.width(L(r)), 41) }
        for k in ["DIRECTORY", "DIRECTIVES"] { fits(L(k), Font.tiny.width(L(k)), 98) }
        fits(L("LISTEN"), Font.tiny.width(L("LISTEN")), 40)
        for k in [
            "insults to the Party or the Leader", "selling or bartering goods",
            "plans to cross the border", "typewriters, leaflets", "the code words above",
            "strikes, gatherings",
        ] { fits(L(k), Font.tiny.width("- " + L(k)), 202) }
        fits(
            "permits",
            Font.tiny.width(
                L("PERMITS FOR LINE 55:") + "  " + Shift.permits.joined(separator: "  ")), 202)
        fits("code", Font.tiny.width(L("CODE WORDS:  quince jam,  ripe walnuts")), 202)
        fits("medicine", F.width(L("Medicine for Ana")), 120)
        fits("rent", F.width(L("Rent, block B2")), 120)
        fits("TV", Font.tiny.width(L("20:00  News.  20:20  Good news.")), 190)
        fits("TV end", Font.tiny.width(L("22:00  End of programme. Bulbs off.")), 190)
        for k in [
            "Song and dance about steel.", "The Leader visits a hen farm.",
            "The hen farm thanks the Leader.", "A film. The end is missing.",
            "A test card, by candlelight.",
        ] { fits(L(k), Font.tiny.width("20:40  " + L(k)), 190) }
        fits("hold bar", Font.tiny.width(L("Space: faster    Esc: hold")), 190)
        fits("file", Font.tiny.width(L("File: %@", susWord(99))), 116)
        fits(
            "stats",
            F.width(
                L(
                    "%@ calls connected.  %@ slips sent.  %@ of them for nothing.  %@ coughs.", 188,
                    88, 88, 88)), 440)
        fits("pause title", Font.head.width(L("LINE ON HOLD")), 164)
        fits("ana", F.width(L("Ana is %@", anaWord(1))), 168)
        fits("shift over", F.width(L("06:00. The shift is over.")), 174)
        fits("file line", F.width(L("Your file: %@", susWord(60))), 164)
        fits("purse", F.width(L("Purse: %@ lei, %@ Kent", 888, 8)), 164)
        fits(
            "masthead",
            Font.tiny.width(L("Workers of the county, unite!  50 bani"))
                + Font.tiny.width(Nights.all[1].date), 400)
        print("\(Loc.lang.title): \(n) calls, \(words) words")
        return e
    }
}
