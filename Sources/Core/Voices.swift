// Copyright (c) 2026 @drclcomputers. All rights reserved.
//
// This work is licensed under the terms of the MIT license.
// For a copy, see <https://opensource.org/licenses/MIT>.

import Foundation

/// How a speaker sounds. Every voice is a buzzing "throat" pushed through the resonances of a vowel.
public enum Voice: Int, CaseIterable, Sendable {
    case dark  // Dobre and the Securitate: very low, rough, slow
    case man, man2, woman, woman2, oldMan, oldWoman, child
    /// pitch in Hz, size of the vocal tract, tremble, roughness, syllable length
    var shape: (f0: Double, tract: Double, tremble: Double, rough: Double, len: Double) {
        switch self {
        case .dark: return (66, 0.80, 0.0, 0.75, 0.17)
        case .man: return (104, 0.94, 0.0, 0.18, 0.13)
        case .man2: return (126, 1.0, 0.0, 0.10, 0.12)
        case .woman: return (226, 1.18, 0.0, 0.03, 0.115)
        case .woman2: return (256, 1.23, 0.0, 0.03, 0.11)
        case .oldMan: return (94, 0.98, 0.09, 0.30, 0.15)
        case .oldWoman: return (196, 1.12, 0.12, 0.16, 0.14)
        case .child: return (330, 1.42, 0.0, 0.02, 0.10)
        }
    }
}

extension Synth {
    public static let vowels = 5, takes = 2
    public static var voiceCount: Int { Voice.allCases.count * vowels * takes }
    public static func voiceIndex(_ v: Voice, _ vowel: Int, _ take: Int) -> Int {
        (v.rawValue * vowels + vowel) * takes + take
    }
    /// One spoken syllable. index comes from voiceIndex.
    public static func voice(_ index: Int) -> [Float] {
        let v = Voice(rawValue: index / (vowels * takes))!
        let vowel = index / takes % vowels
        let take = index % takes
        let table: [[Double]] = [
            [730, 1090, 2440], [530, 1840, 2480], [280, 2250, 2950], [560, 850, 2410],
            [310, 870, 2240],
        ]
        let s = v.shape
        let n = Int(s.len * rate)
        var out = [Double](repeating: 0, count: n)
        var noise = Noise()
        var phase = 0.0
        let start = take == 0 ? 1.04 : 0.95
        let end = take == 0 ? 0.92 : 1.03
        // Loudness of each harmonic: how close it lies to one of the three resonances of the vowel.
        let gains: [Double] = v == .dark ? [1.0, 0.4, 0.06] : [1.0, 0.55, 0.22]
        let widths: [Double] = [110, 140, 210]
        var amps: [Double] = []
        for h in 1...60 {
            let f = Double(h) * s.f0
            if f > 5000 { break }
            var g = 0.03
            for k in 0..<3 {
                let d = (f - table[vowel][k] * s.tract) / widths[k]
                g += gains[k] / (1 + d * d)
            }
            if f < 400 { g += v == .dark ? 0.30 : 0.14 }  // chest
            amps.append(g / pow(Double(h), 0.25))
        }
        for i in 0..<n {
            let t = Double(i) / rate
            let u = Double(i) / Double(n)
            let f =
                s.f0 * (start + (end - start) * u)
                * (1 + s.tremble * sin(t * 2 * .pi * 7.5 + Double(take) * 2))
            phase += f / rate
            var x = 0.0
            for (h, a) in amps.enumerated() { x += a * sin(phase * 2 * .pi * Double(h + 1)) }
            x *= 1 - s.rough * 0.45 * (1 + sin(phase * .pi))  // an octave below the voice: a growl
            x += noise.n() * 0.10 * (1 + s.rough)
            let attack = min(1, t * 90)
            let release = min(1, (s.len - t) * 28)
            out[i] = x * attack * release
        }
        let peak = max(0.0001, out.map { abs($0) }.max()!)
        let level = v == .dark ? 0.62 : v == .child ? 0.3 : 0.4
        // Gentle overdrive thickens the low voices so they carry on small speakers too.
        let drive = v == .dark ? 2.2 : [.man, .man2, .oldMan].contains(v) ? 1.4 : 1.0
        return out.map { Float(tanh($0 / peak * drive) / tanh(drive) * level) }
    }
}

/// How much people say out loud. Everything they say is always on the transcript.
public enum Voices: Int, Codable, CaseIterable { case all, few, none }

/// Turns text appearing on screen into syllables: the vowels you read are the vowels you hear.
struct Speech {
    var wait = 0.0, take = 0
    var line = "", said = 0  // how much of this line has been spoken so far
    static func vowel(_ ch: Character) -> Int? {
        switch ch.lowercased().first ?? ch {
        case "a", "ă", "à", "á", "ä", "â", "а", "я": return 0
        case "e", "é", "è", "ê", "ë", "ö", "œ", "е", "э", "ё": return 1
        case "i", "î", "í", "ï", "y", "ü", "и", "ы", "й": return 2
        case "o", "ô", "ó", "о": return 3
        case "u", "ù", "ú", "û", "у", "ю": return 4
        default: return nil
        }
    }
    /// Call when the visible length of `s` grows from `was` to `now`.
    mutating func say(
        _ g: Game, _ s: String, _ was: Int, _ now: Int, _ v: Voice, _ dt: Double, _ vol: Float = 1
    ) {
        wait -= dt
        if s != line {
            line = s
            said = 0
        }
        if g.voices == .none || (g.voices == .few && said >= 4) { return }
        guard now > was, wait <= 0, was < s.count else { return }
        let new = s.dropFirst(max(0, was)).prefix(now - was)
        guard let k = new.lazy.compactMap({ Speech.vowel($0) }).first else { return }
        take = (take + 1) % 3
        // softer than they used to be; the few syllables also trail off
        let soft: Float = g.voices == .few ? 0.5 - 0.09 * Float(said) : 0.45
        said += 1
        g.cues.append(.voice(Synth.voiceIndex(v, k, take == 0 ? 1 : 0), vol * soft))
        wait = v.shape.len * 0.86
    }
}

enum Cast {
    /// Who usually picks up on each line.
    static let line: [Int: Voice] = [
        11: .man, 12: .man2, 13: .man, 14: .dark, 15: .woman, 16: .woman2, 17: .man, 18: .man2,
        21: .man, 22: .man, 23: .man, 24: .woman, 25: .man2, 26: .man2, 27: .man, 28: .man2,
        31: .oldMan, 32: .woman, 33: .woman2, 34: .man, 35: .oldMan, 36: .oldWoman, 37: .woman2,
        38: .man2, 41: .woman2, 42: .man2, 43: .woman, 44: .man2, 45: .woman, 46: .man, 47: .man,
        48: .man,
        51: .man2, 52: .man2, 53: .oldWoman, 54: .oldWoman, 55: .man2, 56: .dark, 57: .man,
        58: .woman2,
    ]
    /// Calls where somebody else is on the telephone (caller, answerer).
    static let special: [String: (Voice?, Voice?)] = [
        "n3_kid": (.child, .oldMan), "n7_moș": (.child, .oldMan), "n10_kid": (.child, nil),
        "n9_major": (nil, .man), "n11_tim1": (nil, .woman), "n13_bacu": (nil, .oldWoman),
        "n13_doc": (.oldWoman, nil), "n8_fire": (.oldWoman, nil),
        "n13_major": (nil, .oldWoman), "f_vac": (.man, nil), "n10_couple": (nil, .woman),
        "a_goose": (nil, .oldWoman), "a_tele": (.oldWoman, nil), "a_train": (.woman, nil),
        "a_photo": (.woman, nil), "a_snore": (nil, .oldWoman),
        "a_pig": (.oldMan, nil), "b_heat": (.oldMan, nil), "a_tooth": (.woman, nil),
        "a_dog": (.woman, nil), "b_bus": (.woman, nil), "b_truck": (nil, .man),
        "b_wal": (nil, .child), "b_queue2": (.woman2, .oldWoman), "b_school": (.oldMan, nil),
        "n5_steaua": (.woman, nil),
        "c_hen": (.oldWoman, nil), "c_talks": (.oldMan, nil), "c_nobody": (nil, .dark),
        "c_hat": (.oldWoman, .man2), "c_beard": (nil, .oldMan), "c_mushroom": (.woman, nil),
        "c_platform": (.man2, .woman), "c_plate": (.woman, nil), "c_control": (.dark, nil),
        "d_sandu1": (.oldWoman, nil), "d_lili1": (.woman2, nil), "d_lili2": (nil, .woman2),
        "d_pana1": (.woman, nil), "d_pharm": (.oldWoman, .woman), "d_ducks1": (nil, .woman),
        "d_ducks3": (nil, .woman), "d_ducks4": (.woman2, nil), "d_veta1": (nil, .dark),
        "d_nurse2": (.woman2, nil), "d_provo": (nil, .man), "d_boy1": (.man2, nil),
        "d_orange1": (.child, nil), "d_iustin1": (nil, .man), "d_tudor": (nil, .oldWoman),
        "d_pen2": (.oldWoman, .woman), "d_marcu1": (nil, .oldWoman), "d_radio": (.oldMan, nil),
        "d_egg": (.oldWoman, nil), "d_florica": (.woman, nil), "d_valve2": (.woman2, nil),
        "n12_strike": (nil, .man), "n13_station": (.dark, nil), "f_dumitru": (.man2, nil),
    ]
    static func voice(_ d: CallDef, _ who: Character) -> Voice {
        let sp = special[d.id]
        let n = who == "A" ? d.from : d.to
        return (who == "A" ? sp?.0 : sp?.1) ?? line[n] ?? .man2
    }
}

/// Mixes effects, voices and music into one stream, for platforms without an audio engine of their own.
public final class Mixer {
    public var muted = false
    private var playing: [(buf: [Float], pos: Int, vol: Float)] = []
    private var cache: [Int: [Float]] = [:], tracks: [Track: [Float]] = [:]
    private var wanted = Track.none, current = Track.none, musicPos = 0, musicVol: Float = 0
    public init() { for t in Track.allCases where t != .none { tracks[t] = Synth.track(t) } }
    public func handle(_ c: Cue) {
        switch c {
        case .music(let t): wanted = t
        case .sfx(let s, let v): add(s.rawValue, v * 0.8) { Synth.sfx(s) }
        case .voice(let i, let v): add(1000 + i, v * 0.8) { Synth.voice(i) }
        }
    }
    private func add(_ key: Int, _ vol: Float, _ make: () -> [Float]) {
        if muted { return }
        if cache[key] == nil { cache[key] = make() }
        if playing.count > 14 { playing.removeFirst() }
        playing.append((cache[key]!, 0, vol))
    }
    /// The next n samples, mono, at Synth.rate.
    public func next(_ n: Int) -> [Float] {
        var out = [Float](repeating: 0, count: n)
        let step = Float(1.2 / Synth.rate)
        for i in 0..<n {
            if current != wanted {
                musicVol -= step
                if musicVol <= 0 {
                    musicVol = 0
                    current = wanted
                    musicPos = 0
                }
            } else if musicVol < 0.8 {
                musicVol += step
            }
            if current != .none, let b = tracks[current] {
                out[i] = muted ? 0 : b[musicPos] * musicVol
                musicPos = (musicPos + 1) % b.count
            }
        }
        for k in playing.indices {
            let c = min(n, playing[k].buf.count - playing[k].pos)
            for i in 0..<c { out[i] += playing[k].buf[playing[k].pos + i] * playing[k].vol }
            playing[k].pos += c
        }
        playing.removeAll { $0.pos >= $0.buf.count }
        for i in 0..<n { out[i] = max(-1, min(1, out[i])) }
        return out
    }
}
