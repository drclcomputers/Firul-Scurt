// Copyright (c) 2026 @drclcomputers. All rights reserved.
//
// This work is licensed under the terms of the MIT license.
// For a copy, see <https://opensource.org/licenses/MIT>.

/// A cable: verlet points between the desk hole and the plug.
struct Rope {
    static let n = 14
    var x = [Double](repeating: 0, count: n), y = [Double](repeating: 0, count: n)
    var px = [Double](repeating: 0, count: n), py = [Double](repeating: 0, count: n)
    init(_ ax: Double, _ ay: Double) {
        for i in 0..<Rope.n {
            x[i] = ax
            y[i] = ay
            px[i] = ax
            py[i] = ay
        }
    }
    mutating func step(_ ax: Double, _ ay: Double, _ bx: Double, _ by: Double) {
        let last = Rope.n - 1
        for i in 1..<last {
            let vx = (x[i] - px[i]) * 0.9
            let vy = (y[i] - py[i]) * 0.9
            px[i] = x[i]
            py[i] = y[i]
            x[i] += vx
            y[i] += vy + 0.55
        }
        let d = ((bx - ax) * (bx - ax) + (by - ay) * (by - ay)).squareRoot()
        let seg = (d * 1.015 + min(9, d * 0.1) + 1) / Double(last)
        for _ in 0..<10 {
            x[0] = ax
            y[0] = ay
            x[last] = bx
            y[last] = by
            for i in 0..<last {
                let dx = x[i + 1] - x[i]
                let dy = y[i + 1] - y[i]
                let l = max(0.001, (dx * dx + dy * dy).squareRoot())
                let k = (l - seg) / l * 0.5
                if i > 0 {
                    x[i] += dx * k
                    y[i] += dy * k
                }
                if i + 1 < last {
                    x[i + 1] -= dx * k
                    y[i + 1] -= dy * k
                }
            }
        }
        x[0] = ax
        y[0] = ay
        x[last] = bx
        y[last] = by
    }
    /// How far a point is from the cable.
    func distance(_ a: Double, _ b: Double) -> Double {
        var best = 999.0
        for i in 0..<(Rope.n - 1) {
            let dx = x[i + 1] - x[i]
            let dy = y[i + 1] - y[i]
            let l = max(0.001, dx * dx + dy * dy)
            let k = max(0, min(1, ((a - x[i]) * dx + (b - y[i]) * dy) / l))
            let u = a - x[i] - dx * k
            let v = b - y[i] - dy * k
            best = min(best, (u * u + v * v).squareRoot())
        }
        return best
    }
    func outline(_ c: Canvas, _ col: Px) {
        for i in 0..<(Rope.n - 1) {
            c.line(Int(x[i]), Int(y[i]), Int(x[i + 1]), Int(y[i + 1]), col, 8)
        }
    }
    func draw(_ c: Canvas, _ col: Px, _ hi: Px, _ lo: Px, shadow: Bool = true) {
        for i in 0..<(Rope.n - 1) where shadow {
            c.line(Int(x[i]) + 1, Int(y[i]) + 2, Int(x[i + 1]) + 1, Int(y[i + 1]) + 2, P.black, 3)
        }
        for i in 0..<(Rope.n - 1) {
            c.line(Int(x[i]), Int(y[i]), Int(x[i + 1]), Int(y[i + 1]), lo, 4)
        }
        for i in 0..<(Rope.n - 1) {
            c.line(Int(x[i]), Int(y[i]), Int(x[i + 1]), Int(y[i + 1]), col, 2)
        }
        for i in 0..<(Rope.n - 1) where i % 2 == 0 {
            c.line(Int(x[i]) - 1, Int(y[i]) - 1, Int(x[i + 1]) - 1, Int(y[i + 1]) - 1, hi, 1)
        }
    }
}
