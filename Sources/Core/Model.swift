// Copyright (c) 2026 @drclcomputers. All rights reserved.
//
// This work is licensed under the terms of the MIT license.
// For a copy, see <https://opensource.org/licenses/MIT>.

import Foundation

/// Offence categories and the night from which each is in force.
let categoryFrom: [String: Int] = [
    "slander": 2, "market": 3, "flee": 4, "print": 5, "code": 6, "gather": 9, "timis": 11,
    "last": 14,
]
let categoryName: [String: String] = [
    "slander": "Slander", "market": "Speculation", "flee": "Flight", "print": "Printing",
    "code": "Code words", "gather": "Assembly", "timis": "Rumour", "last": "Order",
]

struct SpokenLine {
    let who: Character
    let text: String
    let offence: String?
}

struct CallDef {
    var id: String
    let from: Int
    let to: Int
    var tap = false, refuse = false
    var ifs: [String] = []
    var lo = 1, hi = 14
    var ask = ""
    var lines: [SpokenLine] = []
    var effects: [(String, [String])] = []  // trigger, tokens
    var news: [(String, String)] = []  // trigger, "HEAD | body"
}
enum Slot {
    case call(CallDef)
    case ambient
}

public struct Rng: Codable {
    var s: UInt64
    init(_ seed: UInt64) { s = seed }
    mutating func next() -> UInt64 {
        s &+= 0x9E37_79B9_7F4A_7C15
        var z = s
        z = (z ^ (z >> 30)) &* 0xBF58_476D_1CE4_E5B9
        z = (z ^ (z >> 27)) &* 0x94D0_49BB_1331_11EB
        return z ^ (z >> 31)
    }
    mutating func int(_ n: Int) -> Int { Int(next() % UInt64(max(1, n))) }
    mutating func unit() -> Double { Double(next() % 1_000_000) / 1_000_000 }
}

public struct GameState: Codable {
    public var night = 1
    public var lei = 60, kent = 2, ana = 75, sus = 8, strikes = 0, trust = 0, fav = 0
    public var flags: Set<String> = []
    public var usedAmbient: Set<String> = []
    public var news: [String] = []
    public var known: Set<Int> = []  // pencil labels on the board
    public var reported = 0, falseReports = 0, coughs = 0, calls = 0
    public var hurt = false, cold = 0, hungry = 0
    public var usedQuestions: Set<String> = []
    var rng = Rng(1989)
    func has(_ cond: [String]) -> Bool {
        cond.allSatisfy {
            $0.hasPrefix("!") ? !flags.contains(String($0.dropFirst())) : flags.contains($0)
        }
    }
    /// Effect tokens: +flag -flag key:n
    mutating func apply(_ tokens: [String]) {
        for t in tokens {
            if t.hasPrefix("+") {
                flags.insert(String(t.dropFirst()))
                continue
            }
            let p = t.split(separator: ":")
            guard p.count == 2 else { continue }
            if p[0] == "name" {
                flags.insert(p[1] + "_taken")
                continue
            }
            guard let v = Int(p[1]) else { continue }
            switch p[0] {
            case "lei": lei = max(0, lei + v)
            case "kent": kent = max(0, kent + v)
            case "kentall": kent = 0
            case "ana": ana = min(100, max(0, ana + v))
            case "sus": sus = min(100, max(0, sus + v))
            case "trust": trust += v
            case "fav": fav += v
            default: break
            }
        }
    }
}

struct Choice {
    var text: String
    let effects: [String]
    var result: String
    /// Unaffordable choices are greyed out.
    func affordable(_ s: GameState) -> Bool {
        for t in effects {
            let p = t.split(separator: ":")
            if p.count == 2, let v = Int(p[1]), v < 0 {
                if p[0] == "lei" && s.lei < -v { return false }
                if p[0] == "kent" && s.kent < -v { return false }
            }
        }
        return true
    }
}
struct EventDef {
    let id: String
    var night = 0
    var art = "home"
    var title = ""
    var ifs: [String] = []
    var text = ""
    var choices: [Choice] = []
}

enum Content {
    static func tokens(_ s: Substring) -> [String] { s.split(separator: " ").map(String.init) }
    static func parseCalls(_ text: String) -> (nights: [Int: [Slot]], loose: [CallDef]) {
        var nights: [Int: [Slot]] = [:]
        var loose: [CallDef] = []
        var night = 0
        var cur: CallDef?
        func flush() {
            if let c = cur {
                if night == 0 {
                    loose.append(c)
                } else {
                    nights[night, default: []].append(.call(c))
                }
            }
            cur = nil
        }
        for l in text.split(separator: "\n") {
            let first = l.first!
            if first == "%" {
                flush()
                night = Int(tokens(l)[1])!
                continue
            }
            if first == "&" {
                flush()
                nights[night, default: []].append(.ambient)
                continue
            }
            if first == "@" {
                flush()
                let t = tokens(l)
                let ft = t[1].split(separator: ">")
                var c = CallDef(id: String(t[0].dropFirst()), from: Int(ft[0])!, to: Int(ft[1])!)
                for x in t.dropFirst(2) {
                    if x == "tap" {
                        c.tap = true
                    } else if x == "refuse" {
                        c.refuse = true
                    } else if x.hasPrefix("if=") {
                        c.ifs = x.dropFirst(3).split(separator: ",").map(String.init)
                    } else if x.hasPrefix("n=") {
                        let r = x.dropFirst(2).split(separator: "-")
                        c.lo = Int(r[0])!
                        c.hi = Int(r[1])!
                    } else {
                        fatalError("bad flag \(x)")
                    }
                }
                cur = c
                continue
            }
            let rest = l.dropFirst()
            switch first {
            case "?": cur!.ask = rest.trimmingCharacters(in: .whitespaces)
            case "A", "B":
                if rest.first == "!" {
                    let sp = rest.firstIndex(of: " ")!
                    cur!.lines.append(
                        SpokenLine(
                            who: first, text: String(rest[rest.index(after: sp)...]),
                            offence: String(rest[rest.index(after: rest.startIndex)..<sp])))
                } else {
                    cur!.lines.append(
                        SpokenLine(who: first, text: String(rest.dropFirst()), offence: nil))
                }
            case "=":
                let t = tokens(rest)
                cur!.effects.append((t[0], Array(t.dropFirst())))
            case "~":
                let s = rest.trimmingCharacters(in: .whitespaces)
                let sp = s.firstIndex(of: " ")!
                cur!.news.append((String(s[..<sp]), String(s[s.index(after: sp)...])))
            default: fatalError("bad line \(l)")
            }
        }
        flush()
        return (nights, loose)
    }
    static func parseEvents(_ text: String) -> [EventDef] {
        var out: [EventDef] = []
        for l in text.split(separator: "\n") {
            if l.first == "#" {
                let ti = l.range(of: "title=")
                let ar = l.range(of: " art=")
                let t = tokens(l)
                var e = EventDef(id: String(t[0].dropFirst()))
                if let ti = ti, let ar = ar { e.title = String(l[ti.upperBound..<ar.lowerBound]) }
                for x in t {
                    if x.hasPrefix("night=") { e.night = Int(x.dropFirst(6))! }
                    if x.hasPrefix("art=") { e.art = String(x.dropFirst(4)) }
                    if x.hasPrefix("if=") {
                        e.ifs = x.dropFirst(3).split(separator: ",").map(String.init)
                    }
                }
                out.append(e)
            } else if l.first == "*" {
                let p = l.dropFirst().split(separator: "|", maxSplits: 2).map {
                    $0.trimmingCharacters(in: .whitespaces)
                }
                out[out.count - 1].choices.append(
                    Choice(
                        text: p[0], effects: p[1].split(separator: " ").map(String.init),
                        result: p[2]))
            } else {
                out[out.count - 1].text += (out[out.count - 1].text.isEmpty ? "" : "\n") + l
            }
        }
        return out
    }
    private(set) static var nights: [Int: [Slot]] = [:]
    private(set) static var ambient: [CallDef] = [], home: [EventDef] = [],
        questions: [EventDef] = [], special: [EventDef] = [], endings: [EventDef] = []
    private static var byId: [String: CallDef] = [:]

    /// Parses the English scripts and lays a translation over them.
    static func build(_ tr: [String: [String]], _ lang: Lang) {
        byId = [:]
        func call(_ c0: CallDef) -> CallDef {
            var c = c0
            defer { byId[c.id] = c }
            guard lang != .en else { return c }
            let t = tr["@" + c.id] ?? []
            guard t.count == 1 + c.lines.count + c.news.count else {
                Loc.problems.append(
                    "@\(c.id): \(t.count) lines, needs \(1 + c.lines.count + c.news.count)")
                return c
            }
            c.ask = t[0]
            c.lines = zip(c.lines, t[1...]).map {
                SpokenLine(who: $0.who, text: $1, offence: $0.offence)
            }
            c.news = zip(c.news, t[(1 + c.lines.count)...]).map { ($0.0, $1) }
            return c
        }
        func event(_ e0: EventDef) -> EventDef {
            var e = e0
            guard lang != .en else { return e }
            let t = tr["#" + e.id] ?? []
            let head = e.title.isEmpty ? 0 : 1
            let paras = e.text.components(separatedBy: "\n").count
            guard t.count == head + paras + e.choices.count else {
                Loc.problems.append(
                    "#\(e.id): \(t.count) lines, needs \(head + paras + e.choices.count)")
                return e
            }
            if head == 1 { e.title = t[0] }
            e.text = t[head..<(head + paras)].joined(separator: "\n")
            for i in e.choices.indices {
                let p = t[head + paras + i].components(separatedBy: " | ")
                if p.count != 2 {
                    Loc.problems.append("#\(e.id): choice \(i + 1)")
                    continue
                }
                e.choices[i].text = p[0]
                e.choices[i].result = p[1]
            }
            return e
        }
        nights = parseCalls(CallsA.text).nights.merging(parseCalls(CallsB.text).nights) { a, _ in a
        }.mapValues {
            $0.map {
                if case .call(let c) = $0 { return .call(call(c)) }
                return $0
            }
        }
        ambient = parseCalls(Ambient.text).loose.map(call)
        home = parseEvents(Events.home).map(event)
        questions = parseEvents(Events.questions).map(event)
        special = parseEvents(Events.special).map(event)
        endings = parseEvents(Events.endings).map(event)
    }
    /// News is stored as a reference, so it follows the language: "@call/index" or "!kind/line".
    static func news(_ ref: String) -> String {
        let p = ref.dropFirst().components(separatedBy: "/")
        guard p.count == 2 else { return ref }
        if ref.hasPrefix("@"), let i = Int(p[1]), let c = byId[p[0]], i < c.news.count {
            return c.news[i].1
        }
        if ref.hasPrefix("!") {
            return p[0] == "0"
                ? L(
                    "ONE FEWER | A subscriber on line %@ has been called in to discuss his way of speaking. The line is free for a new subscriber.",
                    p[1])
                : L(
                    "REGRETTABLE EFFICIENCY | A person at number %@ was questioned for two days about nothing in particular, and thanked for his patience.",
                    p[1])
        }
        return ref
    }
}
