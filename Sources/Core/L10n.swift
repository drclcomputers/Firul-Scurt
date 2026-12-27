// Copyright (c) 2026 @drclcomputers. All rights reserved.
//
// This work is licensed under the terms of the MIT license.
// For a copy, see <https://opensource.org/licenses/MIT>.

import Foundation

public enum Lang: String, CaseIterable, Codable, Sendable {
    case en, ro, ru, fr, de, es
    public var title: String {
        ["English", "Română", "Русский", "Français", "Deutsch", "Español"][
            Lang.allCases.firstIndex(of: self)!]
    }
    /// The translation file: see LangRO.swift for the format.
    var text: String {
        switch self {
        case .en: return ""
        case .ro: return LangRO.text
        case .ru: return LangRU.text
        case .fr: return LangFR.text
        case .de: return LangDE.text
        case .es: return LangES.text
        }
    }
    var quotes: (Character, Character)? {
        switch self {
        case .en: return nil
        case .ro: return ("„", "”")
        case .de: return ("„", "“")
        case .ru, .fr, .es: return ("«", "»")
        }
    }
    /// The player's system language, if the game speaks it.
    static var system: Lang {
        for p in Locale.preferredLanguages {
            if let l = Lang(rawValue: String(p.prefix(2)).lowercased()) { return l }
        }
        return .en
    }
}

/// Looks up an interface string by its English text. "%@" is replaced by the arguments in order.
func L(_ s: String, _ args: CustomStringConvertible...) -> String {
    var t = Loc.ui[s] ?? s
    for a in args { if let r = t.range(of: "%@") { t.replaceSubrange(r, with: a.description) } }
    return t
}

/// Words that only change with the alphabet.
var coin: String { Loc.lang == .ru ? "лей" : "lei" }
var kentWord: String { Loc.lang == .ru ? "Кент" : "Kent" }

public enum Loc {
    public private(set) static var lang = Lang.en
    static var ui: [String: String] = [:]
    static var problems: [String] = []

    public static func set(_ l: Lang) {
        lang = l
        problems = []
        let tr = read(l)
        let en = english.split(separator: "\n").map(String.init)
        ui = [:]
        if l != .en {
            let u = tr["&ui"] ?? []
            if u.count != en.count {
                problems.append("ui: \(u.count) lines, English has \(en.count)")
            }
            for (a, b) in zip(en, u) {
                ui[a] = b
                if a.components(separatedBy: "%@").count != b.components(separatedBy: "%@").count {
                    problems.append("placeholders: \(b)")
                }
            }
        }
        Content.build(tr, l)
        Directory.build(l == .en ? nil : tr["&dir"])
        Nights.build(tr, l)
        Shift.backing = nil
        Art.cache = [:]
    }
    /// Section name -> lines. Sections start with & @ # or %.
    static func read(_ l: Lang) -> [String: [String]] {
        var out: [String: [String]] = [:]
        var key = ""
        for line in l.text.split(separator: "\n") {
            if let c = line.first, "&@#%".contains(c), !line.contains(" ") {
                key = String(line)
                if out[key] != nil { problems.append("twice: \(key)") }
                out[key] = []
                continue
            }
            out[key, default: []].append(smart(String(line), l))
        }
        return out
    }
    /// Straight quotes become the language's own.
    static func smart(_ s: String, _ l: Lang) -> String {
        guard let q = l.quotes else { return s }
        var open = false
        return String(
            s.map { c in
                if c == "\"" {
                    open.toggle()
                    return open ? q.0 : q.1
                }
                return c
            })
    }
    /// Is the end of this text inside a quotation? Then somebody is speaking.
    static func quoted(_ s: Substring) -> Bool {
        guard let q = lang.quotes else { return s.filter { $0 == "\"" }.count % 2 == 1 }
        return s.filter { $0 == q.0 }.count > s.filter { $0 == q.1 }.count
    }

    /// Every interface string, in the order the translation files use.
    static let english = #"""
        New shift
        Continue
        Quit
        Night-Shift Switchboard Operator. Valea Rece, Romania, 1989.
        Resume
        Sound: on
        Sound: off
        Scanlines: on
        Scanlines: off
        Leave the shift
        LINE ON HOLD
        Progress is saved at the start of each night.
        Workers of the county, unite!  50 bani
        (The page is white. All four thousand copies of it.)
        The baker has hung it in his window.
        GREAT RALLY IN BUCHAREST PROVES UNITY; ENTHUSIASM INTERRUPTS BROADCAST
        There was a noise in the square. The Leader raised his hand. The noise did not understand the hand. Patriotic music followed.
        WEATHER|Unusually mild for December. Citizens may wish to go outside.
        TELEVISION TONIGHT
        20:00  News.  20:20  Good news.
        Song and dance about steel.
        The Leader visits a hen farm.
        The hen farm thanks the Leader.
        A film. The end is missing.
        A test card, by candlelight.
        22:00  End of programme. Bulbs off.
        click
        UNITY
        UNITY?
        PHOTOGRAPH
        NOT AVAILABLE
        MAJOR DOBRE
        The black telephone.
        TONIGHT
        DIRECTIVE No. %@
        APPROVED
        click to go on
        click to start the shift
        SHIFT REPORT
        Your file: %@
        Purse: %@ lei, %@ Kent
        Go
        thin
        a few pages
        thick
        on the Major's desk
        well
        tired
        weak
        in danger
        "This is our fourth talk," says the Major, and he closes the file. It has to be tied shut, by now. "I don't enjoy repeating myself. Take his shoelaces."
        They bring you home at dawn. One eye has closed. Your hands won't stop shaking, and tomorrow they'll have to thread plugs into holes. Ana washes your face, and doesn't ask anything, very loudly.
        A contribution of %@ lei was made to the fund for public order. You weren't given a receipt.
        At four in the morning he gets bored of you. "Go home, operator," he says. "You talk well. It'll catch up with you."
        At the door he says: "There won't be another conversation. Only another one."
        Your file goes back in the drawer. The drawer stays open a little.
        HOME
        night %@ of 14
        Purse
        %@ packets
        Ana is %@
        Food
        Heating
        Medicine for Ana
        Rent, block B2
        Left over
        Sell 1 packet of Kent (+25)
        Sleep
        Unpaid rent goes into your file.
        Ana needs medicine.
        Ana will go hungry.
        It will be cold tonight.
        On the stairs, people stop talking when you pass. Nobody keeps Ana a place in the queue any more.
        Somebody's left potatoes at the door again. No note.
        Everything's paid for. Nobody's knocked.
        Ana holds a cold spoon against your eye. "Did they at least let you sit down?" she says.
        Ana hasn't got up today. She says the ceiling's quite interesting once you get to know it.
        Ana's hands are cold, and she's hiding them, so that you won't notice.
        Ana says good evening the way you say it at work, and laughs at herself.
        Ana's asleep in the chair with a ration card for a bookmark.
        Ana puts your hand on her belly. "Wait," she says. You both wait.
        Ana's been singing to the radiator again.
        Ana asks if anyone nice rang tonight.
        Ana's learned to knit from Mrs. Popa. It isn't clear what it is yet.
        Ana says it's got the hiccups. You listen. It's true.
        Ana has moved the cot next to the stove, then away from it, then back.
        You sent %@ slips up that tube. You used to know them as numbers. In the queue for bread, now that there's bread, you're learning the names.
        WHAT BECAME OF THEM
        Emil Harap came back in January, without his glasses. He asked for the thirty-one essays.
        Emil Harap published the poem about snow. Critics found it very obedient.
        Mihaela and Radu were let out in different months, from different towns. Neither has a telephone.
        Mihaela opened a tailor's in Linz. There's a pair of trousers in the window that isn't for sale.
        Mihaela and Radu live in Linz. They've a son who isn't allowed to swim.
        Gogu Pană never sold meat again. He sells telephones.
        Gogu Pană opened the first private butcher's in the county. He gives you neck, and never writes it down.
        Dr. Marcu's name was on the twelfth certificate. It said pneumonia.
        Dr. Marcu still cycles to work. The girl from bed nine is her assistant.
        Tanti Veta never came home. Nineteen families have a jar of quince jam on the shelf, unopened.
        Tanti Veta has no sister. At her name day there were nineteen guests, and nobody explained why.
        Private Dumitru's mother still lays two pairs of socks on the radiator.
        Private Dumitru got his helmet back, washed.
        The Patria cinema reopened in the spring. Nobody could work the projector.
        The boulevard was never finished. It stops at the place where the church was.
        Ionuț works for the telephone company. He says it's because of an old man with a deep voice, and an orange.
        The child was called %@, and talks all the time.
        %@ calls connected.  %@ slips sent.  %@ of them for nothing.  %@ coughs.
        Eight endings. This was one. Click to return to the title.
        Line %@ gave up waiting.
        You refused line %@.
        You cut line %@ off.
        The power's gone. The lamps run on batteries.
        The last call's done. Six o'clock.
        Wrong line: %@.
        %@, %@: "Wrong number, colleague."
        Refused: %@.
        Nobody's calling on line %@.
        The red plug first. It answers the call.
        Slip sent: %@.
        Slip sent. You hope it was the right line.
        (you weren't listening)
        (refused)
        (the line goes dead)
        (You cough.)
        ...Well. It's late. Good night.
        ...As I was saying, a lovely winter. Good night.
        ...The soup's boiling over. Good night.
        The password? Since when is there a password?
        The word is... GRAVEL? It was a stone.
        And the word, yes, I had it. GRANARY.
        I'm not allowed to say the word, am I?
        The word is GRANITE.
        GRANITE. Is that right?
        They told me to say GRANITE.
        no password
        no valid permit
        line 52 is closed
        curfew
        Slander
        Speculation
        Flight
        Printing
        Code words
        Assembly
        Rumour
        Order
        ONE FEWER | A subscriber on line %@ has been called in to discuss his way of speaking. The line is free for a new subscriber.
        REGRETTABLE EFFICIENCY | A person at number %@ was questioned for two days about nothing in particular, and thanked for his patience.
        Night rate
        Calls connected: %@
        Refused by the rules: %@
        Wrong numbers: %@
        Lost, cut or refused: %@
        Reports accepted: %@. The county thanks you
        Reports with no offence in them: %@
        Connected against orders. Line %@ to %@: %@
        Line %@: %@. We heard it. Your slip never came
        Quota: 1. Delivered: %@
        Night rate. Nobody signed for it
        Slips sent: 0. There's nobody to send them to
        Paid out
        Send slip (R)
        Cough (C)
        Sign the report
        06:00. The shift is over.
        Space: faster    Esc: hold
        FAST >>
        File: %@
        BROKEN
        WHO TO?
        RINGING
        WRONG
        TALKING
        FINISHED
        FREE
        LISTEN
        key %@
        REPORTED
        Put on your headphones.
        DIRECTORY
        DIRECTIVES
        the Exchange
        PERMITS FOR LINE 55:
        CODE WORDS:  quince jam,  ripe walnuts
        STILL IN FORCE, REPORT:
        insults to the Party or the Leader
        selling or bartering goods
        plans to cross the border
        typewriters, leaflets
        the code words above
        strikes, gatherings
        naming Timișoara
        They want a number. Drag the CREAM plug of pair %@ up to that jack.
        Green lamp: they've hung up. Click one of the plugs on the board to clear the pair.
        A lamp's lit. Pick up a RED plug and drop it on that jack to answer.
        This one only wants to talk to you. Let them.
        They're through. If another lamp lights, use another pair. Number by row and column: 25 is row 2, jack 5.
        Heard an insult? Click the words on the transcript, then "Send slip". Or don't. Click LISTEN under a pair to switch between calls.
        To refuse a call, pull its red plug out and let go. The permit list is under DIRECTIVES.
        The needles are above the LISTEN switches. In the red: somebody else is on the line.
        The Major wants one slip before morning. Any line will do. He won't check until tomorrow.
        Midnight. From now on, the thirties and forties reach only the teens, and 58.
        Who's the Rooster? Listen for purple ink, bad spelling, night work.
        OFFICIAL
        WORK
        PRIVATE
        TOWN
        TRUNK
        The next day
        Two days later
        Three days later
        Four days later
        Continue - %@% complete
        Endings: %@/%@
        ENDINGS
        Not found yet
        Click anywhere to go back.
        Somebody's waiting for you at home, in the cold. Forget about her.
        The Major doesn't stay annoyed for ever. Find out what he does the fourth time.
        A good pen, given as a present, gets paid for later.
        On the last night, ask for something to read.
        Few slips, many friends. And a certain order never arrives.
        At first light, do exactly as you're told.
        There's a lever behind your chair. Have you never wondered what it's for?
        Don't stand out. Not for good, not for bad. Just hold on.
        Voices: everything
        Voices: a few syllables
        Voices: none
        The lamps in row %@ have burnt out. Watch for a number plate that rattles.
        Somebody's changed the lamps in row %@.
        Crossed lines. For a while you'll hear bits of the other calls too.
        The heating's gone and the board's freezing over. Wipe it with the mouse.
        """#
}
