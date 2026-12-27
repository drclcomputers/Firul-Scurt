// Copyright (c) 2026 @drclcomputers. All rights reserved.
//
// This work is licensed under the terms of the MIT license.
// For a copy, see <https://opensource.org/licenses/MIT>.

import Foundation

final class Page {
    struct L {
        let who: Character
        let text: String
        let offence: String?
        var shown = 0.0
    }
    let title: String
    let id: Int
    var lines: [L] = []
    var marked: Int?, reported = false
    init(_ t: String, _ id: Int) {
        title = t
        self.id = id
    }
}
final class ActiveCall {
    enum Phase { case waiting, asking, ringing, wrong, talking, done, gone }
    let def: CallDef, page: Page, ask: String
    var phase = Phase.waiting, timer = 0.0, patience = 0.0, idx = -1
    var cleared = false, connected = false, warned = false, spokenOffence: String?,
        resolved = false, badPassword = false, illegal: String?
    init(_ d: CallDef, _ p: Page, _ a: String) {
        def = d
        page = p
        ask = a
    }
}
struct Pair {
    var call: ActiveCall?
    var redAt: Int?, creamAt: Int?
    var red: (Double, Double), cream: (Double, Double)
    var ropeR: Rope, ropeC: Rope
    var needle = 0.1, broken = false
}

final class Shift: Scene {
    override var music: Track { .shift }
    static let permits = ["K-204", "K-219", "K-377", "L-118"]
    let night: Int, info: NightInfo
    /// What had already happened when the shift began. Calls that answer an earlier choice wait for the next night.
    let before: Set<String>
    var echoes = 0
    var pairs: [Pair] = []
    var queue: [Slot], total: Int, arrived = 0, gapT = 0.0, clockP = 0.0
    var calls: [ActiveCall] = []
    var listening: Int?, pages: [Page] = [], pageIdx = -1
    var drag: (pair: Int, red: Bool, from: Int?, sx: Int, sy: Int)?
    var tab = 0, notes: [(String, Double, Px)] = []
    var ended = false, endT = 0.0, darkUntil = -1.0, darkMarks: [Double] = [], dark = 0.0
    var slipT = -1.0, slips = 0, goodSlips = 0, badSlips = 0, wrongs = 0, dropped = 0,
        properRefusals = 0, violations: [String] = [], legit = 0, usedJacks: Set<Int> = []
    var speech = Speech()
    /// The pair whose cables are lit up, since when, and whether the button is still down.
    var glow: (pair: Int, at: Double)?, pressed = false
    /// Money lost on the spot: where on the board, when.
    var losses: [(x: Int, y: Int, at: Double)] = [], lost = 0
    var trouble: [(at: Double, kind: Trouble)] = [], tip: (String, Double)?
    var crossedUntil = -1.0, lampsDue = false, deadRow: Int?, deadUntil = -1.0
    var frost = [Double](repeating: 0, count: 53 * 20), frostUntil = -1.0, wiped = (-1, -1)
    static let boardTop = 62, cellW = 46, cellH = 31, gridX = 50

    override init(_ g: Game) {
        night = g.state.night
        before = g.state.flags
        info = Nights.all[night - 1]
        var q = Content.nights[night]!
        if night >= 2 && night <= 13 {
            for _ in 0..<(night == 2 ? 4 : night == 3 ? 3 : 4) {
                q.insert(.ambient, at: min(q.count, 2 + g.state.rng.int(max(1, q.count - 2))))
            }
        }
        queue = q
        total = q.count
        super.init(g)
        if night == 10 { g.state.known = [] }
        let n = info.cords
        for i in 0..<n {
            let h = Shift.hole(i)
            pairs.append(
                Pair(
                    red: (Double(h.0 - 14), 252), cream: (Double(h.0 + 14), 252),
                    ropeR: Rope(Double(h.0 - 14), 268), ropeC: Rope(Double(h.0 + 14), 268)))
        }
        if g.state.hurt { pairs[n - 1].broken = true }
        if [5, 10].contains(night) {
            darkMarks = [0.3, 0.68]
        } else if night == 11 || night == 13 {
            darkMarks = [0.5]
        }
        trouble = Shift.troubles[night] ?? []
        gapT = info.gap - 3
    }
    static func hole(_ i: Int) -> (Int, Int) { (50 + i * 82, 268) }
    static func jack(_ n: Int) -> (Int, Int) {
        (gridX + cellW * (n % 10 - 1) + 28, boardTop + cellH * (n / 10 - 1) + 11)
    }
    func note(_ s: String, _ c: Px = P.creamHi) {
        notes.append((s, t, c))
        if notes.count > 3 { notes.removeFirst() }
    }
    var minutes: Int { 22 * 60 + Int(clockP * 480) }
    var clockText: String {
        let m = minutes % 1440
        return String(format: "%02d:%02d", m / 60, m % 60)
    }
    func active(_ cat: String?) -> Bool { cat.map { night >= (categoryFrom[$0] ?? 99) } ?? false }
    func busy(_ n: Int) -> Bool {
        calls.contains {
            !$0.resolved && ($0.def.from == n || $0.def.to == n)
                || ($0.phase == .done && !$0.cleared && ($0.def.from == n || $0.def.to == n))
        }
    }

    // MARK: arrivals
    func arrive() {
        guard let slot = queue.first else { return }
        var d: CallDef
        switch slot {
        case .call(let c):
            if !g.state.has(c.ifs) {
                queue.removeFirst()
                total -= 1
                arrive()
                return
            }
            if busy(c.from) || (c.to != 0 && busy(c.to)) { return }
            d = c
        case .ambient:
            let pool = Content.ambient.filter {
                $0.lo <= night && night <= $0.hi && !g.state.usedAmbient.contains($0.id)
                    && fits($0)
            }
            if pool.isEmpty {
                queue.removeFirst()
                total -= 1
                arrive()
                return
            }
            let free = pool.filter { !busy($0.from) && !busy($0.to) }
            if free.isEmpty { return }
            // consequences first, up to three a night; then whatever the player hasn't heard in earlier games
            let echo = free.filter { !$0.ifs.isEmpty }
            let plain = free.filter { $0.ifs.isEmpty }
            let wantEcho = !echo.isEmpty && echoes < 3 && g.state.rng.int(4) > 0
            var use = wantEcho || plain.isEmpty ? echo : plain
            let fresh = use.filter { !g.heard.contains($0.id) }
            if !fresh.isEmpty { use = fresh }
            let last = use.filter { $0.hi <= night + 2 }
            if !last.isEmpty && g.state.rng.int(3) > 0 { use = last }
            d = use[g.state.rng.int(use.count)]
            if !d.ifs.isEmpty { echoes += 1 }
            g.state.usedAmbient.insert(d.id)
            if d.lines.contains(where: { active($0.offence) }) {
                d.tap = night >= 4 && g.state.rng.int(3) == 0
            } else if night >= 4 {
                d.tap = g.state.rng.int(6) == 0
            }
        }
        queue.removeFirst()
        arrived += 1
        gapT = 0
        var ask = d.ask
        var bad = false
        if night == 13, case .ambient = slot {
            let no = [
                L("The password? Since when is there a password?"),
                L("The word is... GRAVEL? It was a stone."),
                L("And the word, yes, I had it. GRANARY."),
                L("I'm not allowed to say the word, am I?"),
            ]
            let yes = [
                L("The word is GRANITE."), L("GRANITE. Is that right?"),
                L("They told me to say GRANITE."),
            ]
            if g.state.rng.int(5) < 2 {
                bad = true
                ask += " " + no[g.state.rng.int(4)]
            } else {
                ask += " " + yes[g.state.rng.int(3)]
            }
        }
        let p = Page("\(d.from) > \(d.to == 0 ? "" : "?")", calls.count)
        let a = ActiveCall(d, p, ask)
        a.badPassword = bad
        a.patience = night == 1 ? 90 : 48
        calls.append(a)
        g.sfx(.buzz)
        if lampsDue && night < 14 {
            lampsDue = false
            deadRow = d.from / 10
            deadUntil = t + 75
            g.sfx(.power)
            tip = (
                L(
                    "The lamps in row %@ have burnt out. Watch for a number plate that rattles.",
                    d.from / 10), t + 12
            )
        }
    }
    /// May this ambient call come tonight? Conditional calls say themselves who has to be there.
    func fits(_ c: CallDef) -> Bool {
        if c.ifs.isEmpty { return !gone(c.from) && !gone(c.to) }
        return g.state.has(c.ifs) && c.ifs.allSatisfy { $0.hasPrefix("!") || before.contains($0) }
    }
    /// People who have been taken away don't make or receive small talk.
    func gone(_ n: Int) -> Bool {
        let f = g.state.flags
        switch n {
        case 31: return f.contains("prof_taken")
        case 34: return f.contains("pana_taken")
        case 36: return f.contains("veta_taken")
        case 47: return f.contains("tudor_taken")
        case 35: return f.contains("iustin_taken")
        case 38, 41: return night >= 10 || f.contains("couple_taken")
        case 32: return f.contains("marcu_taken")
        default: return false
        }
    }
    /// Why this call may not be connected right now, or nil.
    func forbidden(_ a: ActiveCall) -> String? {
        let d = a.def
        if a.badPassword { return L("no password") }
        if d.refuse {
            return d.to == 55
                ? L("no valid permit") : night == 13 ? L("no password") : L("line 52 is closed")
        }
        if night >= 11 && night < 14 && (d.to == 52 || d.from == 52) {
            return L("line 52 is closed")
        }
        if night == 8 && minutes >= 1440 && (31...48).contains(d.from) && !(11...18).contains(d.to)
            && d.to != 58 && d.to != 0
        {
            return L("curfew")
        }
        return nil
    }

    // MARK: per-frame
    override func update(_ dt0: Double) {
        let dt = g.fast ? dt0 * 3 : dt0
        // clock follows the queue so that story beats stay on time
        let target = min(
            1,
            (Double(max(0, arrived - 1)) + min(1, gapT / info.gap) * (queue.isEmpty ? 0.6 : 0.95))
                / Double(max(1, total)))
        if clockP < target { clockP = min(target, clockP + dt * 0.02) }
        if let m = darkMarks.first, clockP >= m {
            darkMarks.removeFirst()
            darkUntil = t + 24
            g.sfx(.power)
            note(L("The power's gone. The lamps run on batteries."))
        }
        let wantDark = t < darkUntil ? 1.0 : 0.0
        if dark > 0.9 && wantDark == 0 { g.sfx(.relay) }
        dark += (wantDark - dark) * min(1, dt0 * 5)
        troubles(dt0)
        if pressed { glow?.at = t }
        gapT += dt
        let waiting = calls.filter { $0.phase == .waiting }.count
        let live = calls.filter { !$0.resolved }.count
        if !queue.isEmpty {
            let first = night == 1 && arrived <= 2 && live > 0  // the very first calls come one at a time
            if !first && (gapT >= info.gap && waiting < 3 || (live == 0 && gapT > 2.2)) { arrive() }
        }
        for i in pairs.indices { stepPair(i, dt, dt0) }
        for a in calls where a.phase == .waiting {
            a.timer += dt0
            if Int(a.timer / 2.6) != Int((a.timer - dt0) / 2.6) && a.timer > 2 {
                g.sfx(.buzz, 0.45)
            }
            if a.timer > a.patience {
                a.phase = .gone
                a.resolved = true
                fail(a, L("Line %@ gave up waiting.", a.def.from))
            }
        }
        if !ended && queue.isEmpty && calls.allSatisfy({ $0.resolved })
            && pairs.allSatisfy({ $0.call == nil || $0.call!.phase == .done })
        {
            ended = true
            endT = t
            note(L("The last call's done. Six o'clock."))
        }
        if ended { clockP = min(1, clockP + dt0 * 0.3) }
        if slipT >= 0 {
            slipT += dt0
            if slipT > 1.1 { slipT = -1 }
        }
    }
    func stepPair(_ i: Int, _ dt: Double, _ dt0: Double) {
        let h = Shift.hole(i)
        func ease(_ p: (Double, Double), _ to: (Double, Double)) -> (Double, Double) {
            let k = min(1, dt0 * 16)
            return (p.0 + (to.0 - p.0) * k, p.1 + (to.1 - p.1) * k)
        }
        let shake = g.state.hurt ? (sin(t * 31) * 5 + sin(t * 47) * 3, cos(t * 37) * 4) : (0, 0)
        for red in [true, false] {
            let ax = Double(h.0 + (red ? -14 : 14))
            var tgt = (ax, 252.0)
            if let j = red ? pairs[i].redAt : pairs[i].creamAt {
                let p = Shift.jack(j)
                tgt = (Double(p.0), Double(p.1))
            }
            if let d = drag, d.pair == i, d.red == red {
                let p = (Double(g.mx) + shake.0, Double(g.my) + shake.1)
                if red { pairs[i].red = p } else { pairs[i].cream = p }
            } else if red {
                pairs[i].red = ease(pairs[i].red, tgt)
            } else {
                pairs[i].cream = ease(pairs[i].cream, tgt)
            }
            let p = red ? pairs[i].red : pairs[i].cream
            for _ in 0..<2 {
                if red {
                    pairs[i].ropeR.step(ax, 270, p.0, p.1 + 8)
                } else {
                    pairs[i].ropeC.step(ax, 270, p.0, p.1 + 8)
                }
            }
        }
        guard let a = pairs[i].call else {
            pairs[i].needle += (0.06 - pairs[i].needle) * 0.2
            return
        }
        a.timer += dt
        let hearing = listening == i
        let talking = a.phase == .talking || a.phase == .asking
        var n = talking ? 0.3 + 0.25 * abs(sin(t * 9)) * abs(sin(t * 3.7)) : 0.12
        if a.def.tap && night >= 4 && a.phase == .talking { n = 0.72 + 0.16 * sin(t * 41) }
        pairs[i].needle += (n - pairs[i].needle) * min(1, dt0 * 14)
        if hearing, a.page.lines.count > 0 {
            let k = a.page.lines.count - 1
            let was = Int(a.page.lines[k].shown)
            let len = a.page.lines[k].text.count
            if was < len {
                a.page.lines[k].shown += dt * 25
                let who = a.page.lines[k].who
                if who == "-" {
                    a.page.lines[k].shown = 999
                } else {
                    speech.say(
                        g, a.page.lines[k].text, was, Int(a.page.lines[k].shown),
                        Cast.voice(a.def, who), dt0, 0.9)
                }
            }
        }
        switch a.phase {
        case .ringing:
            if a.timer > 1.5 {
                a.connected = true
                a.idx = -1
                a.phase = .talking
                a.timer = 99
            }
        case .wrong:
            if a.timer > 2.2 {
                pairs[i].creamAt = nil
                a.phase = .asking
                a.timer = 0
                g.sfx(.unplug)
            }
        case .talking:
            let dur = a.idx < 0 ? 0 : 1.3 + Double(a.def.lines[a.idx].text.count) * 0.052
            if a.timer >= dur {
                a.timer = 0
                advance(a, i)
            }
        default: break
        }
    }
    func advance(_ a: ActiveCall, _ i: Int) {
        a.idx += 1
        if a.warned || a.idx >= a.def.lines.count {
            finish(a, i)
            return
        }
        let l = a.def.lines[a.idx]
        if active(l.offence) { a.spokenOffence = l.offence }
        if listening == i {
            a.page.lines.append(Page.L(who: l.who, text: garble(l.text, a.idx), offence: l.offence))
        } else if a.page.lines.last?.who != "-" {
            a.page.lines.append(
                Page.L(who: "-", text: L("(you weren't listening)"), offence: nil, shown: 99))
        }
        if t < crossedUntil, let j = listening, j != i, let b = pairs[j].call, b.phase == .talking {
            // the other conversation leaks into this one
            for k in b.page.lines.indices { b.page.lines[k].shown = 999 }
            b.page.lines.append(Page.L(who: "-", text: "~ " + l.text, offence: nil, shown: 999))
            g.sfx(.relay, 0.5)
        }
    }
    func garble(_ s: String, _ k: Int) -> String {
        guard night == 10 else { return s }
        return s.split(separator: " ").enumerated().map { (j, w) in
            Art.hash(s.count + j, k + 3) % 7 == 0 && w.count > 2 ? "~~~" : String(w)
        }.joined(separator: " ")
    }
    func finish(_ a: ActiveCall, _ i: Int) {
        a.phase = .done
        a.resolved = true
        g.sfx(.relay)
        if a.def.to != 0 {
            g.state.calls += 1
            g.state.known.formUnion([a.def.from, a.def.to])
            if a.illegal == nil { legit += 1 }
        }
        fire(a, a.warned ? "warn" : "connect")
        fire(a, "done")
        if a.def.to == 0 { release(i) }
    }
    func fire(_ a: ActiveCall, _ trig: String) {
        for (k, tok) in a.def.effects where k == trig { g.state.apply(tok) }
        for (i, n) in a.def.news.enumerated() where n.0 == trig {
            g.state.news.append("@\(a.def.id)/\(i)")
        }
    }
    func fail(_ a: ActiveCall, _ msg: String) {
        dropped += 1
        g.sfx(.error)
        note(msg + lose(a.def.from), P.redHi)
        fire(a, "refuse")
        fire(a, "done")
    }

    // MARK: player actions
    func answer(_ i: Int, _ n: Int) {
        guard let a = calls.first(where: { $0.phase == .waiting && $0.def.from == n }) else {
            return
        }
        pairs[i].redAt = n
        pairs[i].call = a
        a.phase = .asking
        a.timer = 0
        a.page.lines.append(Page.L(who: "A", text: a.ask, offence: nil))
        listen(i)
        pages.append(a.page)
        pageIdx = pages.count - 1
        g.sfx(.plug)
        if a.def.to == 0 {
            a.phase = .talking
            a.timer = -(1.2 + Double(a.ask.count) * 0.047)
            a.idx = -1
            a.connected = true
        }
    }
    func connect(_ i: Int, _ n: Int) {
        guard let a = pairs[i].call, a.phase == .asking else { return }
        pairs[i].creamAt = n
        a.timer = 0
        g.sfx(.plug)
        if n == a.def.to
            && !calls.contains(where: {
                $0 !== a && !$0.resolved && $0.phase != .waiting
                    && ($0.def.to == n || $0.def.from == n)
            })
        {
            a.phase = .ringing
            g.sfx(.ring)
            if let w = forbidden(a) {
                a.illegal = w
                violations.append(
                    L("Connected against orders. Line %@ to %@: %@", a.def.from, n, w))
            }
        } else {
            a.phase = .wrong
            wrongs += 1
            g.sfx(.error)
            a.page.lines.append(
                Page.L(
                    who: "-", text: L("%@, %@: \"Wrong number, colleague.\"", n, Directory.name(n)),
                    offence: nil, shown: 0))
            note(L("Wrong line: %@.", n) + lose(n), P.redHi)
        }
    }
    /// Pulling the plugs: refuses, cuts or clears, depending on how far the call has got.
    func pull(_ i: Int) {
        guard let a = pairs[i].call else { return }
        g.sfx(.unplug)
        switch a.phase {
        case .asking, .wrong:
            a.resolved = true
            a.phase = .gone
            if forbidden(a) != nil {
                properRefusals += 1
                note(L("Refused: %@.", forbidden(a)!), P.green)
                fire(a, "refuse")
                fire(a, "done")
            } else {
                fail(a, L("You refused line %@.", a.def.from))
            }
            a.page.lines.append(Page.L(who: "-", text: L("(refused)"), offence: nil, shown: 99))
        case .ringing, .talking:
            a.resolved = true
            a.phase = .gone
            a.page.lines.append(
                Page.L(who: "-", text: L("(the line goes dead)"), offence: nil, shown: 99))
            if a.def.to == 0 {
                fire(a, "done")
            } else {
                fail(a, L("You cut line %@ off.", a.def.from))
            }
            if a.def.tap && night >= 4 { g.state.apply(["sus:3"]) }
        default: break
        }
        release(i)
    }
    func release(_ i: Int) {
        pairs[i].call?.cleared = true
        pairs[i].call = nil
        pairs[i].redAt = nil
        pairs[i].creamAt = nil
        if listening == i { listening = nil }
    }
    func listen(_ i: Int) {
        guard let a = pairs[i].call else { return }
        if let o = listening, o != i, let q = pairs[o].call {
            for k in q.page.lines.indices { q.page.lines[k].shown = 999 }
        }
        listening = i
        if let k = pages.firstIndex(where: { $0 === a.page }) { pageIdx = k }
        g.sfx(.click)
    }
    var page: Page? { pageIdx >= 0 && pageIdx < pages.count ? pages[pageIdx] : nil }
    var canReport: Bool {
        night >= 2 && night < 14 && page?.marked != nil && page?.reported == false
    }
    var canCough: Bool {
        night != 12
            && listening.map {
                pairs[$0].call?.phase == .talking && pairs[$0].call!.def.to != 0
                    && !pairs[$0].call!.warned
            } ?? false
    }
    func report() {
        guard canReport, let p = page else { return }
        let a = calls[p.id]
        let l = p.lines[p.marked!]
        p.reported = true
        slips += 1
        slipT = 0
        g.sfx(.stamp)
        g.sfx(.tube, 0.8)
        g.state.reported += 1
        if active(l.offence) {
            goodSlips += 1
            g.state.apply(["fav:1"])
            fire(a, "report")
            note(L("Slip sent: %@.", L(categoryName[l.offence!]!)))
            if a.def.news.first(where: { $0.0 == "report" }) == nil
                && a.def.effects.first(where: { $0.0 == "report" }) == nil
            {
                g.state.apply(["trust:-1"])
                if g.state.rng.int(2) == 0 {
                    g.state.news.append("!0/\(l.who == "A" ? a.def.from : a.def.to)")
                }
            }
        } else {
            badSlips += 1
            g.state.falseReports += 1
            note(L("Slip sent. You hope it was the right line."))
            g.state.news.append("!1/\(l.who == "B" ? a.def.to : a.def.from)")
            g.state.apply(["trust:-1"])
        }
    }
    func cough() {
        guard canCough, let i = listening, let a = pairs[i].call else { return }
        a.warned = true
        g.state.coughs += 1
        g.sfx(.cough)
        a.page.lines.append(Page.L(who: "-", text: L("(You cough.)"), offence: nil, shown: 99))
        a.page.lines.append(
            Page.L(
                who: a.idx >= 0 && a.def.lines[a.idx].who == "A" ? "B" : "A",
                text: [
                    L("...Well. It's late. Good night."),
                    L("...As I was saying, a lovely winter. Good night."),
                    L("...The soup's boiling over. Good night."),
                ][Art.hash(a.page.id, night) % 3], offence: nil))
        a.timer = -2.4
        if a.def.tap && night >= 4 {
            g.state.apply(["sus:\(a.def.lines.contains { active($0.offence) } ? 6 : 3)"])
        }
    }

    // MARK: settling the night
    func settle() -> [(String, String, Px)] {
        var r: [(String, String, Px)] = []
        var s = 0
        func add(_ a: String, _ lei: Int, _ c: Px = P.ink) {
            r.append((a, lei == 0 ? "" : (lei > 0 ? "+\(lei)" : "\(lei)"), c))
            s += lei
        }
        add(L("Night rate"), 30)
        if legit > 0 { add(L("Calls connected: %@", legit), legit * 4) }
        if properRefusals > 0 {
            add(L("Refused by the rules: %@", properRefusals), properRefusals * 3, P.green)
        }
        if wrongs > 0 { add(L("Wrong numbers: %@", "\(wrongs) x 5 \(coin)"), -wrongs * 5, P.red) }
        if dropped > 0 && night < 14 {
            add(L("Lost, cut or refused: %@", "\(dropped) x 5 \(coin)"), -dropped * 5, P.red)
        }
        if goodSlips > 0 {
            add(
                L("Reports accepted: %@. The county thanks you", goodSlips), goodSlips * 25, P.green
            )
            g.state.apply(["sus:-\(goodSlips * 5)"])
        }
        if badSlips > 0 {
            add(L("Reports with no offence in them: %@", badSlips), -badSlips * 10, P.red)
            g.state.apply(["sus:\(badSlips * 8)"])
        }
        if night < 14 {
            for v in violations {
                add(v, -10, P.red)
                g.state.apply(["sus:9"])
            }
        }
        for a in calls {
            let rep =
                a.page.reported && a.page.marked.map { active(a.page.lines[$0].offence) } ?? false
            if a.connected && !rep && !a.warned && a.phase != .gone { fire(a, "pass") }
            if night < 14, let o = a.spokenOffence, !rep {
                if a.def.tap {
                    add(
                        L(
                            "Line %@: %@. We heard it. Your slip never came", a.def.from,
                            L(categoryName[o]!)), 0, P.red)
                    g.state.apply(["sus:13"])
                }
            }
        }
        if night == 7 && slips == 0 {
            add(L("Quota: 1. Delivered: %@", 0), -15, P.red)
            g.state.apply(["sus:20"])
        }
        if night == 7 && slips > 0 { add(L("Quota: 1. Delivered: %@", slips), 0, P.green) }
        if night == 12 { g.state.apply(["sus:-2"]) }
        if night == 14 {
            r = [
                (L("Night rate. Nobody signed for it"), "+30", P.ink),
                (L("Calls connected: %@", legit), "", P.ink),
                (L("Slips sent: 0. There's nobody to send them to"), "", P.green),
            ]
            s = 30
        }
        g.state.apply(["lei:\(s)", "sus:-3"])
        r.append((L("Paid out"), "\(max(0, s)) \(coin)", P.ink))
        return r
    }

    // MARK: input
    func jackAt(_ x: Int, _ y: Int) -> Int? {
        var best: (Int, Int)?
        for l in Directory.lines {
            let p = Shift.jack(l.n)
            let d = (p.0 - x) * (p.0 - x) + (p.1 - y) * (p.1 - y)
            if d < 210 && d < (best?.1 ?? 9999) { best = (l.n, d) }
        }
        return best?.0
    }
    var reportB: Button {
        Button(x: 428, y: 180, w: 100, h: 16, label: L("Send slip (R)"), on: canReport)
    }
    var coughB: Button {
        Button(x: 532, y: 180, w: 100, h: 16, label: L("Cough (C)"), on: canCough)
    }
    override func down(_ x: Int, _ y: Int) {
        if ended && Button(x: 130, y: 120, w: 160, h: 24, label: "").hit(x, y) {
            g.sfx(.click)
            g.afterShift(self)
            return
        }
        if reportB.hit(x, y) {
            report()
            return
        }
        if coughB.hit(x, y) {
            cough()
            return
        }
        if x >= 424 {
            if y >= 14 && y < 28 {
                if x < 446 && pageIdx > 0 {
                    pageIdx -= 1
                    g.sfx(.paper, 0.6)
                } else if x > 612 && pageIdx < pages.count - 1 {
                    pageIdx += 1
                    g.sfx(.paper, 0.6)
                }
                return
            }
            if y >= 199 && y < 213 {
                tab = x < 528 ? 0 : 1
                g.sfx(.paper, 0.6)
                return
            }
            if let p = page, !p.reported {
                for (k, r) in lineRects(p) where y >= r.0 && y < r.1 && p.lines[k].who != "-" {
                    p.marked = p.marked == k ? nil : k
                    g.sfx(.tick)
                    return
                }
            }
            return
        }
        // plugs, front-most first
        for i in pairs.indices where !pairs[i].broken {
            for red in [true, false] {
                let p = red ? pairs[i].red : pairs[i].cream
                let at = red ? pairs[i].redAt : pairs[i].creamAt
                let hit =
                    at != nil
                    ? abs(Int(p.0) - x) < 10 && abs(Int(p.1) - y) < 10
                    : abs(Int(p.0) - x) < 12 && y > Int(p.1) - 18 && y < Int(p.1) + 20
                if hit {
                    if at != nil { light(i) }
                    drag = (i, red, at, x, y)
                    g.sfx(.click, 0.6)
                    return
                }
            }
        }
        for i in pairs.indices {
            let h = Shift.hole(i)
            if abs(x - h.0) < 32 && y > 284 && y < 356 {
                light(i)
                listen(i)
                return
            }
        }
        if let i = cable(x, y) { light(i) }
    }
    override func up(_ x: Int, _ y: Int) {
        pressed = false
        guard let d = drag else { return }
        drag = nil
        let i = d.pair
        let j = jackAt(
            Int(d.red ? pairs[i].red.0 : pairs[i].cream.0),
            Int(d.red ? pairs[i].red.1 : pairs[i].cream.1))
        if let from = d.from {
            let moved = abs(x - d.sx) + abs(y - d.sy) > 6
            if pairs[i].call?.phase == .done || (moved && j != from) { pull(i) }  // a click is enough once the green lamp is on
            return
        }
        guard let n = j else { return }
        if d.red {
            if pairs[i].redAt == nil {
                if calls.contains(where: { $0.phase == .waiting && $0.def.from == n }) {
                    answer(i, n)
                } else {
                    note(L("Nobody's calling on line %@.", n))
                    g.sfx(.click)
                }
            }
        } else if pairs[i].call != nil {
            if n != pairs[i].redAt { connect(i, n) }
        } else {
            note(L("The red plug first. It answers the call."))
            g.sfx(.click)
        }
    }
    override func key(_ k: String) {
        switch k {
        case "1", "2", "3", "4":
            let i = Int(k)! - 1
            if i < pairs.count {
                if pairs[i].call?.phase == .done {
                    pull(i)
                } else {
                    light(i)
                    pressed = false
                    listen(i)
                }
            }
        case "r": report()
        case "c": cough()
        case "tab":
            tab = 1 - tab
            g.sfx(.paper, 0.6)
        case "left": if pageIdx > 0 { pageIdx -= 1 }
        case "right": if pageIdx < pages.count - 1 { pageIdx += 1 }
        case "enter": if ended { g.afterShift(self) }
        default: break
        }
    }

    // MARK: drawing
    static var backing: Canvas?
    static func board() -> Canvas {
        if let b = backing { return b }
        let c = Canvas(640, 360)
        c.rect(0, 0, 640, 360, P.wood3)
        // window band
        c.rect(0, 12, 422, 46, P.wall3)
        c.dither(0, 12, 422, 46, P.wall2, 8)
        c.bevel(8, 14, 300, 42, P.woodHi, P.brass, P.wood3)
        c.gradV(11, 17, 294, 36, [P.night, P.night2, P.night3])
        c.clip(11, 17, 294, 36)
        Art.blocks(c, 8, 53, 300, 33, 12, 30, lit: 14)
        c.unclip()
        for q in 1..<4 { c.rect(8 + q * 75, 17, 3, 36, P.woodHi) }
        Art.portrait(c, 318, 18)
        c.disc(380, 35, 19, P.brassLo)
        c.disc(380, 35, 17, P.cream)
        for q in 0..<12 {
            let a = Double(q) * .pi / 6
            c.rect(
                380 + Int((sin(a) * 14).rounded()), 35 - Int((cos(a) * 14).rounded()), 1, 1, P.ink)
        }
        // jack field
        c.bevel(0, 58, 422, 162, P.wood, P.woodHi, P.black)
        c.rect(4, 60, 414, 157, P.panel)
        c.dither(4, 60, 414, 157, P.panel2, 5)
        for r in 0..<5 {
            let y = boardTop + r * cellH
            c.rect(4, y - 2, 414, 1, P.panel2)
            c.rect(4, y - 1, 414, 1, P.panelHi)
            c.rect(6, y + 4, 42, 15, P.brassLo)
            c.rect(6, y + 4, 42, 14, P.brass)
            c.textC(L(Directory.rows[r]), 27, y + 8, .tiny, P.ink)
            for q in 0..<8 {
                let x = gridX + q * cellW
                let n = (r + 1) * 10 + q + 1
                let j = jack(n)
                c.rect(x, y, 1, cellH - 3, P.panel2)
                c.disc(j.0, j.1, 8, P.brassLo)
                c.disc(j.0, j.1, 7, P.brass)
                c.disc(j.0 - 1, j.1 - 1, 6, P.brassHi)
                c.disc(j.0, j.1, 5, P.brass)
                c.disc(j.0, j.1, 3, P.black)
                c.disc(x + 9, y + 5, 4, P.black)
                c.disc(x + 9, y + 5, 3, P.lampLo)
                c.set(x + 8, y + 4, P.brass)
                c.rect(x + 4, y + 11, 11, 8, P.cream)
                c.textC("\(n)", x + 10, y + 13, .tiny, P.ink)
            }
        }
        for (x, y) in [(6, 60), (414, 60), (6, 214), (414, 214)] {
            c.rect(x, y, 3, 3, P.brassLo)
            c.set(x, y, P.brassHi)
        }
        // desk
        c.rect(0, 220, 422, 140, P.wood)
        c.rect(0, 220, 422, 2, P.woodHi)
        for y in stride(from: 226, to: 360, by: 9) {
            c.dither(0, y, 422, 2, P.wood2, 6 + Art.hash(y, 1) % 6)
            c.rect(Art.hash(y, 2) % 380, y + 3, 30 + Art.hash(y, 3) % 60, 1, P.wood2)
        }
        c.bevel(6, 262, 340, 94, P.panel, P.panelHi, P.black)
        c.dither(7, 263, 338, 92, P.panel2, 5)
        // right side
        c.rect(422, 0, 218, 360, P.wood2)
        c.rect(422, 0, 2, 360, P.black)
        for y in stride(from: 4, to: 360, by: 11) { c.dither(424, y, 216, 3, P.wood3, 6) }
        c.rect(429, 17, 206, 162, P.wood3)
        c.rect(426, 14, 208, 162, P.paper)
        c.rect(426, 14, 208, 14, P.paper2)
        c.rect(426, 27, 208, 1, P.paper3)
        c.rect(438, 28, 1, 148, rgb(0xd8b0a0))
        c.rect(429, 215, 206, 143, P.wood3)
        c.rect(426, 212, 208, 145, P.paper)
        c.rect(0, 0, 640, 12, P.black)
        backing = c
        return c
    }
    func lineRects(_ p: Page) -> [(Int, (Int, Int))] {  // line index -> y range, bottom-aligned if long
        var hs: [Int] = p.lines.map { Font.body.wrap($0.text, 186).count * 9 + 3 }
        var sum = hs.reduce(0, +)
        var first = 0
        while sum > 145 && first < hs.count - 1 {
            sum -= hs[first]
            first += 1
        }
        var y = 32
        var out: [(Int, (Int, Int))] = []
        for k in first..<max(first, hs.count) {
            out.append((k, (y, y + hs[k])))
            y += hs[k]
        }
        hs = []
        return out
    }
    func plug(_ c: Canvas, _ x: Int, _ y: Int, _ red: Bool, seated: Bool) {
        let m = red ? P.red : P.cream
        let h = red ? P.redHi : P.creamHi
        let l = red ? P.redLo : P.creamLo
        if seated {
            c.disc(x + 1, y + 2, 7, P.black)
            c.disc(x, y, 7, l)
            c.disc(x, y, 6, m)
            c.disc(x - 2, y - 2, 2, h)
            c.rect(x - 3, y + 6, 7, 5, l)
            c.rect(x - 2, y + 6, 4, 5, m)
        } else {
            c.rect(x - 1, y - 16, 3, 9, P.brassHi)
            c.rect(x + 1, y - 16, 1, 9, P.brassLo)
            c.rect(x - 1, y - 12, 3, 1, P.ink)
            c.rect(x - 2, y - 8, 5, 2, P.brass)
            c.rect(x - 4, y - 6, 9, 15, l)
            c.rect(x - 4, y - 6, 7, 15, m)
            c.rect(x - 3, y - 5, 2, 12, h)
            for q in 0..<3 { c.rect(x - 4, y + 2 + q * 2, 9, 1, l) }
            c.rect(x - 2, y + 9, 4, 3, l)
        }
    }
    override func draw(_ c: Canvas) {
        c.copy(Shift.board())
        Art.snow(c, 11, 17, 72, 36, t, 16)
        Art.snow(c, 86, 17, 72, 36, t + 5, 16)
        Art.snow(c, 161, 17, 72, 36, t + 11, 16)
        Art.snow(c, 236, 17, 69, 36, t + 17, 16)
        // status strip
        c.text(info.date, 6, 4, .tiny, P.creamLo)
        c.textC(clockText, 212, 4, .tiny, P.lamp)
        c.text("\(g.state.lei) \(coin)", 262, 4, .tiny, P.brassHi)
        if lost > 0 {
            c.text(
                "-\(lost)", 268 + Font.tiny.width("\(g.state.lei) \(coin)"), 4, .tiny, P.redHi)
        }
        c.text(
            L("File: %@", susWord(g.state.sus)), 318, 4, .tiny,
            g.state.sus >= 50 ? P.redHi : P.creamLo)
        c.textR(
            g.fast ? L("FAST >>") : L("Space: faster    Esc: hold"), 634, 4, .tiny,
            g.fast ? P.lamp : P.greyLo)
        let ang = Double(minutes) / 720 * 2 * .pi
        let am = Double(minutes % 60) / 60 * 2 * .pi
        c.line(380, 35, 380 + Int(sin(ang) * 8), 35 - Int(cos(ang) * 8), P.ink, 2)
        c.line(380, 35, 380 + Int(sin(am) * 13), 35 - Int(cos(am) * 13), P.ink)
        c.disc(380, 35, 1, P.red)
        for n in g.state.known {
            let j = Shift.jack(n)
            c.textC(Directory.byN[n]?.tag ?? "", j.0 - 5, j.1 + 11, .tiny, P.snow2)
        }
        drawFrost(c)
        drawDesk(c)
        drawPanel(c)
        if dark > 0.03 {  // lights out, except round the pocket torch in your hand
            let f = UInt32(256 - Int(dark * 200))
            let R = 1500
            for y in 12..<360 {
                for x in 0..<640 {
                    let dx = x - g.mx
                    let dy = y - g.my
                    let r = dx * dx + dy * dy
                    if r < R || (r < 2400 && Canvas.bayer[(y & 3) * 4 + (x & 3)] * 60 > r - R) {
                        continue
                    }
                    let p = c.px[y * 640 + x]
                    c.px[y * 640 + x] =
                        0xFF00_0000 | ((((p & 0xFF00FF) &* f) >> 8) & 0xFF00FF)
                        | ((((p & 0xFF00) &* f) >> 8) & 0xFF00)
                }
            }
        }
        for a in calls where a.phase == .waiting {
            let j = Shift.jack(a.def.from)
            let x = j.0 - 19
            let y = j.1 - 6
            let late = a.timer > a.patience * 0.65
            if deadRow == a.def.from / 10 {  // no lamp: the number plate rattles
                let dx = Int((sin(t * 44) * 1.6).rounded())
                let dy = Int((cos(t * 37) * 1.3).rounded())
                c.rect(j.0 - 25, j.1 - 1, 13, 10, P.black)
                c.rect(j.0 - 24 + dx, j.1 + dy, 11, 8, late ? P.redHi : P.white)
                c.textC("\(a.def.from)", j.0 - 18 + dx, j.1 + 2 + dy, .tiny, P.ink)
                continue
            }
            if Int(a.timer * (late ? 7 : 3)) % 2 == 0 {
                c.ditherEllipse(x, y, 11, 10, P.lamp, 6)
                c.disc(x, y, 4, late ? P.redHi : P.lamp)
                c.disc(x - 1, y - 1, 1, P.white)
            }
        }
        let lit = litPair
        for i in pairs.indices where i != lit {
            for red in [true, false] {
                let at = red ? pairs[i].redAt : pairs[i].creamAt
                let dr = drag.map { $0.pair == i && $0.red == red } ?? false
                if at != nil || dr || moving(i, red) {
                    let rope = red ? pairs[i].ropeR : pairs[i].ropeC
                    if lit != nil && !dr {  // step back, so that the lit pair stands out
                        let (m, l) = red ? (P.redLo, rgb(0x3a1012)) : (P.greyLo, P.ink)
                        rope.draw(c, m, m, l)
                    } else {
                        rope.draw(
                            c, red ? P.red : P.cream, red ? P.redHi : P.creamHi,
                            red ? P.redLo : P.creamLo)
                    }
                }
            }
        }
        if let i = lit { drawLit(c, i) }
        for i in pairs.indices {
            for red in [true, false] {
                let p = red ? pairs[i].red : pairs[i].cream
                let at = red ? pairs[i].redAt : pairs[i].creamAt
                let dr = drag.map { $0.pair == i && $0.red == red } ?? false
                if pairs[i].broken { continue }
                plug(c, Int(p.0), Int(p.1), red, seated: at != nil && !dr)
            }
        }
        if let d = drag,
            let j = jackAt(
                Int(d.red ? pairs[d.pair].red.0 : pairs[d.pair].cream.0),
                Int(d.red ? pairs[d.pair].red.1 : pairs[d.pair].cream.1))
        {
            let p = Shift.jack(j)
            c.frame(p.0 - 10, p.1 - 10, 21, 21, P.white)
            c.rect(p.0 - 8, p.1 - 20, 17, 9, P.black)
            c.textC("\(j)", p.0, p.1 - 18, .tiny, P.white)
        }
        if let i = lit { labelLit(c, i) }
        for l in losses where t - l.at < 2.2 {
            let y = max(16, l.y - 16 - Int((t - l.at) * 14))
            let s = "-5 \(coin)"
            let w = Font.head.width(s) + 8
            c.rect(l.x - w / 2, y - 2, w, 16, P.black)
            c.textC(s, l.x, y, .head, P.redHi)
        }
        if slipT >= 0 {
            let y = 186 - Int(slipT * slipT * 230)
            c.bevel(470, y, 26, 34, P.white, P.creamHi, P.paper3)
            for q in 0..<4 { c.rect(474, y + 6 + q * 6, 18, 1, q == 2 ? P.red : P.paper3) }
        }
        // messages
        for (k, n) in notes.enumerated() where t - n.1 < 4.5 {
            let w = Font.body.width(n.0) + 12
            let y = 224 + k * 12
            c.rect(211 - w / 2, y, w, 11, P.black)
            c.textC(n.0, 211, y + 2, .body, n.2)
        }
        if g.state.hurt {
            for q in 0..<9 { c.dither(0, 12, 60 - q * 6, 348, P.black, 3 + q) }
            c.dither(0, 12, 22, 348, P.black, 14)
        }
        if let h = hint {
            let ls = Font.body.wrap(h, 196)
            let hh = ls.count * 10 + 10
            c.rect(107, 18, 208, hh, P.black)
            c.rect(104, 15, 208, hh, P.lamp)
            c.rect(104, 15, 208, 3, P.brassHi)
            _ = c.para(h, 110, 22, 196, .body, P.ink)
        }
        if ended {
            c.rect(124, 96, 178, 56, P.black)
            c.bevel(121, 93, 178, 56, P.paper, P.creamHi, P.paper3)
            c.textC(L("06:00. The shift is over."), 210, 102, .body, P.ink)
            Button(x: 130, y: 120, w: 160, h: 24, label: L("Sign the report")).draw(c, g)
        }
    }
    func moving(_ i: Int, _ red: Bool) -> Bool {
        let h = Shift.hole(i)
        let p = red ? pairs[i].red : pairs[i].cream
        return abs(p.0 - Double(h.0 + (red ? -14 : 14))) + abs(p.1 - 252) > 8
    }
    func drawDesk(_ c: Canvas) {
        for i in pairs.indices {
            let h = Shift.hole(i)
            let a = pairs[i].call
            let on = listening == i
            c.bevel(
                h.0 - 33, 280, 66, 74, on ? P.panelHi : P.panel2, on ? P.lamp : P.panelHi, P.black)
            for s in [-14, 14] {
                c.disc(h.0 + s, h.1, 6, P.brassLo)
                c.disc(h.0 + s, h.1, 4, P.black)
            }
            let st: (String, Px) =
                pairs[i].broken
                ? (L("BROKEN"), P.redHi)
                : a.map { x in
                    switch x.phase {
                    case .asking: return (L("WHO TO?"), P.lamp)
                    case .ringing: return (L("RINGING"), P.brassHi)
                    case .wrong: return (L("WRONG"), P.redHi)
                    case .talking: return (L("TALKING"), P.cream)
                    case .done: return (L("FINISHED"), P.green)
                    default: return ("", P.grey)
                    }
                } ?? (L("FREE"), P.grey)
            let done = a?.phase == .done
            c.disc(h.0 - 25, 288, 3, done && Int(t * 3) % 2 == 0 ? P.green : P.greenLo)
            c.text(st.0, h.0 - 18, 286, .tiny, st.1)
            // needle
            c.bevel(h.0 - 28, 295, 56, 26, P.black, P.black, P.panelHi)
            c.rect(h.0 - 26, 297, 52, 22, P.cream)
            c.rect(h.0 + 10, 297, 16, 22, rgb(0xd8a080))
            for q in 0..<9 { c.rect(h.0 - 22 + q * 5, 299, 1, q % 4 == 0 ? 4 : 2, P.ink) }
            let an = (pairs[i].needle - 0.5) * 1.9
            c.line(h.0, 319, h.0 + Int(sin(an) * 22), 320 - Int(cos(an) * 17), P.red)
            c.rect(h.0 - 2, 317, 5, 2, P.ink)
            c.bevel(h.0 - 28, 325, 14, 25, P.black, P.black, P.panelHi)
            c.bevel(h.0 - 26, on ? 327 : 338, 10, 10, P.brass, P.brassHi, P.brassLo)
            c.text(L("LISTEN"), h.0 - 9, 330, .tiny, on ? P.lamp : P.grey)
            c.text(L("key %@", i + 1), h.0 - 9, 339, .tiny, P.greyLo)
        }
        let x = 384
        if night == 12 {  // the inspector
            let b = Int(sin(t * 1.1) * 1.2)
            c.poly(
                [
                    (346, 360), (352, 312 + b), (370, 300 + b), (400, 300 + b), (418, 312 + b),
                    (422, 360),
                ], P.ink)
            c.ellipse(386, 284 + b, 12, 15, P.skin2)
            c.rect(362, 268 + b, 48, 4, P.black)
            c.poly([(370, 268 + b), (374, 254 + b), (398, 254 + b), (402, 268 + b)], P.ink)
            c.rect(371, 264 + b, 31, 3, P.redLo)
            c.rect(377, 281 + b, 5, 2, P.black)
            c.rect(389, 281 + b, 5, 2, P.black)
            c.rect(381, 291 + b, 9, 1, P.black)
            c.poly([(380, 299 + b), (386, 312 + b), (392, 299 + b)], P.cream)
        } else {  // coffee, ashtray and the black telephone
            c.poly([(x - 26, 346), (x - 18, 316), (x + 18, 316), (x + 26, 346)], P.black)
            c.rect(x - 30, 344, 60, 8, P.black)
            c.disc(x, 332, 9, P.greyLo)
            c.disc(x, 332, 8, P.ink)
            c.disc(x, 332, 3, P.redLo)
            c.rect(x - 24, 306, 48, 7, P.ink)
            c.ellipse(x - 23, 311, 8, 6, P.ink)
            c.ellipse(x + 23, 311, 8, 6, P.ink)
            c.rect(x - 20, 307, 40, 1, P.greyLo)
            c.rect(366, 272, 15, 14, P.snow)
            c.rect(381, 275, 4, 7, P.snow2)
            c.rect(367, 273, 13, 2, P.wood3)
            c.rect(366, 280, 15, 2, P.blue)
            for q in 0..<3 {
                let k = Int(t * 6 + Double(q * 7)) % 20
                c.set(372 + q * 2 + Int(sin(Double(k) * 0.5) * 2), 270 - k, P.grey)
            }
        }
    }
    func drawPanel(_ c: Canvas) {
        // transcript
        if let p = page {
            let a = calls[p.id]
            let to =
                a.connected && a.def.to != 0
                ? "\(a.def.to) \(Directory.name(a.def.to))"
                : a.def.to == 0 ? L("the Exchange") : "..."
            c.textC("\(a.def.from) \(Directory.name(a.def.from)) > \(to)", 530, 19, .tiny, P.ink)
            if pageIdx > 0 { c.text("<", 432, 18, .body, P.red) }
            if pageIdx < pages.count - 1 { c.text(">", 622, 18, .body, P.red) }
            c.clip(426, 28, 208, 148)
            for (k, r) in lineRects(p) {
                let l = p.lines[k]
                let hov =
                    g.mx > 426 && g.my >= r.0 && g.my < r.1 && l.who != "-" && !p.reported
                    && night > 1 && night < 14
                if p.marked == k {
                    c.rect(440, r.0 - 1, 192, r.1 - r.0 - 1, rgb(0xe3a58c))
                } else if hov {
                    c.rect(440, r.0 - 1, 192, r.1 - r.0 - 1, P.paper2)
                }
                let col = l.who == "-" ? P.paper3 : l.who == "A" ? P.redLo : rgb(0x26405c)
                if l.who != "-" {
                    c.text(
                        l.who == "A" ? "\(a.def.from)" : a.def.to == 0 ? "" : "\(a.def.to)", 428,
                        r.0 + 1, .tiny, col)
                }
                typed(c, l.text, Int(l.shown), 442, r.0, 186, .body, col, pitch: 9)
            }
            if p.reported {
                c.frame(536, 148, 86, 22, P.red)
                c.frame(538, 150, 82, 18, P.red)
                c.textC(L("REPORTED"), 579, 156, .body, P.red)
            }
            c.unclip()
        } else {
            c.textC(L("Put on your headphones."), 530, 96, .body, P.paper3)
        }
        reportB.draw(c, g, face: P.red, hi: P.redHi, lo: P.redLo, ink: P.creamHi)
        coughB.draw(c, g)
        // book
        for k in 0..<2 {
            let on = tab == k
            c.rect(426 + k * 104, on ? 199 : 201, 103, on ? 14 : 11, on ? P.paper : P.paper3)
            c.textC([L("DIRECTORY"), L("DIRECTIVES")][k], 477 + k * 104, 204, .tiny, P.ink)
        }
        if tab == 0 {
            for (k, l) in Directory.lines.enumerated() {
                let x = 430 + (k / 20) * 102
                let y = 216 + (k % 20) * 7
                if l.n / 10 % 2 == 0 { c.rect(x - 2, y - 1, 100, 7, rgb(0xd5c79f)) }
                c.text("\(l.n)", x, y, .tiny, P.red)
                c.text(l.name, x + 12, y, .tiny, P.ink)
            }
        } else {
            var y = 218
            c.text(L("TONIGHT"), 430, y, .tiny, P.red)
            y = c.para(info.rule, 430, y + 8, 200, .tiny, P.ink) + 3
            if night >= 4 {
                c.text(
                    L("PERMITS FOR LINE 55:") + "  " + Shift.permits.joined(separator: "  "), 430,
                    y, .tiny, rgb(0x26405c))
                y += 10
            }
            if night == 6 || night > 6 {
                c.text(L("CODE WORDS:  quince jam,  ripe walnuts"), 430, y, .tiny, rgb(0x26405c))
                y += 10
            }
            if night > 2 && night < 14 {
                c.text(L("STILL IN FORCE, REPORT:"), 430, y, .tiny, P.red)
                y += 8
                for (k, d) in [
                    ("slander", L("insults to the Party or the Leader")),
                    ("market", L("selling or bartering goods")),
                    ("flee", L("plans to cross the border")), ("print", L("typewriters, leaflets")),
                    ("code", L("the code words above")), ("gather", L("strikes, gatherings")),
                    ("timis", L("naming Timișoara")),
                ] where categoryFrom[k]! < night && y < 350 {
                    c.text("- " + d, 430, y, .tiny, P.ink)
                    y += 7
                }
                if night > 11 { c.text("- " + L("line 52 is closed"), 430, y, .tiny, P.ink) }
            }
        }
    }
    var hint: String? {
        if ended || arrived == 0 { return nil }
        if let e = tip, t < e.1 { return e.0 }
        let idleRed = calls.contains { $0.phase == .waiting }
        let a = listening.flatMap { pairs[$0].call }
        if night == 1 && arrived <= 4 {
            if a?.phase == .asking, let i = listening {
                return L(
                    "They want a number. Drag the CREAM plug of pair %@ up to that jack.", i + 1)
            }
            if pairs.contains(where: { $0.call?.phase == .done }) {
                return L(
                    "Green lamp: they've hung up. Click one of the plugs on the board to clear the pair."
                )
            }
            if idleRed && a == nil {
                return L("A lamp's lit. Pick up a RED plug and drop it on that jack to answer.")
            }
            if a?.def.to == 0 { return L("This one only wants to talk to you. Let them.") }
            if a?.phase == .talking {
                return L(
                    "They're through. If another lamp lights, use another pair. Number by row and column: 25 is row 2, jack 5."
                )
            }
        }
        if night == 2 && slips == 0 && arrived >= 3 && arrived <= 6 {
            return L(
                "Heard an insult? Click the words on the transcript, then \"Send slip\". Or don't. Click LISTEN under a pair to switch between calls."
            )
        }
        if night == 4 && arrived <= 2 {
            return L(
                "To refuse a call, pull its red plug out and let go. The permit list is under DIRECTIVES."
            )
        }
        if night == 4 && g.state.flags.contains("needle_told") == false && arrived >= 6
            && a?.def.id == "n4_nelu"
        {
            return L(
                "The needles are above the LISTEN switches. In the red: somebody else is on the line."
            )
        }
        if night == 7 && slips == 0 && queue.count <= 1 {
            return L(
                "The Major wants one slip before morning. Any line will do. He won't check until tomorrow."
            )
        }
        if night == 8 && minutes >= 1430 && minutes < 1520 {
            return L(
                "Midnight. From now on, the thirties and forties reach only the teens, and 58.")
        }
        if night == 9 && arrived <= 2 {
            return L("Who's the Rooster? Listen for purple ink, bad spelling, night work.")
        }
        return nil
    }
}

// MARK: - The lit pair, money lost, and things that go wrong
enum Trouble { case crossed, lamps, frost }

extension Shift {
    /// When things go wrong, as a part of the night. Power cuts have their own marks.
    static let troubles: [Int: [(at: Double, kind: Trouble)]] = [
        3: [(0.4, .lamps)], 6: [(0.3, .crossed), (0.7, .crossed)], 8: [(0.25, .frost)],
        9: [(0.35, .lamps), (0.7, .crossed)], 10: [(0.45, .frost)], 12: [(0.35, .crossed)],
    ]
    func troubles(_ dt: Double) {
        if let e = trouble.first, clockP >= e.at {
            trouble.removeFirst()
            switch e.kind {
            case .crossed:
                crossedUntil = t + 50
                g.sfx(.relay)
                tip = (
                    L("Crossed lines. For a while you'll hear bits of the other calls too."), t + 10
                )
            case .lamps: lampsDue = true  // the next caller is the one you can't see
            case .frost:
                frostUntil = t + 70
                g.sfx(.power, 0.6)
                tip = (
                    L("The heating's gone and the board's freezing over. Wipe it with the mouse."),
                    t + 12
                )
            }
        }
        if deadRow != nil && t > deadUntil {
            note(L("Somebody's changed the lamps in row %@.", deadRow!), P.green)
            deadRow = nil
            g.sfx(.relay)
        }
        // frost creeps in, melts at the end, and a sleeve clears it for a few seconds
        let on = t < frostUntil
        guard on || frost.contains(where: { $0 > 0 }) else { return }
        for k in frost.indices {
            let top = 0.55 + Double(Art.hash(k, 5) % 45) / 100
            frost[k] = on ? min(top, frost[k] + dt * 0.09) : max(0, frost[k] - dt * 0.35)
        }
        if on, wiped != (g.mx, g.my) {
            let from = wiped.0 < 0 ? (g.mx, g.my) : wiped
            let n = max(1, (abs(g.mx - from.0) + abs(g.my - from.1)) / 8)
            for s in 0...n {
                let x = (from.0 + (g.mx - from.0) * s / n - 4) / 8
                let y = (from.1 + (g.my - from.1) * s / n - 60) / 8
                for v in (y - 2)...(y + 2) {
                    for u in (x - 2)...(x + 2)
                    where u >= 0 && v >= 0 && u < 53 && v < 20
                        && (u - x) * (u - x) + (v - y) * (v - y) < 7
                    {
                        frost[v * 53 + u] = -0.45
                    }
                }
            }
        }
        wiped = (g.mx, g.my)
    }
    func drawFrost(_ c: Canvas) {
        guard frost.contains(where: { $0 > 0.02 }) else { return }
        for y in 0..<156 {
            for x in 0..<413 {
                let u = min(51, x / 8)
                let v = min(18, y / 8)
                let fx = Double(x - u * 8) / 8
                let fy = Double(y - v * 8) / 8
                let k = v * 53 + u
                let a = max(0, frost[k]) * (1 - fx) + max(0, frost[k + 1]) * fx
                let b = max(0, frost[k + 53]) * (1 - fx) + max(0, frost[k + 54]) * fx
                let f = a * (1 - fy) + b * fy
                if f <= 0.02 { continue }
                let grain = Art.hash(x / 2 + y / 3, y / 2) % 6
                if Int(f * 17) + grain - 2 > Canvas.bayer[(y & 3) * 4 + (x & 3)] {
                    c.set(4 + x, 61 + y, grain > 3 ? P.snow : P.snow2)
                }
            }
        }
    }

    /// Takes five lei where the player can see it. Returns the words to go with the message.
    func lose(_ n: Int) -> String {
        guard night < 14 else { return "" }  // the last night isn't paid by the call
        let j = Shift.jack(n)
        losses.append((j.0, j.1, t))
        lost += 5
        return "  -5 \(coin)"
    }

    /// Lights up both cables of a pair and the two stations they lead to.
    func light(_ i: Int) {
        guard pairs[i].redAt != nil else { return }
        glow = (i, t)
        pressed = true
    }
    var litPair: Int? {
        guard let w = glow, t - w.at < 4, pairs[w.pair].redAt != nil else { return nil }
        return w.pair
    }
    /// The pair whose cable passes under this point.
    func cable(_ x: Int, _ y: Int) -> Int? {
        var best: (d: Double, i: Int)?
        for i in pairs.indices {
            for (at, r) in [(pairs[i].redAt, pairs[i].ropeR), (pairs[i].creamAt, pairs[i].ropeC)]
            where at != nil {
                let d = r.distance(Double(x), Double(y))
                if d < 7 && d < best?.d ?? 99 { best = (d, i) }
            }
        }
        return best?.i
    }
    func drawLit(_ c: Canvas, _ i: Int) {
        for (at, r) in [(pairs[i].redAt, pairs[i].ropeR), (pairs[i].creamAt, pairs[i].ropeC)]
        where at != nil { r.outline(c, P.lamp) }
        for (red, at) in [(true, pairs[i].redAt), (false, pairs[i].creamAt)] where at != nil {
            (red ? pairs[i].ropeR : pairs[i].ropeC).draw(
                c, red ? P.red : P.cream, red ? P.redHi : P.creamHi, red ? P.redLo : P.creamLo,
                shadow: false)
            let p = red ? pairs[i].red : pairs[i].cream
            c.disc(Int(p.0), Int(p.1), 9, P.lamp)
        }
        let h = Shift.hole(i)
        c.frame(h.0 - 34, 279, 68, 76, P.lamp)
        c.frame(h.0 - 35, 278, 70, 78, P.lamp)
    }
    func labelLit(_ c: Canvas, _ i: Int) {
        for at in [pairs[i].redAt, pairs[i].creamAt] {
            guard let n = at else { continue }
            let j = Shift.jack(n)
            let s = "\(n) \(Directory.name(n))"
            let w = Font.body.width(s) + 8
            let x = max(4, min(418 - w, j.0 - w / 2))
            c.rect(x - 1, j.1 + 11, w + 2, 13, P.black)
            c.rect(x, j.1 + 12, w, 11, P.lamp)
            c.text(s, x + 4, j.1 + 14, .body, P.ink)
        }
    }
}
