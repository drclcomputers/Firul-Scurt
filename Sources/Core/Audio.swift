// Copyright (c) 2026 @drclcomputers. All rights reserved.
//
// This work is licensed under the terms of the MIT license.
// For a copy, see <https://opensource.org/licenses/MIT>.

import Foundation

/// All sound is synthesised here as mono Float samples; the Mac shell just plays the buffers.
public enum Sfx: Int, CaseIterable, Sendable {
    case plug, unplug, buzz, ring, click, paper, stamp, tube, cough, error, coin, phone, power,
        tick, thud, relay
}
public enum Track: Int, CaseIterable, Sendable { case none, title, shift, home, cell, morning }

public enum Synth {
    public static let rate = 22050.0
    struct Noise {
        var s: UInt32 = 0x1234567
        mutating func n() -> Double {
            s ^= s << 13
            s ^= s >> 17
            s ^= s << 5
            return Double(s) / Double(UInt32.max) * 2 - 1
        }
    }
    static func buf(_ d: Double, _ f: (Int, Double) -> Double) -> [Float] {
        (0..<Int(d * rate)).map { Float(max(-1, min(1, f($0, Double($0) / rate)))) }
    }
    static func sn(_ t: Double, _ f: Double) -> Double { sin(t * 2 * .pi * f) }
    static func sq(_ t: Double, _ f: Double, _ duty: Double = 0.5) -> Double {
        (t * f).truncatingRemainder(dividingBy: 1) < duty ? 1 : -1
    }
    static func dec(_ t: Double, _ k: Double) -> Double { t < 0 ? 0 : exp(-t * k) }
    /// One-pole low-pass noise source.
    final class Src {
        var z = Noise(), lp = 0.0
        func n() -> Double { z.n() }
        func low(_ x: Double, _ k: Double) -> Double {
            lp += (x - lp) * k
            return lp
        }
        func ln(_ k: Double) -> Double { low(z.n(), k) }
    }
    static func make(_ d: Double, _ f: (Double) -> Double) -> [Float] {
        buf(d) { (_: Int, t: Double) -> Double in f(t) }
    }
    public static func sfx(_ s: Sfx) -> [Float] {
        let q = Src()
        switch s {
        case .plug:
            return make(0.16) { t in
                var x: Double = q.ln(0.35) * dec(t, 60) * 0.9
                x += sn(t, 190) * dec(t, 38) * 0.6
                x += q.n() * dec(t - 0.045, 160) * 0.4
                return x
            }
        case .unplug:
            return make(0.14) { t in
                let f: Double = 150 + t * 1500
                var x: Double = q.ln(0.5) * dec(t, 50) * 0.6
                x += sn(t, f) * dec(t, 40) * 0.5
                return x
            }
        case .buzz:
            return make(0.5) { t in
                let raw: Double = sq(t, 48) * 0.5 + sq(t, 97, 0.3) * 0.4
                let e: Double = min(1, t * 60) * min(1, (0.5 - t) * 30)
                return q.low(raw, 0.25) * 0.4 * e
            }
        case .ring:
            return make(1.0) { t in
                let e: Double = min(1, t * 40) * min(1, (1.0 - t) * 14)
                return sn(t, 425) * 0.22 * e
            }
        case .click: return make(0.05) { t in q.n() * dec(t, 220) * 0.6 }
        case .relay:
            return make(0.09) { t in
                let e: Double = dec(t, 300) + dec(t - 0.03, 260)
                return q.n() * e * 0.45
            }
        case .tick: return make(0.03) { t in q.ln(0.6) * dec(t, 300) * 0.35 }
        case .paper:
            return make(0.28) { t in
                let e: Double = abs(sin(t * 21)) * (1 - t / 0.28)
                return q.ln(0.5) * 0.4 * e
            }
        case .stamp:
            return make(0.3) { t in
                let f: Double = 95 - t * 120
                let a: Double = sn(t, f) * dec(t, 20)
                return a + q.ln(0.2) * dec(t, 34) * 0.9
            }
        case .thud:
            return make(0.6) { t in
                let f: Double = 62 - t * 40
                let a: Double = sn(t, f) * dec(t, 9)
                return a + q.ln(0.08) * dec(t, 14)
            }
        case .tube:
            return make(0.9) { t in
                let e: Double = min(1, t * 8) * (1 - t / 0.9)
                let k: Double = 0.06 + t * 0.3
                let a: Double = q.ln(k) * 0.8 * e
                return t < 0.05 ? a + sn(t, 120) * 0.7 : a
            }
        case .cough:
            return make(0.55) { t in
                let a: Double = t < 0.24 ? t : t - 0.27
                if a < 0 { return 0 }
                let f: Double = 125 - a * 160
                let x: Double = q.ln(0.22) * dec(a, 15) * min(1, a * 140) * 1.3
                return x + sq(a, f) * dec(a, 24) * 0.25
            }
        case .error:
            return make(0.42) { t in
                let f: Double = t < 0.2 ? 156 : 117
                return q.low(sq(t, f), 0.3) * 0.32 * min(1, (0.42 - t) * 30)
            }
        case .coin:
            return make(0.35) { t in
                let x: Double = sn(t, 1760) + 0.5 * sn(t, 2637)
                return x * dec(t, 13) * 0.2
            }
        case .phone:
            return make(1.3) { t in
                let g: Double = t < 0.55 || t > 0.7 ? 1 : 0
                let x: Double = sn(t, 880) + sn(t, 1108)
                let trem: Double = sq(t, 24) * 0.5 + 0.5
                return x * trem * 0.2 * g * min(1, (1.3 - t) * 8)
            }
        case .power:
            return make(1.1) { t in
                let f: Double = max(14, 70 - t * 60)
                return q.low(sq(t, f), 0.2) * 0.5 * (1 - t / 1.1)
            }
        }
    }
    static func hz(_ n: Int) -> Double { 440 * pow(2, Double(n - 69) / 12) }
    /// Adds a plucked / reedy note into a mix buffer (wraps round so loops are seamless).
    static func note(
        _ m: inout [Float], _ at: Double, _ n: Int, _ d: Double, _ v: Double, reed: Bool
    ) {
        let f = hz(n)
        let s0 = Int(at * rate)
        let c = Int((d + (reed ? 0.25 : 0.9)) * rate)
        let N = m.count
        m.withUnsafeMutableBufferPointer { b in
            for i in 0..<c {
                let t = Double(i) / rate
                var x: Double
                if reed {
                    let ph = t * f * 2 * .pi + sin(t * 30) * 0.04
                    x = sin(ph)
                    x += 0.45 * sin(2 * ph)
                    x += 0.3 * sin(3 * ph + 0.3)
                    x += 0.12 * sin(5 * ph)
                    let rel: Double = t < d ? 1 : max(0, 1 - (t - d) * 4)
                    x *= min(1, t * 14) * rel * 0.5
                } else {
                    let ph = t * f * 2 * .pi
                    x = sin(ph)
                    x += 0.5 * sin(2 * ph) * dec(t, 4)
                    x += 0.25 * sin(4 * ph) * dec(t, 9)
                    x *= dec(t, 2.6) * min(1, t * 300)
                }
                b[(s0 + i) % N] += Float(x * v)
            }
        }
    }
    public static func track(_ k: Track) -> [Float] {
        var z = Noise()
        var a = 0.0
        var b2 = 0.0
        switch k {
        case .none: return [0]
        case .title, .home:
            // slow waltz, A minor; the home version is sparser and lower
            let beat = k == .title ? 0.62 : 0.78
            let bars = 16
            var m = [Float](repeating: 0, count: Int(beat * 3 * Double(bars) * rate))
            let ch: [[Int]] = [
                [45, 57, 60, 64], [45, 57, 60, 64], [50, 57, 62, 65], [45, 57, 60, 64],
                [52, 56, 59, 64], [52, 56, 62, 64], [45, 57, 60, 64], [45, 57, 60, 64],
                [41, 57, 60, 65], [43, 55, 59, 62], [48, 55, 60, 64], [45, 57, 60, 64],
                [50, 57, 62, 65], [52, 56, 59, 62], [45, 57, 60, 64], [45, 52, 57, 60],
            ]
            let mel: [[(Double, Int, Double)]] = [
                [(0, 76, 2), (2, 74, 1)], [(0, 72, 3)], [(0, 74, 1.5), (1.5, 77, 1.5)],
                [(0, 76, 3)], [(0, 71, 2), (2, 72, 1)], [(0, 74, 1), (1, 71, 1), (2, 68, 1)],
                [(0, 69, 3)], [],
                [(0, 72, 2), (2, 77, 1)], [(0, 76, 1), (1, 74, 2)], [(0, 72, 1), (1, 76, 2)],
                [(0, 69, 3)], [(0, 77, 1.5), (1.5, 76, 1.5)], [(0, 74, 1), (1, 71, 1), (2, 68, 1)],
                [(0, 69, 3)], [],
            ]
            for i in 0..<bars {
                let t0 = Double(i) * beat * 3
                note(&m, t0, ch[i][0], beat, 0.17, reed: false)
                for q in 1...2 {
                    for n in ch[i][1...] where k == .title || (n + q) % 3 != 0 {
                        note(&m, t0 + Double(q) * beat, n, beat * 0.5, 0.05, reed: false)
                    }
                }
                for (o, n, d) in mel[i] where k == .title || i % 4 != 3 {
                    note(
                        &m, t0 + o * beat, k == .title ? n : n - 12, d * beat * 0.95,
                        k == .title ? 0.1 : 0.12, reed: k == .title)
                }
            }
            return m
        case .shift:
            let N = Int(12 * rate)
            var m = [Float](repeating: 0, count: N)
            for i in 0..<N {
                let t = Double(i) / rate
                a += (z.n() - a) * 0.02
                var x: Double = sn(t, 50) * 0.03
                x += sn(t, 100) * 0.022
                x += sn(t, 150) * 0.008
                x += a * 0.16 * (0.6 + 0.4 * sin(t * 2 * .pi / 6))
                m[i] = Float(x)
            }
            return m
        case .cell:
            let N = Int(16 * rate)
            var m = [Float](repeating: 0, count: N)
            for i in 0..<N {
                let t = Double(i) / rate
                a += (z.n() - a) * 0.01
                var x: Double = sn(t, 55)
                x += 0.6 * sn(t, 58.25)
                x += 0.3 * sn(t, 82.5)
                m[i] = Float(x * 0.07 + a * 0.2)
            }
            for q in 0..<4 {
                let s = Int((1.3 + Double(q) * 3.9) * rate)
                for i in 0..<Int(0.25 * rate) {
                    let t = Double(i) / rate
                    let f: Double = 1500 - t * 2500
                    let x: Double = sn(t, f) * dec(t, 26) * 0.12
                    m[s + i] += Float(x)
                }
            }
            return m
        case .morning:
            let beat = 0.5
            let bars = 16
            var m = [Float](repeating: 0, count: Int(beat * 4 * Double(bars) * rate))
            let ch: [[Int]] = [
                [48, 55, 60, 64], [43, 55, 59, 62], [45, 57, 60, 64], [41, 57, 60, 65],
                [48, 55, 60, 64], [43, 55, 59, 62], [41, 57, 60, 65], [48, 55, 60, 64],
            ]
            let mel: [(Double, Int, Double)] = [
                (0, 67, 1), (1, 72, 1), (2, 74, 1), (3, 76, 1), (4, 74, 2), (6, 71, 2), (8, 72, 1),
                (9, 76, 1), (10, 79, 2), (12, 77, 3), (16, 76, 1), (17, 74, 1), (18, 72, 2),
                (20, 74, 2), (22, 79, 2), (24, 77, 1), (25, 76, 1), (26, 74, 1), (27, 71, 1),
                (28, 72, 4),
            ]
            for i in 0..<bars {
                let c = ch[i % 8]
                let t0 = Double(i) * beat * 4
                for q in 0..<8 {
                    note(
                        &m, t0 + Double(q) * beat / 2, c[[0, 1, 2, 3, 2, 1, 2, 3][q]], 0.2,
                        q == 0 ? 0.13 : 0.06, reed: false)
                }
            }
            for (o, n, d) in mel {
                note(&m, o * beat, n, d * beat * 0.9, 0.08, reed: true)
                note(&m, (o + 32) * beat, n, d * beat * 0.9, 0.08, reed: true)
                note(
                    &m, (o + 32) * beat, n - 5 >= 60 ? n - 12 : n, d * beat * 0.9, 0.05, reed: true)
            }
            for i in 0..<m.count {
                b2 += (z.n() - b2) * 0.03
                m[i] += Float(b2 * 0.05)
            }
            return m
        }
    }
}
