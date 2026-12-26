// Copyright (c) 2026 @drclcomputers. All rights reserved.
//
// This work is licensed under the terms of the MIT license.
// For a copy, see <https://opensource.org/licenses/MIT>.

import Foundation

/// 32-bit pixel, byte order R G B A in memory.
public typealias Px = UInt32
@inline(__always) func rgb(_ h: UInt32) -> Px {
    0xFF00_0000 | ((h & 0xFF) << 16) | (h & 0xFF00) | (h >> 16)
}

enum P {
    static let black = rgb(0x0b0a10), ink = rgb(0x1a1820), night = rgb(0x12141f),
        night2 = rgb(0x1c2233), night3 = rgb(0x2b3550)
    static let snow = rgb(0xc9d2dc), snow2 = rgb(0x7f8ba0), white = rgb(0xf2ecd8)
    static let paper = rgb(0xe0d3ad), paper2 = rgb(0xc9b98c), paper3 = rgb(0x9c8a62),
        news = rgb(0xd2ccb8), newsInk = rgb(0x2a2724)
    static let wood = rgb(0x5a3a26), wood2 = rgb(0x442a1c), wood3 = rgb(0x2e1c14),
        woodHi = rgb(0x7d5436)
    static let panel = rgb(0x2b332e), panel2 = rgb(0x222924), panelHi = rgb(0x3d4840)
    static let brass = rgb(0xb8893c), brassHi = rgb(0xe6c36a), brassLo = rgb(0x6b4a20)
    static let red = rgb(0xb3302a), redHi = rgb(0xe05a45), redLo = rgb(0x641b1c)
    static let cream = rgb(0xd9c79c), creamHi = rgb(0xf4e8c4), creamLo = rgb(0x8c7a55)
    static let lamp = rgb(0xffd66b), lampLo = rgb(0x54421f), green = rgb(0x7fd06a),
        greenLo = rgb(0x23402a)
    static let wall = rgb(0x4a5346), wall2 = rgb(0x3b4339), wall3 = rgb(0x2c332c),
        grey = rgb(0x6f7470), greyLo = rgb(0x42474a)
    static let skin = rgb(0xc99a78), skin2 = rgb(0x9a6a52), blue = rgb(0x4f6a8c),
        coat = rgb(0x6a5a3a), teal = rgb(0x3f6660)
}

public final class Canvas {
    public let w: Int, h: Int
    public let px: UnsafeMutablePointer<Px>
    var cx0 = 0, cy0 = 0, cx1: Int, cy1: Int
    public init(_ w: Int, _ h: Int) {
        self.w = w
        self.h = h
        cx1 = w
        cy1 = h
        px = UnsafeMutablePointer<Px>.allocate(capacity: w * h)
        px.initialize(repeating: P.black, count: w * h)
    }
    deinit { px.deallocate() }
    func clip(_ x: Int, _ y: Int, _ w: Int, _ h: Int) {
        cx0 = max(0, x)
        cy0 = max(0, y)
        cx1 = min(self.w, x + w)
        cy1 = min(self.h, y + h)
    }
    func unclip() {
        cx0 = 0
        cy0 = 0
        cx1 = w
        cy1 = h
    }
    func copy(_ o: Canvas) { px.update(from: o.px, count: w * h) }
    @inline(__always) func set(_ x: Int, _ y: Int, _ c: Px) {
        if x >= cx0 && x < cx1 && y >= cy0 && y < cy1 { px[y &* w &+ x] = c }
    }
    func rect(_ x: Int, _ y: Int, _ rw: Int, _ rh: Int, _ c: Px) {
        let a = max(x, cx0)
        let b = min(x + rw, cx1)
        guard a < b else { return }
        var yy = max(y, cy0)
        let e = min(y + rh, cy1)
        while yy < e {
            (px + yy * w + a).update(repeating: c, count: b - a)
            yy += 1
        }
    }
    func frame(_ x: Int, _ y: Int, _ rw: Int, _ rh: Int, _ c: Px) {
        rect(x, y, rw, 1, c)
        rect(x, y + rh - 1, rw, 1, c)
        rect(x, y, 1, rh, c)
        rect(x + rw - 1, y, 1, rh, c)
    }
    /// Raised box with light top-left and dark bottom-right edges.
    func bevel(_ x: Int, _ y: Int, _ rw: Int, _ rh: Int, _ c: Px, _ hi: Px, _ lo: Px) {
        rect(x, y, rw, rh, c)
        rect(x, y, rw, 1, hi)
        rect(x, y, 1, rh, hi)
        rect(x, y + rh - 1, rw, 1, lo)
        rect(x + rw - 1, y, 1, rh, lo)
    }
    static let bayer: [Int] = [0, 8, 2, 10, 12, 4, 14, 6, 3, 11, 1, 9, 15, 7, 13, 5]
    /// level 0...16: how many of 16 pixels get colour c
    func dither(_ x: Int, _ y: Int, _ rw: Int, _ rh: Int, _ c: Px, _ level: Int) {
        Canvas.bayer.withUnsafeBufferPointer { b in
            var yy = max(y, cy0)
            while yy < min(y + rh, cy1) {
                var xx = max(x, cx0)
                let e = min(x + rw, cx1)
                while xx < e {
                    if b[(yy & 3) * 4 + (xx & 3)] < level { px[yy &* w &+ xx] = c }
                    xx += 1
                }
                yy += 1
            }
        }
    }
    /// Vertical dithered gradient between colours.
    func gradV(_ x: Int, _ y: Int, _ rw: Int, _ rh: Int, _ cs: [Px]) {
        let n = cs.count - 1
        for i in 0..<rh {
            let t = Double(i) / Double(max(1, rh)) * Double(n)
            let k = min(n - 1, Int(t))
            rect(x, y + i, rw, 1, cs[k])
            dither(x, y + i, rw, 1, cs[k + 1], Int((t - Double(k)) * 16.99))
        }
    }
    func mul(_ x: Int, _ y: Int, _ rw: Int, _ rh: Int, _ f: Int) {  // f: 0...256
        let m = UInt32(max(0, min(256, f)))
        var yy = max(y, cy0)
        while yy < min(y + rh, cy1) {
            var xx = max(x, cx0)
            let e = min(x + rw, cx1)
            while xx < e {
                let p = px[yy &* w &+ xx]
                px[yy &* w &+ xx] =
                    0xFF00_0000 | ((((p & 0xFF00FF) &* m) >> 8) & 0xFF00FF)
                    | ((((p & 0xFF00) &* m) >> 8) & 0xFF00)
                xx += 1
            }
            yy += 1
        }
    }
    func disc(_ x: Int, _ y: Int, _ r: Int, _ c: Px) {
        if r <= 0 {
            set(x, y, c)
            return
        }
        for dy in -r...r {
            let s = Int((Double(r * r - dy * dy) + Double(r) * 0.8).squareRoot())
            let k = min(r, s)
            rect(x - k, y + dy, 2 * k + 1, 1, c)
        }
    }
    func ellipse(_ x: Int, _ y: Int, _ rx: Int, _ ry: Int, _ c: Px) {
        guard ry > 0 else { return }
        for dy in -ry...ry {
            let f = 1 - Double(dy * dy) / Double(ry * ry + ry / 2 + 1)
            if f > 0 {
                let k = Int(Double(rx) * f.squareRoot() + 0.4)
                rect(x - k, y + dy, 2 * k + 1, 1, c)
            }
        }
    }
    func ditherEllipse(_ x: Int, _ y: Int, _ rx: Int, _ ry: Int, _ c: Px, _ level: Int) {
        for dy in -ry...ry {
            let f = 1 - Double(dy * dy) / Double(ry * ry)
            if f > 0 {
                let k = Int(Double(rx) * f.squareRoot())
                dither(x - k, y + dy, 2 * k + 1, 1, c, level)
            }
        }
    }
    func line(_ x0: Int, _ y0: Int, _ x1: Int, _ y1: Int, _ c: Px, _ t: Int = 1) {
        var x = x0
        var y = y0
        let dx = abs(x1 - x0)
        let dy = -abs(y1 - y0)
        let sx = x0 < x1 ? 1 : -1
        let sy = y0 < y1 ? 1 : -1
        var e = dx + dy
        let o = t / 2
        while true {
            if t == 1 { set(x, y, c) } else { rect(x - o, y - o, t, t, c) }
            if x == x1 && y == y1 { break }
            let e2 = 2 * e
            if e2 >= dy {
                e += dy
                x += sx
            }
            if e2 <= dx {
                e += dx
                y += sy
            }
        }
    }
    /// Convex or concave polygon, scanline filled.
    func poly(_ p: [(Int, Int)], _ c: Px) {
        let lo = p.map { $0.1 }.min()!
        let hi = p.map { $0.1 }.max()!
        for y in lo...hi {
            var xs: [Double] = []
            let fy = Double(y) + 0.5
            for i in 0..<p.count {
                let a = p[i]
                let b = p[(i + 1) % p.count]
                let ay = Double(a.1)
                let by = Double(b.1)
                if (ay <= fy && by > fy) || (by <= fy && ay > fy) {
                    xs.append(Double(a.0) + (fy - ay) / (by - ay) * Double(b.0 - a.0))
                }
            }
            xs.sort()
            var i = 0
            while i + 1 < xs.count {
                rect(Int(xs[i].rounded()), y, Int(xs[i + 1].rounded()) - Int(xs[i].rounded()), 1, c)
                i += 2
            }
        }
    }
    /// Sprite from rows of characters; "." is transparent.
    func sprite(_ rows: [String], _ x: Int, _ y: Int, _ pal: [Character: Px], scale: Int = 1) {
        for (j, r) in rows.enumerated() {
            for (i, ch) in r.enumerated() where ch != "." {
                if let c = pal[ch] { rect(x + i * scale, y + j * scale, scale, scale, c) }
            }
        }
    }
    // MARK: text
    @discardableResult
    func text(_ s: String, _ x: Int, _ y: Int, _ f: Font, _ c: Px) -> Int {
        var xx = x
        let top = y - f.capTop
        for u in s.unicodeScalars {
            guard let g = f.glyphs[u.value] ?? f.glyphs[63] else { continue }
            for (j, bits) in g.rows.enumerated() where bits != 0 {
                for i in 0..<g.w where bits >> UInt32(g.w - 1 - i) & 1 == 1 {
                    set(xx + i, top + j, c)
                }
            }
            xx += g.w + 1
        }
        return xx - x
    }
    func textC(_ s: String, _ x: Int, _ y: Int, _ f: Font, _ c: Px) {
        text(s, x - f.width(s) / 2, y, f, c)
    }
    func textR(_ s: String, _ x: Int, _ y: Int, _ f: Font, _ c: Px) {
        text(s, x - f.width(s), y, f, c)
    }
    /// Wrapped text; returns y after the last line.
    @discardableResult
    func para(
        _ s: String, _ x: Int, _ y: Int, _ width: Int, _ f: Font, _ c: Px, pitch: Int? = nil,
        center: Bool = false
    ) -> Int {
        var yy = y
        for l in f.wrap(s, width) {
            if center { textC(l, x + width / 2, yy, f, c) } else { text(l, x, yy, f, c) }
            yy += pitch ?? f.pitch
        }
        return yy
    }
}

final class Font {
    struct Glyph {
        let w: Int
        let rows: [UInt32]
    }
    var glyphs: [UInt32: Glyph] = [:]
    let capTop: Int, pitch: Int
    init(_ data: String, capTop: Int, pitch: Int) {
        self.capTop = capTop
        self.pitch = pitch
        for item in data.split(separator: ";") {
            let p = item.split(separator: ",")
            glyphs[UInt32(p[0], radix: 16)!] = Glyph(
                w: Int(p[1])!, rows: p[2].split(separator: ".").map { UInt32($0, radix: 16)! })
        }
    }
    func width(_ s: String) -> Int {
        var n = 0
        for u in s.unicodeScalars { n += (glyphs[u.value]?.w ?? 4) + 1 }
        return max(0, n - 1)
    }
    func wrap(_ s: String, _ width: Int) -> [String] {
        var out: [String] = []
        for par in s.components(separatedBy: "\n") {
            var cur = ""
            for w in par.split(separator: " ", omittingEmptySubsequences: true) {
                let t = cur.isEmpty ? String(w) : cur + " " + w
                if self.width(t) > width && !cur.isEmpty {
                    out.append(cur)
                    cur = String(w)
                } else {
                    cur = t
                }
            }
            out.append(cur)
        }
        return out
    }
    static let body = Font(FontData.body, capTop: 2, pitch: 10)
    static let tiny = Font(FontData.tiny, capTop: 4, pitch: 7)
    static let head = Font(FontData.head, capTop: 5, pitch: 15)
    static let goth = Font(FontData.goth, capTop: 7, pitch: 20)
}
