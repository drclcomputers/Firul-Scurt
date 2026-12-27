// Copyright (c) 2026 @drclcomputers. All rights reserved.
//
// This work is licensed under the terms of the MIT license.
// For a copy, see <https://opensource.org/licenses/MIT>.

struct NightInfo {
    var date: String  // printed date
    var head: String  // newspaper headline
    var lead: String
    var side: String  // second article title | body
    var brief: [String]  // Major's call
    var rule: String  // new directive ("" = none)
    let cords: Int
    let gap: Double  // seconds between arrivals
}
enum Nights {
    private(set) static var all: [NightInfo] = english
    /// Translation sections %1 to %14: date, headline, article, "title|second article", the Major's lines, the rule.
    static func build(_ tr: [String: [String]], _ l: Lang) {
        all = english
        guard l != .en else { return }
        for i in all.indices {
            let t = tr["%\(i + 1)"] ?? []
            let n = all[i].brief.count
            guard t.count == 5 + n else {
                Loc.problems.append("%\(i + 1): \(t.count) lines, needs \(5 + n)")
                continue
            }
            all[i].date = t[0]
            all[i].head = t[1]
            all[i].lead = t[2]
            all[i].side = t[3]
            all[i].brief = Array(t[4..<(4 + n)])
            all[i].rule = t[4 + n]
        }
    }
    static let english: [NightInfo] = [
        NightInfo(
            date: "Monday, 20 November 1989",
            head: "CONGRESS OPENS IN AN ATMOSPHERE OF VIBRANT ENTHUSIASM",
            lead:
                "Delegates applauded for forty-one minutes. Applause was then paused so that the opening remarks could be made, and applauded.",
            side:
                "NIGHT OPERATOR SOUGHT|Telephone Exchange No. 3, Valea Rece. Must have clear diction, steady hands and a healthy file. Heated premises.",
            brief: [
                "You're the new night operator. I'm Major Dobre. I'm the reason the building is heated.",
                "Tonight you only connect people. Answer, listen to who they want, put them through. A child could do it. The last man had eleven years to learn, and look at him.",
                "You can't listen to everybody at once. Nobody can. Choose the calls that matter. And if you ever want to report something, send me a small note. There's a button for it: Send slip.",
                "Tomorrow or the day after I'll ask you for something small. Good night.",
            ],
            rule: "Connect every caller to the line they ask for. Be polite. Do not chat.",
            cords: 3, gap: 12),
        NightInfo(
            date: "Wednesday, 22 November 1989",
            head: "HARVEST BREAKS ALL RECORDS, INCLUDING LAST YEAR'S BROKEN RECORD",
            lead:
                "Sixty million tonnes of grain were gathered. Citizens who have noticed no bread are reminded that bread is a form of impatience.",
            side:
                "ON HUMOUR|There is good humour, which unites, and hostile humour, which is told by telephone. The second kind has an audience it does not expect.",
            brief: [
                "Dobre. You did well. Nobody complained, or nobody was put through to complain.",
                "Here's the small thing. Flip the switch under a cord and you can listen in. If somebody insults the Party or the Leader, click the words, then send me the slip.",
                "Click the right words. I dislike wasting a car.",
            ],
            rule:
                "SLANDER: insults to the Party, its leadership or its achievements are to be reported.",
            cords: 3, gap: 11),
        NightInfo(
            date: "Friday, 24 November 1989",
            head: "LEADER RE-ELECTED UNANIMOUSLY. RECOUNT CONFIRMS: MORE THAN UNANIMOUSLY",
            lead:
                "The hall rose to its feet sixty-seven times. Two delegates are recovering from their knees.",
            side:
                "RATIONAL EATING|Scientists confirm that an adult needs fewer calories than he imagines. Hunger is often thirst. Thirst is often habit.",
            brief: [
                "Meat is vanishing from the shops. Meat does not walk. Somebody is carrying it out the back.",
                "Anyone who sells what isn't his, for lei, for Kent or for a favour, I want his voice.",
                "You've a pregnant wife, haven't you? She'd be entitled to that meat, if you think about it.",
            ],
            rule: "SPECULATION: selling or bartering goods outside the shops is to be reported.",
            cords: 3, gap: 11),
        NightInfo(
            date: "Tuesday, 28 November 1989", head: "NEIGHBOURING COUNTRIES EXPERIENCE WEATHER",
            lead:
                "Certain events in Berlin and Prague are of a seasonal character. Our own climate is stable and will remain so.",
            side:
                "PERMITS|International calls require a permit. Permits are issued at the permit office, to holders of a permit to enter the permit office.",
            brief: [
                "Foreign lines. From tonight nobody gets number 55 without a permit on your list. If the number's not on the list, pull the plug.",
                "And the Danube. Every winter some idiots think it's narrower than it is. If you hear anyone planning to cross, I want to hear it too.",
                "My people sometimes join you on the line, for company. You won't notice.",
            ],
            rule:
                "FOREIGN CALLS (55): connect only with a permit on tonight's list.  FLIGHT: plans to cross the border are to be reported.",
            cords: 3, gap: 11),
        NightInfo(
            date: "Friday, 1 December 1989",
            head: "ELECTRICITY SAVED IN RECORD QUANTITIES THANKS TO DARKNESS",
            lead:
                "Programmed interruptions will take place this evening for the comfort of the population. Bulbs above 40 watts are to be handed in.",
            side:
                "RAILWAY NOTICE|The public telephone at the station (56) is out of order until 15 December and cannot be used by anybody.",
            brief: [
                "Somebody is typing filth and leaving it in the bread queue. Every typewriter in the county is registered with us. We have samples. We have a drawer full of the letter 'e'.",
                "So: unregistered typewriters, leaflets, carbon paper. Send me the words.",
                "The lights will go tonight. They go for everyone. Keep working. The lamps run on batteries.",
            ],
            rule: "PRINTING: undeclared typewriters and leaflets are to be reported.", cords: 4,
            gap: 10),
        NightInfo(
            date: "Monday, 4 December 1989", head: "WORKERS SPONTANEOUSLY OFFER TO WORK SUNDAY",
            lead:
                "The offer was accepted before it was made. A new slogan will be unveiled on the bridge: THE FUTURE IS BRIGHT.",
            side:
                "RECIPE OF THE WEEK|Festive cake without eggs, butter, sugar or flour. Take a clean plate.",
            brief: [
                "We've caught a boy near Orșova. He was very chatty by the third day. They use kitchen words.",
                "'Quince jam', in jars. 'Ripe walnuts', in sacks. Each one's a deserter or a runaway, being passed from pantry to pantry.",
                "If you hear those words, it isn't dessert.",
            ],
            rule:
                "CODE WORDS: 'quince jam' and 'ripe walnuts' mean fugitives. Report whoever says them.",
            cords: 4, gap: 10),
        NightInfo(
            date: "Wednesday, 6 December 1989", head: "FATHER FROST CONFIRMED FOR 30 DECEMBER",
            lead:
                "Rumours of an earlier, bearded figure associated with 6 December are without foundation. Boots left at doors will be collected.",
            side:
                "FEWER ENEMIES THAN EVER|The county has asked each institution to help keep up the pace at which their number is falling.",
            brief: [
                "Accounting came to see me. The Exchange is behind. Other exchanges find two, three a week.",
                "So tonight there's a target. One name before morning. At least one.",
                "If nobody says anything wrong, then somebody said something you didn't understand. Think about it.",
            ],
            rule: "QUOTA TONIGHT: at least 1 report slip must be sent.", cords: 4, gap: 10),
        NightInfo(
            date: "Saturday, 9 December 1989", head: "CITIZENS THANKED FOR GOING TO BED EARLY",
            lead:
                "A well-rested people is a quiet people. Private conversation after midnight has been shown to cause fatigue.",
            side:
                "TELEPHONES|The public telephone at the station remains out of order. Persons claiming to be calling from it are mistaken.",
            brief: [
                "A curfew on the wires. After midnight, the private lines, the thirties and the forties, can reach the official lines, and the pharmacy. Nobody else.",
                "No exceptions for love, chess or insomnia. Look at your clock before you plug anything in.",
                "How's Ana? Seven months? Eight? Mine was an easy birth. Of course, there was heating then.",
            ],
            rule:
                "CURFEW: after 00:00, lines 31-48 may be connected only to lines 11-18 or the pharmacy (58).",
            cords: 4, gap: 10),
        NightInfo(
            date: "Tuesday, 12 December 1989", head: "HOSTILE POULTRY",
            lead:
                "Leaflets with a childish drawing of a rooster have been found in several stairwells. The population has handed them in with disgust, some of them twice.",
            side:
                "WORKS EXCEEDS ITSELF|The Chemical Works announces 116%. Number two boiler has been released for other duties.",
            brief: [
                "They call him the Rooster. Cocoșul. He's called you too, probably. They all call you.",
                "By the morning I want a name. Listen to everyone. Purple ink, bad spelling, whatever you can find. You'll tell me when the shift is over.",
                "And there's talk at the Works about sitting down. Gatherings of any kind, I want them.",
            ],
            rule:
                "ASSEMBLY: strikes and gatherings are to be reported.  Find out who THE ROOSTER is.",
            cords: 4, gap: 10),
        NightInfo(
            date: "Thursday, 14 December 1989", head: "SNOW FALLS IN ACCORDANCE WITH THE PLAN",
            lead: "Four trains are resting between stations. Passengers report a warm atmosphere.",
            side:
                "INSPECTION AT THE EXCHANGE|Unauthorised pencil marks were found on the switchboard at Exchange No. 3 and have been cleaned with great care.",
            brief: [
                "Snow's pulling the wires down. You'll hear half of it. Report the half you hear.",
                "My inspector tells me that you'd written names on the board. In pencil. We've cleaned that off for you. You should know your town by heart.",
                "I do.",
            ],
            rule: "STORM: lines are bad and speech will drop out. This is not an excuse.", cords: 4,
            gap: 9),
        NightInfo(
            date: "Sunday, 17 December 1989", head: "NOTHING HAS HAPPENED IN TIMIȘOARA",
            lead:
                "Citizens who have asked what has not happened there are advised that it is not happening for the second day.",
            side:
                "SPORT|All matches in the west of the country are postponed for technical reasons. The tram lines are also postponed.",
            brief: [
                "I'll be short. Line 52. Nobody goes out, nobody comes in. If Timișoara calls, you pull the plug, and you've heard wind.",
                "Anyone who says the word out loud goes on a slip. I don't care if he's a geography teacher.",
                "Don't ask me anything tonight.",
            ],
            rule:
                "LINE 52 IS CLOSED: refuse all calls to or from Timișoara. Report anyone who names the city.",
            cords: 4, gap: 9),
        NightInfo(
            date: "Tuesday, 19 December 1989", head: "HOOLIGANS",
            lead:
                "A handful of hooligans, paid in foreign currency, has been condemned by the entire people, who will be told by whom at a later date.",
            side:
                "CHRISTMAS TREES|Pine trees for the New Year may not be carried in groups of more than three persons.",
            brief: [
                "Tonight there'll be a man in the chair beside you. He won't introduce himself.",
                "He's there for your protection. If you've developed a cough, I'd see to it before he arrives.",
                "Line 52 stays closed. Everything else stays forbidden.",
            ],
            rule:
                "AN INSPECTOR SITS BESIDE YOU. You cannot cough tonight. You can still pull a plug.",
            cords: 4, gap: 9),
        NightInfo(
            date: "Wednesday, 20 December 1989", head: "STATE OF EMERGENCY GREETED WITH JOY",
            lead:
                "Groups of more than five persons are dissolved. Families of six are asked to use their judgement.",
            side:
                "FROM THE EDITOR|This newspaper has nothing to add. This newspaper would like it noticed that it has nothing to add.",
            brief: [
                "Password tonight is GRANITE. If they don't have it, they don't have a telephone. I don't care who's on fire.",
                "Twenty-five years I've... no. Never mind.",
                "Have you noticed that nobody's rung me from Bucharest today? Have they rung you?",
            ],
            rule: "PASSWORD: connect only callers who say GRANITE. Refuse everybody else.",
            cords: 4, gap: 8),
        NightInfo(
            date: "Thursday, 21 December 1989", head: "",
            lead: "", side: "|",
            brief: [
                "You heard the rally. Everybody heard it. The broadcast went on four seconds too long.",
                "There won't be any slips tonight. The boys at the other end of the tube have gone home to change their clothes.",
                "Just connect who I tell you to connect, operator. Tonight what goes through that board is the only thing that's real.",
            ],
            rule: "There are no more directives.", cords: 4, gap: 9),
    ]
}
