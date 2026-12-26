// Copyright (c) 2026 @drclcomputers. All rights reserved.
//
// This work is licensed under the terms of the MIT license.
// For a copy, see <https://opensource.org/licenses/MIT>.

import Foundation

extension Canvas {
    func big(_ s: String, _ x: Int, _ y: Int, _ k: Int, _ c: Px, _ f: Font = .head) {
        var xx = x
        for u in s.unicodeScalars {
            guard let g = f.glyphs[u.value] else { continue }
            for (j, b) in g.rows.enumerated() {
                for i in 0..<g.w where b >> UInt32(g.w - 1 - i) & 1 == 1 {
                    rect(xx + i * k, y + (j - f.capTop) * k, k, k, c)
                }
            }
            xx += (g.w + 1) * k
        }
    }
    /// Darken everything except an ellipse of light, with a dithered edge.
    func spotlight(_ cx: Int, _ cy: Int, _ rx: Int, _ ry: Int, _ dark: Int) {
        for y in 0..<h {
            for x in 0..<w {
                let dx = Double(x - cx) / Double(rx)
                let dy = Double(y - cy) / Double(ry)
                let d = (dx * dx + dy * dy).squareRoot()
                let t = (d - 0.55) / 0.45 * 16
                if Canvas.bayer[(y & 3) * 4 + (x & 3)] < Int(t) {
                    let p = px[y * w + x]
                    let m = UInt32(dark)
                    px[y * w + x] =
                        0xFF00_0000 | ((((p & 0xFF00FF) &* m) >> 8) & 0xFF00FF)
                        | ((((p & 0xFF00) &* m) >> 8) & 0xFF00)
                }
            }
        }
    }
}

enum Art {
    static var cache: [String: Canvas] = [:]
    static func hash(_ a: Int, _ b: Int) -> Int {
        var h = UInt64(bitPattern: Int64(a &* 374_761_393 &+ b &* 668_265_263))
        h = (h ^ (h >> 13)) &* 1_274_126_177
        return Int((h ^ (h >> 16)) & 0x7FFF_FFFF)
    }

    /// Falling snow inside a rectangle.
    static func snow(
        _ c: Canvas, _ x: Int, _ y: Int, _ w: Int, _ h: Int, _ t: Double, _ n: Int, wind: Double = 6
    ) {
        for i in 0..<n {
            let sp = 9 + Double(hash(i, 1) % 14)
            let s = Double(hash(i, 2) % 1000)
            let yy = Int((s + t * sp).truncatingRemainder(dividingBy: Double(h)))
            var xx = Int(
                (Double(hash(i, 3) % 1000) + t * wind + sin(t * 0.8 + Double(i)) * 4)
                    .truncatingRemainder(dividingBy: Double(w)))
            if xx < 0 { xx += w }
            c.set(x + xx, y + yy, i % 3 == 0 ? P.snow : P.snow2)
        }
    }
    /// Concrete blocks of flats at night.
    static func blocks(
        _ c: Canvas, _ x: Int, _ base: Int, _ w: Int, _ seed: Int, _ hMin: Int, _ hMax: Int,
        lit: Int, body: Px = P.night2, edge: Px = P.night3
    ) {
        var xx = x
        var i = 0
        while xx < x + w {
            let bw = 26 + hash(seed, i) % 34
            let bh = hMin + hash(seed, i + 50) % max(1, hMax - hMin)
            c.rect(xx, base - bh, bw, bh, body)
            c.rect(xx, base - bh, bw, 1, P.snow2)
            c.rect(xx, base - bh, 1, bh, edge)
            if hash(seed, i + 90) % 2 == 0 {
                c.rect(xx + bw / 2, base - bh - 6, 1, 6, edge)
                c.rect(xx + bw / 2 - 2, base - bh - 5, 5, 1, edge)
            }
            var wy = base - bh + 5
            var r = 0
            while wy < base - 4 {
                var wx = xx + 4
                var q = 0
                while wx < xx + bw - 4 {
                    let on = hash(seed + i * 31, r * 17 + q) % 100 < lit
                    c.rect(
                        wx, wy, 3, 4, on ? (hash(i, r + q) % 5 == 0 ? P.snow2 : P.lamp) : P.night)
                    wx += 6
                    q += 1
                }
                wy += 8
                r += 1
            }
            xx += bw + 1 + hash(seed, i + 200) % 5
            i += 1
        }
    }
    static func major(_ c: Canvas, _ x: Int, _ y: Int, lit: Bool) {  // x centre, y desk edge
        let co = lit ? P.wall : P.wall3
        let dk = lit ? P.wall3 : P.ink
        let sk = lit ? P.skin : P.skin2
        let sk2 = lit ? P.skin2 : rgb(0x5a3c30)
        c.poly(
            [
                (x - 46, y), (x - 42, y - 32), (x - 24, y - 45), (x + 24, y - 45), (x + 42, y - 32),
                (x + 46, y),
            ], co)
        c.poly([(x - 9, y - 47), (x, y - 26), (x + 9, y - 47)], P.cream)
        c.poly([(x - 3, y - 42), (x, y - 10), (x + 3, y - 42)], P.redLo)
        c.poly([(x - 20, y - 46), (x - 9, y - 47), (x - 1, y - 14), (x - 12, y - 28)], dk)
        c.poly([(x + 20, y - 46), (x + 9, y - 47), (x + 1, y - 14), (x + 12, y - 28)], dk)
        c.rect(x - 38, y - 38, 14, 4, P.brassLo)
        c.rect(x + 24, y - 38, 14, 4, P.brassLo)
        c.rect(x - 34, y - 37, 2, 2, P.brassHi)
        c.rect(x + 32, y - 37, 2, 2, P.brassHi)
        c.rect(x - 7, y - 56, 14, 12, sk2)
        c.ellipse(x, y - 68, 14, 17, sk)
        c.dither(x + 3, y - 82, 12, 32, sk2, 9)
        c.rect(x - 16, y - 70, 3, 7, sk)
        c.rect(x + 14, y - 70, 3, 7, sk2)
        // cap
        c.poly(
            [
                (x - 25, y - 90), (x - 14, y - 99), (x + 14, y - 99), (x + 25, y - 90),
                (x + 16, y - 83), (x - 16, y - 83),
            ], co)
        c.rect(x - 16, y - 84, 33, 5, P.redLo)
        c.poly([(x - 17, y - 79), (x + 17, y - 79), (x + 12, y - 75), (x - 12, y - 75)], P.black)
        c.rect(x - 2, y - 90, 5, 5, P.brass)
        c.set(x, y - 88, P.redHi)
        c.rect(x - 14, y - 75, 29, 4, sk2)
        c.rect(x - 9, y - 71, 6, 2, P.black)
        c.rect(x + 4, y - 71, 6, 2, P.black)
        c.set(x - 6, y - 71, P.creamHi)
        c.set(x + 6, y - 71, P.creamHi)
        c.rect(x - 1, y - 70, 3, 8, sk2)
        c.rect(x - 6, y - 60, 12, 3, P.ink)
        c.rect(x - 4, y - 56, 8, 1, sk2)
    }
    static func ana(_ c: Canvas, _ x: Int, _ y: Int, _ belly: Int, asleep: Bool = false) {  // seated, facing left, y = floor
        let dress = P.coat
        let dk = P.wood2
        c.rect(x + 16, y - 62, 4, 62, P.wood3)
        c.rect(x - 10, y - 26, 28, 4, P.wood)
        c.rect(x - 8, y - 24, 3, 24, P.wood3)
        c.poly(
            [
                (x - 14, y - 34), (x + 14, y - 34), (x + 16, y - 22), (x - 18, y - 18),
                (x - 16, y - 6), (x - 24, y - 6), (x - 25, y - 28),
            ], P.teal)
        c.rect(x - 26, y - 7, 9, 7, P.ink)
        c.rect(x - 30, y - 3, 8, 3, P.ink)
        c.rect(x - 23, y - 14, 5, 7, P.skin2)
        c.poly(
            [
                (x - 4, y - 66), (x + 10, y - 64), (x + 16, y - 46), (x + 15, y - 26),
                (x - 10, y - 26), (x - 8, y - 48),
            ], dress)
        c.ellipse(x - 8, y - 37, belly, belly, dress)
        c.ditherEllipse(x - 5, y - 34, belly - 1, belly - 2, dk, 6)
        c.dither(x + 8, y - 62, 8, 36, dk, 8)
        c.poly(
            [
                (x + 4, y - 60), (x + 10, y - 56), (x + 4, y - 40), (x - 12, y - 36),
                (x - 12, y - 41), (x, y - 46),
            ], rgb(0x7d6b46))
        c.rect(x - 16, y - 41, 5, 5, P.skin)
        let hy = asleep ? y - 74 : y - 78
        c.rect(x - 1, hy + 9, 6, 6, P.skin2)
        c.ellipse(x, hy, 9, 10, P.wood3)
        c.ellipse(x - 3, hy + 1, 7, 8, P.skin)
        c.ellipse(x + 3, hy - 5, 8, 5, P.wood3)
        c.ellipse(x + 9, hy + 3, 4, 5, P.wood3)
        c.rect(x + 2, hy - 2, 6, 9, P.wood3)
        c.rect(x - 11, hy + 1, 2, 3, P.skin)
        c.rect(x - 8, hy, 3, 1, P.ink)
        c.rect(x - 9, hy + 5, 3, 1, P.redLo)
    }
    static func portrait(_ c: Canvas, _ x: Int, _ y: Int) {  // a generic, faceless official portrait
        c.bevel(x, y, 26, 32, P.brass, P.brassHi, P.brassLo)
        c.rect(x + 3, y + 3, 20, 26, P.blue)
        c.poly([(x + 4, y + 29), (x + 7, y + 20), (x + 19, y + 20), (x + 22, y + 29)], P.ink)
        c.ellipse(x + 13, y + 13, 5, 6, P.skin)
        c.rect(x + 8, y + 6, 11, 4, P.greyLo)
        c.rect(x + 12, y + 20, 2, 7, P.red)
        c.line(x + 4, y + 10, x + 10, y + 4, P.snow2)
    }

    static func background(_ name: String) -> Canvas {
        if let c = cache[name] { return c }
        let c = Canvas(640, 360)
        switch name {
        case "home", "dark":
            c.rect(0, 0, 640, 360, P.wall)
            c.dither(0, 0, 640, 60, P.wall2, 9)
            c.dither(0, 60, 640, 40, P.wall2, 4)
            for yy in stride(from: 6, to: 190, by: 16) {
                for xx in stride(from: (yy / 16 % 2) * 12 + 4, to: 640, by: 24) {
                    c.set(xx, yy, P.brassLo)
                    c.set(xx - 1, yy + 1, P.brassLo)
                    c.set(xx + 1, yy + 1, P.brassLo)
                    c.set(xx, yy + 2, P.wall3)
                }
            }
            c.rect(0, 186, 640, 4, P.wood)
            c.rect(0, 190, 640, 170, P.wood3)
            for yy in stride(from: 196, to: 360, by: 12) {
                c.rect(0, yy, 640, 1, P.black)
                for xx in stride(from: hash(yy, 1) % 60, to: 640, by: 74) {
                    c.rect(xx, yy, 1, 12, P.black)
                }
            }
            // window
            c.bevel(28, 30, 98, 96, P.woodHi, P.brass, P.wood3)
            c.rect(34, 36, 86, 84, P.night)
            c.gradV(34, 36, 86, 84, [P.night, P.night2, P.night3])
            c.clip(34, 36, 86, 84)
            blocks(c, 32, 120, 96, 7, 26, 58, lit: name == "dark" ? 0 : 16)
            c.unclip()
            c.rect(75, 36, 4, 84, P.woodHi)
            c.rect(34, 74, 86, 3, P.woodHi)
            c.rect(24, 126, 106, 5, P.woodHi)
            c.rect(24, 130, 106, 1, P.wood3)
            c.poly([(18, 24), (52, 24), (34, 78), (30, 130), (18, 130)], P.redLo)
            c.poly([(102, 24), (138, 24), (138, 130), (124, 130), (120, 78)], P.redLo)
            c.rect(12, 21, 132, 3, P.brassLo)
            for q in 0..<4 {
                c.line(22 + q * 6, 26, 22 + q * 4, 128, P.wood3)
                c.line(134 - q * 6, 26, 134 - q * 3, 128, P.wood3)
            }
            // radiator
            for q in 0..<9 { c.bevel(42 + q * 8, 144, 7, 40, P.snow2, P.snow, P.greyLo) }
            // icon shelf and calendar
            c.rect(158, 62, 34, 3, P.wood)
            c.bevel(165, 40, 20, 22, P.brass, P.brassHi, P.brassLo)
            c.ellipse(175, 52, 4, 6, P.wood2)
            c.ellipse(175, 49, 2, 3, P.skin)
            c.rect(300, 40, 26, 32, P.paper)
            c.rect(300, 40, 26, 8, P.red)
            for a in 0..<5 { for b in 0..<4 { c.rect(303 + a * 5, 52 + b * 5, 2, 2, P.greyLo) } }
            // stove
            c.bevel(346, 112, 66, 78, P.cream, P.creamHi, P.creamLo)
            c.rect(352, 134, 54, 40, P.greyLo)
            c.rect(356, 138, 46, 30, P.ink)
            c.rect(352, 122, 54, 2, P.creamLo)
            for q in 0..<4 {
                c.disc(358 + q * 14, 127, 3, P.greyLo)
                c.set(358 + q * 14, 125, P.snow)
            }
            c.rect(346, 108, 66, 4, P.greyLo)
            c.bevel(360, 92, 30, 16, P.blue, P.snow2, P.night2)
            c.rect(357, 91, 36, 2, P.night2)
            c.rect(374, 88, 4, 3, P.ink)
            c.rect(390, 96, 8, 3, P.ink)
            c.rect(424, 60, 60, 130, P.wood2)
            c.rect(486, 20, 90, 170, P.wood)
            c.rect(492, 26, 78, 164, P.wood2)
            c.disc(500, 110, 3, P.brassHi)
            // table
            c.bevel(142, 138, 92, 6, P.woodHi, P.brass, P.wood3)
            c.rect(148, 144, 5, 60, P.wood)
            c.rect(222, 144, 5, 60, P.wood)
            c.rect(146, 144, 84, 5, P.wood2)
            c.poly([(160, 138), (212, 138), (206, 130), (166, 130)], P.wood2)
            c.ellipse(186, 130, 20, 6, P.paper3)
            c.ellipse(184, 128, 17, 5, P.paper2)
            for q in 0..<4 { c.line(172 + q * 8, 125, 176 + q * 8, 130, P.wood) }
            c.rect(150, 128, 9, 10, P.snow)
            c.rect(159, 131, 3, 4, P.snow2)
            if name == "home" {
                c.rect(196, 0, 1, 52, P.black)
                c.poly([(180, 62), (188, 52), (205, 52), (213, 62)], P.teal)
                c.rect(192, 62, 9, 4, P.creamHi)
                for y in 64..<200 {
                    let s = 14 + (y - 64) * 7 / 10
                    c.dither(196 - s, y, s * 2, 1, P.lamp, y < 90 ? 3 : 1)
                }
                ana(c, 268, 204, 13)
                c.spotlight(210, 120, 330, 210, 120)
            } else {
                c.rect(202, 126, 4, 12, P.creamHi)
                ana(c, 268, 204, 13)
                c.mul(0, 0, 640, 360, 170)
                c.spotlight(204, 128, 120, 100, 60)
                c.ellipse(204, 121, 2, 4, P.lamp)
                c.set(204, 122, P.creamHi)
            }
        case "cell":
            c.rect(0, 0, 640, 360, P.wall3)
            for yy in stride(from: 0, to: 230, by: 14) {
                c.rect(0, yy, 640, 1, P.ink)
                for xx in stride(from: (yy / 14 % 2) * 20, to: 640, by: 40) {
                    c.rect(xx, yy, 1, 14, P.ink)
                    if hash(xx, yy) % 4 == 0 { c.dither(xx + 1, yy + 1, 39, 13, P.wall2, 5) }
                }
            }
            c.rect(0, 206, 640, 154, P.ink)
            c.bevel(80, 26, 56, 30, P.greyLo, P.grey, P.black)
            c.rect(84, 30, 48, 22, P.night2)
            for q in 0..<5 { c.rect(90 + q * 9, 28, 3, 26, P.greyLo) }
            c.rect(480, 40, 70, 166, P.greyLo)
            c.frame(480, 40, 70, 166, P.black)
            c.rect(500, 62, 30, 6, P.black)
            for q in 0..<6 { c.disc(485, 50 + q * 30, 1, P.black) }
            c.rect(319, 0, 2, 30, P.black)
            c.poly([(296, 44), (310, 28), (330, 28), (344, 44)], P.teal)
            c.rect(312, 44, 17, 4, P.creamHi)
            for y in 48..<215 {
                let s = 18 + (y - 48) * 9 / 10
                c.dither(320 - s, y, s * 2, 1, P.wall, 5)
                c.dither(320 - s, y, s * 2, 1, P.lamp, y < 90 ? 3 : 1)
            }
            major(c, 320, 180, lit: true)
            c.poly([(186, 178), (454, 178), (482, 206), (158, 206)], P.wood)
            c.poly([(236, 178), (404, 178), (430, 206), (210, 206)], P.woodHi)
            c.rect(158, 206, 324, 26, P.wood2)
            c.poly([(290, 186), (336, 186), (340, 200), (284, 200)], P.paper)
            c.line(294, 190, 330, 190, P.paper3)
            c.line(292, 194, 326, 194, P.paper3)
            c.line(290, 197, 332, 197, P.paper3)
            c.rect(392, 180, 14, 5, P.greyLo)
            c.rect(400, 176, 8, 2, P.creamHi)
            c.rect(407, 176, 2, 2, P.redHi)
            c.rect(228, 176, 9, 14, P.snow2)
            c.rect(229, 182, 7, 7, P.blue)
            c.spotlight(320, 130, 300, 190, 70)
        case "office":
            c.rect(0, 0, 640, 360, rgb(0x5a4030))
            c.rect(0, 0, 640, 120, rgb(0x4b3527))
            for xx in stride(from: 0, to: 640, by: 32) { c.rect(xx, 0, 1, 200, P.wood3) }
            c.rect(0, 118, 640, 3, P.brassLo)
            c.rect(0, 200, 640, 160, P.redLo)
            for xx in stride(from: 8, to: 640, by: 20) {
                for yy in stride(from: 206, to: 360, by: 16) {
                    c.poly(
                        [(xx, yy + 5), (xx + 6, yy), (xx + 12, yy + 5), (xx + 6, yy + 10)], P.red)
                    c.set(xx + 6, yy + 5, P.brass)
                }
            }
            c.bevel(60, 30, 120, 170, P.wood2, P.woodHi, P.black)
            for s in 0..<5 {
                c.rect(66, 36 + s * 32, 108, 27, P.wood3)
                var bx = 68
                var i = 0
                while bx < 166 {
                    let bw = 4 + hash(s, i) % 5
                    let bh = 18 + hash(i, s) % 7
                    c.rect(
                        bx, 63 + s * 32 - bh, bw, bh,
                        [P.red, P.redLo, P.teal, P.brassLo, P.blue][hash(s * 7, i) % 5])
                    c.rect(bx, 66 + s * 32 - bh, bw, 1, P.brass)
                    bx += bw + 1
                    i += 1
                }
            }
            c.bevel(460, 24, 110, 130, P.redLo, P.red, P.black)
            c.gradV(478, 34, 74, 110, [P.night, P.night3])
            c.clip(478, 34, 74, 110)
            blocks(c, 478, 144, 76, 3, 20, 60, lit: 10)
            c.unclip()
            c.rect(514, 34, 2, 110, P.wood)
            c.big("", 0, 0, 1, P.red)
            portrait(c, 306, 24)
            major(c, 320, 186, lit: true)
            c.bevel(190, 184, 260, 44, P.woodHi, P.brass, P.wood3)
            c.rect(198, 194, 244, 28, P.wood)
            c.rect(350, 176, 14, 9, P.snow)
            c.rect(364, 178, 3, 4, P.snow2)
            c.dither(352, 164, 9, 11, P.snow2, 5)
            c.poly([(262, 180), (300, 180), (306, 186), (256, 186)], P.white)
            c.line(292, 178, 304, 182, P.ink)
            c.rect(404, 172, 24, 12, P.black)
            c.rect(400, 169, 32, 4, P.ink)
            c.spotlight(320, 120, 420, 260, 110)
        case "board":
            c.rect(0, 0, 640, 360, P.panel2)
            for r in 0..<9 {
                for q in 0..<26 {
                    let x = 14 + q * 24
                    let y = 14 + r * 24
                    c.disc(x, y, 6, P.brassLo)
                    c.disc(x, y, 4, P.brass)
                    c.disc(x, y, 2, P.black)
                }
            }
            for i in 0..<20 {
                var rp = Rope(Double(30 + i * 31), 250)
                let tx = Double(14 + (hash(i, 5) % 26) * 24)
                let ty = Double(14 + (hash(i, 9) % 8) * 24)
                for _ in 0..<160 { rp.step(Double(30 + i * 31), 262, tx, ty) }
                let k = i % 3
                rp.draw(
                    c, k == 0 ? P.red : k == 1 ? P.cream : P.teal, k == 0 ? P.redHi : P.creamHi,
                    k == 0 ? P.redLo : P.creamLo)
            }
            c.rect(0, 250, 640, 110, P.wood)
            c.spotlight(320, 150, 340, 230, 80)
        case "morning":
            c.gradV(0, 0, 640, 200, [P.night3, P.blue, rgb(0xb98a7a), rgb(0xe8b98a)])
            c.disc(470, 176, 20, P.creamHi)
            blocks(c, 0, 200, 260, 4, 40, 110, lit: 45, body: P.night3, edge: P.blue)
            blocks(c, 500, 200, 150, 9, 40, 100, lit: 45, body: P.night3, edge: P.blue)
            // wooden church
            c.poly([(320, 200), (320, 140), (356, 104), (392, 140), (392, 200)], P.wood3)
            c.poly([(312, 146), (356, 98), (400, 146), (392, 146), (356, 108), (320, 146)], P.snow)
            c.poly([(344, 112), (356, 34), (368, 112)], P.wood2)
            c.line(356, 34, 366, 110, P.snow2)
            c.rect(355, 24, 2, 11, P.brassHi)
            c.rect(352, 27, 8, 2, P.brassHi)
            c.rect(350, 170, 12, 30, P.lamp)
            c.rect(330, 152, 7, 10, P.lamp)
            c.rect(376, 152, 7, 10, P.lamp)
            c.rect(0, 198, 640, 162, P.snow)
            c.dither(0, 198, 640, 40, P.snow2, 6)
            for i in 0..<230 {
                let row = i / 46
                let x = (hash(i, 77) % 640)
                let y = 208 + row * 7 + hash(i, 5) % 4
                let col = [P.ink, P.wood3, P.night3, P.wall3, P.redLo, P.coat][hash(i, 8) % 6]
                c.ellipse(x, y + 8, 4, 8, col)
                c.disc(x, y - 2, 2, i % 5 == 0 ? P.skin : P.skin2)
                if i % 3 == 0 { c.rect(x - 3, y - 5, 6, 2, [P.redLo, P.teal, P.greyLo][i % 3]) }
                if i % 9 == 0 {
                    c.rect(x + 3, y - 6, 1, 8, P.skin2)
                    c.set(x + 3, y - 7, P.lamp)
                }
            }
            // the flag with the emblem cut out
            c.rect(210, 90, 2, 128, P.wood3)
            for y in 0..<34 {
                let o = Int(sin(Double(y) * 0.18) * 2)
                c.rect(212 + 0, 92 + y, 20 + o, 1, P.blue)
                c.rect(232 + o, 92 + y, 20, 1, P.lamp)
                c.rect(252 + o, 92 + y, 18, 1, P.red)
            }
            c.ellipse(242, 109, 8, 8, rgb(0xb98a7a))
            c.ditherEllipse(242, 109, 8, 8, P.blue, 7)
            for q in 0..<8 { c.set(234 + q * 2, 101 + hash(q, 3) % 3, P.brassLo) }
        default:  // title
            c.gradV(0, 0, 640, 280, [P.black, P.night, P.night2, P.night3])
            for i in 0..<70 { c.set(hash(i, 1) % 640, hash(i, 2) % 120, P.snow2) }
            blocks(c, -10, 292, 330, 12, 50, 120, lit: 4)
            blocks(c, 470, 292, 200, 21, 40, 100, lit: 4)
            // the exchange building
            c.rect(318, 168, 170, 130, P.wall2)
            c.rect(318, 168, 170, 3, P.snow)
            c.rect(318, 171, 170, 2, P.wall3)
            c.dither(318, 173, 170, 125, P.wall3, 5)
            for r in 0..<4 {
                for q in 0..<8 {
                    let x = 328 + q * 20
                    let y = 182 + r * 26
                    let on = r == 1 && (q == 5 || q == 6)
                    c.rect(x - 1, y - 1, 13, 17, P.wall3)
                    c.rect(x, y, 11, 15, on ? P.lamp : P.night)
                    c.rect(x + 5, y, 1, 15, P.wall3)
                    if on { c.dither(x, y + 9, 11, 6, P.brass, 8) }
                }
            }
            c.rect(434, 220, 4, 7, P.ink)
            c.disc(436, 218, 2, P.ink)  // you, in the lit window
            c.rect(384, 270, 30, 28, P.ink)
            c.rect(380, 266, 38, 4, P.snow)
            c.text("CENTRALA TELEFONICĂ NR. 3", 350, 175, .tiny, P.brassHi)
            c.rect(0, 292, 640, 68, P.snow2)
            c.rect(0, 291, 640, 3, P.snow)
            c.dither(0, 294, 640, 20, P.snow, 8)
            c.dither(0, 322, 640, 38, P.night3, 7)
            for (px, h) in [(8, 146), (276, 128), (560, 200)] {
                c.rect(px, 300 - h, 5, h + 6, P.wood3)
                c.rect(px + 4, 300 - h, 1, h, P.ink)
                for k in 0..<2 {
                    c.rect(px - 18, 306 - h + k * 12, 41, 3, P.wood3)
                    c.rect(px - 18, 305 - h + k * 12, 41, 1, P.snow)
                    for q in 0..<4 { c.rect(px - 16 + q * 12, 301 - h + k * 12, 2, 4, P.snow2) }
                }
            }
            let poles = [(-150, 150), (8, 146), (276, 128), (560, 200), (740, 180)]
            for i in 0..<4 {
                for k in 0..<4 {
                    let a = poles[i]
                    let b = poles[i + 1]
                    var last = (a.0 - 16 + k * 12, 301 - a.1)
                    for s in 1...20 {
                        let t = Double(s) / 20
                        let x = Int(Double(a.0) + Double(b.0 - a.0) * t) - 16 + k * 12
                        let y = Int(
                            Double(301 - a.1) + Double(a.1 - b.1) * t + sin(t * .pi)
                                * Double(20 + k * 3))
                        c.line(last.0, last.1, x, y, P.black)
                        last = (x, y)
                    }
                }
            }
        }
        cache[name] = c
        return c
    }
    /// Background plus moving parts.
    static func draw(_ c: Canvas, _ name: String, _ t: Double) {
        c.copy(background(name))
        switch name {
        case "home", "dark":
            snow(c, 34, 36, 40, 84, t, 14)
            snow(c, 80, 36, 40, 84, t + 9, 14)
            if name == "dark" {
                let f = Int(t * 9) % 4
                c.set(204, 116 - f % 2, P.lamp)
                c.set(204 + f % 2, 117, P.creamHi)
            }
        case "cell":
            for i in 0..<18 {
                let k = (t * 7 + Double(i * 5)).truncatingRemainder(dividingBy: 70)
                c.set(408 + Int(sin(k * 0.16 + Double(i)) * (2 + k * 0.08)), 175 - Int(k), P.grey)
            }
        case "title":
            snow(c, 0, 0, 640, 360, t, 200)
            if Int(t * 7) % 53 != 0 { c.rect(443, 209, 1, 4, P.lamp) }
            let b = Int(t * 1.2) % 2
            if b == 0 { c.rect(566, 98, 2, 2, P.redHi) }
        case "morning": snow(c, 0, 0, 640, 360, t, 90, wind: 3)
        default: break
        }
    }
}
