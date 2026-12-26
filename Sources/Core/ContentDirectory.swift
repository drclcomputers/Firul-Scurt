// Copyright (c) 2026 @drclcomputers. All rights reserved.
//
// This work is licensed under the terms of the MIT license.
// For a copy, see <https://opensource.org/licenses/MIT>.

struct Line {
    let n: Int
    var name: String
    var tag: String
}
enum Directory {
    static let rows = ["OFFICIAL", "WORK", "PRIVATE", "TOWN", "TRUNK"]
    static let english: [Line] = [
        Line(n: 11, name: "County Committee", tag: "COMMITTEE"),
        Line(n: 12, name: "Town Hall", tag: "TOWN HALL"),
        Line(n: 13, name: "Militia post", tag: "MILITIA"),
        Line(n: 14, name: "Inspectorate", tag: "INSPECT."),
        Line(n: 15, name: "Polyclinic", tag: "CLINIC"),
        Line(n: 16, name: "Maternity ward", tag: "MATERNITY"),
        Line(n: 17, name: "Fire brigade", tag: "FIRE"),
        Line(n: 18, name: "Railway station", tag: "STATION"),
        Line(n: 21, name: "Works: Director", tag: "DIRECTOR"),
        Line(n: 22, name: "Works: Boilers", tag: "BOILERS"),
        Line(n: 23, name: "Printing house", tag: "PRINTERS"),
        Line(n: 24, name: "Newspaper", tag: "NEWSPAPER"),
        Line(n: 25, name: "Lyceum No. 2", tag: "LYCEUM"),
        Line(n: 26, name: "Bakery", tag: "BAKERY"),
        Line(n: 27, name: "Alimentara No. 5", tag: "ALIMENT."),
        Line(n: 28, name: "Rest. Carpați", tag: "CARPAȚI"),
        Line(n: 31, name: "Harap, Emil", tag: "HARAP"),
        Line(n: 32, name: "Marcu, Stela, Dr.", tag: "DR.MARCU"),
        Line(n: 33, name: "Văcaru residence", tag: "VĂCARU"),
        Line(n: 34, name: "Pană residence", tag: "PANĂ"),
        Line(n: 35, name: "Fr. Iustin", tag: "FR.IUSTIN"),
        Line(n: 36, name: "Olaru, Veta", tag: "VETA"),
        Line(n: 37, name: "Ionescu family", tag: "IONESCU"),
        Line(n: 38, name: "Stan, Radu, Eng.", tag: "R. STAN"),
        Line(n: 41, name: "Dinu, seamstress", tag: "SEAMSTR."),
        Line(n: 42, name: "Block A4, hall", tag: "BLOCK A4"),
        Line(n: 43, name: "Block B2, hall", tag: "BLOCK B2"),
        Line(n: 44, name: "Student hostel", tag: "HOSTEL"),
        Line(n: 45, name: "Home for Elderly", tag: "ELDERLY"),
        Line(n: 46, name: "Repair co-op", tag: "REPAIRS"),
        Line(n: 47, name: "Cinema Patria", tag: "CINEMA"),
        Line(n: 48, name: "Army garrison", tag: "GARRISON"),
        Line(n: 51, name: "Bucharest", tag: "BUCHAREST"),
        Line(n: 52, name: "Timișoara", tag: "TIMIȘOARA"),
        Line(n: 53, name: "Cluj", tag: "CLUJ"), Line(n: 54, name: "Orșova", tag: "ORȘOVA"),
        Line(n: 55, name: "INTERNATIONAL", tag: "INTERNAT."),
        Line(n: 56, name: "Public, station", tag: "PUBL.STAT"),
        Line(n: 57, name: "Public, market", tag: "PUBL.MKT"),
        Line(n: 58, name: "Night pharmacy", tag: "PHARMACY"),
    ]
    private(set) static var lines: [Line] = english
    private(set) static var byN: [Int: Line] = Dictionary(
        uniqueKeysWithValues: english.map { ($0.n, $0) })
    static func build(_ tr: [String]?) {  // "name|TAG" for each line, in order
        lines = english
        if let t = tr {
            if t.count != lines.count {
                Loc.problems.append("directory: \(t.count) lines, needs \(lines.count)")
            }
            for (i, s) in t.enumerated() where i < lines.count {
                let p = s.components(separatedBy: "|")
                if p.count == 2 {
                    lines[i].name = p[0]
                    lines[i].tag = p[1]
                } else {
                    Loc.problems.append("directory: \(s)")
                }
            }
        }
        byN = Dictionary(uniqueKeysWithValues: lines.map { ($0.n, $0) })
    }
    static func name(_ n: Int) -> String { byN[n]?.name ?? L("the Exchange") }
}
