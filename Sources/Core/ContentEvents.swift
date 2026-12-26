// Copyright (c) 2026 @drclcomputers. All rights reserved.
//
// This work is licensed under the terms of the MIT license.
// For a copy, see <https://opensource.org/licenses/MIT>.

// #id night=N art=NAME if=flags
// text ...
// * choice | effects | what happens
enum Events {
    static let home = #"""
        #h1 night=1 art=home
        Ana has saved you half the bread and pretends that it's more than half. She wants to hear about the voices.
        "Is it like the radio?" she asks. "Is it like in a film?"
        * Tell her about the poster of aspirin | ana:3 | She laughs until she has to sit down. The baby objects.
        * Say you can't talk about it | sus:-3 | "Already?" she says. She folds the bread paper very small.
        #h2 night=2 art=home
        Mrs. Popa from next door comes in without knocking, which is how she knocks. She has a boiled egg wrapped in a handkerchief.
        "For the little one. My hen's not registered, so you never saw an egg."
        * Accept the egg | ana:5 +egg | Ana eats it with her eyes shut. It takes her ten minutes.
        * Give her 15 lei for it | lei:-15 ana:5 trust:1 +egg | Mrs. Popa takes the money, offended, and comes back with a second egg, furious.
        #h3 night=3 art=home if=!pana_taken
        Gogu Pană, the shopkeeper, is waiting on the stairs with a parcel that is trying not to look like a parcel.
        "You've got good ears, neighbour," he says. "Good ears need feeding." He knows. Of course he knows.
        * Take the meat | ana:9 sus:4 +pana_friend | Pork neck. The smell goes through the whole block, and the whole block goes quiet.
        * Buy it honestly, 35 lei | lei:-35 ana:9 trust:1 +pana_friend | "Honestly!" says Pană. He writes the word down, he likes it so much.
        * Send him away | sus:-2 | You hear him going down, one floor at a time, knocking nowhere.
        #h3b night=3 art=home if=pana_taken
        The Alimentara has a new manager. He's put the poster of a ham in the window, very well lit.
        Mrs. Pană is standing in front of it in her slippers. She looks at you, and says good evening, and goes on standing there.
        * Say good evening | ana:-2 | Ana watched from the window. She doesn't ask.
        * Slip 20 lei into her pocket | lei:-20 trust:1 | She finds it before you've reached the stairs. She doesn't turn round.
        #h4 night=4 art=home
        Ana can't sleep. She'd like to give the baby a name tonight, in case the electricity goes and she can't see it in her head any more.
        She has two lists. She's crossed out everyone who's on television.
        * "Ilinca, if it's a girl" | ana:4 +name_ilinca | "Ilinca," she says, and waits. "It kicked. That's a signature."
        * "Matei, if it's a boy" | ana:4 +name_matei | "Matei," she says, and waits. "It kicked. That's a signature."
        * "Let's not. It's bad luck" | ana:-3 | She folds both lists into the drawer with the ration cards.
        #h5 night=5 art=dark
        No light. No gas either. You sit in the kitchen in your coats. Under the bed there's a radio, and a man in Munich who reads the news as though it were news.
        "Only for a minute," says Ana. "With the blanket over it."
        * Listen, under the blanket | trust:1 sus:5 +radio | The voice comes and goes like a lighthouse. Berlin, Prague, Sofia. Ana counts them on your fingers.
        * Leave it off | sus:-2 | You lie in the dark and hear it anyway, through the wall, from Mr. Costea's.
        #h6 night=6 art=home
        Ana fainted on the stairs. Two women carried her up. One of them left a jar on the table, and no name.
        It's quince jam. It is actually quince jam.
        * Give Ana the jam | ana:7 | She eats it from the jar, with her finger. "Who makes this in December?" she says.
        * Pour it down the sink | ana:-3 sus:-4 | Ana looks at the sink, and then at you, for quite a long time.
        #h7 night=7 art=home
        Boots at the door for Saint Nicholas, though it's not allowed. Ana has polished yours.
        There's an orange in one of them. Someone at the restaurant sells them for two packets of Kent each. Ana swears it wasn't her. You swear it wasn't you.
        * Split it with Ana | ana:7 | She keeps the peel on the radiator. For one evening the flat smells of another country.
        * Send it down to little Ionuț | trust:2 ana:2 +orange_given | His mother comes up to ask what it is, and whether you eat the outside.
        #h8 night=8 art=home if=ana_fever
        The fever's down, but the doctor's paper says ampicillin, and the pharmacy's paper says there isn't any.
        A man in the queue has a box. He wants 70 lei, or 2 packets of Kent.
        * Pay 70 lei | lei:-70 ana:14 | He counts it twice, and adds a lemon, out of guilt.
        * Pay with 2 Kent | kent:-2 ana:14 | He smells the packets first, like flowers.
        * Do without | ana:-8 | You sit up with a wet towel, and count between her breaths.
        #h8b night=8 art=home
        A quiet Sunday. Ana's feet are so cold that she's knitted something for them which is neither socks nor a jumper.
        * Rub her feet and invent a story about the sea | ana:4 | In the story the sea is warm. That's the whole plot.
        * Sleep. You've earned it | sus:-2 | You dream about needles, all of them shivering.
        #h9 night=9 art=office
        The Major sends his driver to fetch you. Not to the cellar, to the office with the carpet. There's coffee. Real coffee.
        "Ana should give birth in the Party hospital," he says. "There's hot water there. Sign here. It's a formality. You'd only write down what you hear on the staircase."
        * Sign | fav:3 trust:-2 ana:6 sus:-20 +informer | The pen's very good. He lets you keep it.
        * "My handwriting's terrible, Comrade Major" | sus:10 trust:1 | He laughs, properly, for a long time. "So was the last man's," he says.
        #h10 night=10 art=home
        Snow up to the ground-floor windows. A stranger's asleep on the stairs between the second floor and the third, in summer shoes. He's eighteen at most, and he has an army belt on.
        * Bring him in. One night | trust:3 sus:8 ana:-2 +deserter | He eats standing up. In the morning he's gone, and he's washed the plate.
        * Leave him a blanket | trust:1 | In the morning the blanket's folded on your doormat.
        * Call the militia post | fav:1 lei:40 trust:-3 +boy_sold | They take him down gently. That's the worst part, how gently.
        #h11 night=11 art=dark
        All the block's asleep, and there's a strip of light under every door. The man in Munich has stopped reading. He's playing a recording. It's a crowd, and then it isn't a crowd.
        Ana has the small bag on her knees.
        * "We'll go to your mother's, in the country" | lei:-50 ana:-4 +country | You ask about the bus. There's no bus. They keep the money.
        * "We stay. We keep the door shut" | ana:3 | She unpacks one thing, the smallest hat, and holds on to it.
        * Go down to Mr. Costea's. They're all there | trust:2 sus:6 +costea | Eleven people round one radio. Nobody greets anybody. Somebody makes room for you.
        #h12 night=12 art=home
        The Major's man walks you home, without a word, all the way to the door. There he takes off his hat to Ana.
        "I've got one of those," he says, looking at her belly. "She's four." He seems surprised that he said it.
        * Ask what her name is | trust:1 sus:-5 | "Ana," he says. Then he goes, rather fast.
        * Shut the door | ana:1 | You hear him standing there. Then you hear him not standing there.
        #h13 night=13 art=home
        Ana's awake. Nobody in the whole town is asleep. She's sitting at the window, in your ugly coat.
        "Tomorrow, whatever they tell you to do in there," she says, "just do one thing that you'd tell this one about."
        * "I promise" | ana:4 trust:1 +promise | She holds out her little finger. You have to shake on it.
        * "I just want us to get through it" | ana:2 | "I know," she says. "That's also a thing you could tell."
        """#

    static let questions = #"""
        #q1 art=cell
        A room below the street. A lamp, a table, two chairs, one of which is warm. Major Dobre reads your file and turns the pages with a wet finger.
        "Things were said on your lines, and I had to hear them from my own people. Are you deaf, or tired?"
        * "Tired, Comrade Major. My wife's ill" | price:1 | "Then we'll make sure you have less to worry about. Money, for example."
        * "I didn't understand the joke" | pain:1 | He explains it to you. His assistant helps with the explaining.
        * "I was listening to a more important line" | clever:1 | He looks up. "Were you," he says, and writes it down, slowly. It might be true. He can't tell.
        #q2 art=cell
        "Let's talk about the coughing," says the Major. "My men say the Exchange has terrible air."
        He pours a glass of water, and puts it where you can't reach it.
        * "It's the dust. The curtains date from the monarchy" | clever:1 | "Mind that word," he says. But his mouth moves at one end.
        * Say nothing | pain:1 trust:1 | It's a long silence. You are the one who pays for it.
        * Offer him your cigarettes | kentall:1 price:1 | He takes them, all of them, and he takes the lighter too.
        #q3 art=cell
        "I'll make it easy," he says. "Give me somebody. Anybody. The file only needs a new page."
        He turns the lamp a little, the way you'd straighten a picture.
        * "The teacher. Harap. He writes" | name:prof fav:1 trust:-3 | He writes the name down. It takes three seconds. You hadn't known that it would be so short.
        * "The shopkeeper. Pană" | name:pana fav:1 trust:-2 | "Everybody gives me Pană," he sighs. "It's getting embarrassing."
        * "I only know numbers, Comrade Major" | pain:1 trust:2 | "Then count," he says.
        #q4 art=cell
        There's a different chair this time, a lower one. The Major is eating an apple. You watch the apple.
        "What does your wife say about the queues?"
        * "That they're long, and very orderly" | clever:1 | He cuts off a slice and holds it out to you on the knife. You're not sure whether you've won.
        * "Leave my wife out of it" | pain:2 trust:1 | He puts the apple down, to have both hands free.
        * "I'll pay for whatever I missed" | price:2 | "How modern," he says. He opens a drawer, so you know where to put it.
        #q5 art=cell
        "In your opinion," asks the Major, "is that board of yours a machine, or is it people?"
        The lamp hums. It's the same note as your exchange.
        * "A machine, Comrade Major" | clever:1 | "Good. Machines don't get tired of their job. They get replaced."
        * "People" | pain:1 trust:1 | "No," he says, patiently, and shows you the difference.
        * "It's whatever you need it to be" | fav:1 price:1 | "It needs to be cheaper," he says.
        #q6 art=cell
        He puts a tape on. It's your own voice. Good evening, Exchange. Good evening, Exchange. Good evening.
        "Listen to him," says the Major. "Doesn't he sound like somebody who's hiding something?"
        * "He sounds like he has a cold" | clever:1 | He plays it again. He nods, despite himself.
        * "He sounds like you've been recording him" | pain:2 trust:1 | "What an ear," he says. He means the one he's holding.
        * "He'll do better" | price:1 sus:-5 | "He'll begin by contributing," says the Major, "to the repair of this tape recorder."
        """#

    static let special = #"""
        #rooster art=cell
        Six in the morning. They haven't driven you home, they've driven you here, to the room below the street. The Major's holding a leaflet by one corner, as if it were a fish.
        "Purple ink. 'Cocossul', with two s-es. Whoever it is, he works at night, and he's got a machine that prints. Well? Who's the Rooster?"
        * "Harap, the teacher" | +prof_taken sus:8 fav:1 trust:-3 | They fetch him before lunch. There's a new leaflet on Thursday, all the same. The Major doesn't thank you.
        * "Lidia Rusu, from the newspaper" | +lidia_taken sus:8 trust:-2 | They find black ink and less black ink. They keep her for two days anyway, to be thorough.
        * "Tudor, from the cinema. The tickets" | +tudor_taken fav:3 sus:-20 lei:100 trust:-3 | "Eleven years of tickets," says the Major softly. He counts out a hundred lei on the board. It's the best-paid sentence of your life.
        * "I didn't recognise anyone, Comrade Major" | sus:16 trust:2 +rooster_safe | "Pity," he says. "I had such hopes for your ears."
        #fuse art=board
        The black telephone. It's Dobre. There's something burning on his end, paper by the sound of it.
        "Operator. There's a red lever behind your chair. Pull it, and the whole town goes dumb. Nobody calls anybody. Do that, and your file goes into the fire with mine. Nobody will ever know what you wrote to me."
        * Pull the lever | +pulled sus:-50 | Forty lamps go out, from left to right. It's very quiet. You've never heard this room without voices in it.
        * Hang up. Light every line at once | +allopen trust:3 | You plug in everything you've got. Forty lines, all talking at the same time. It sounds like a street.
        * "Bring me the file, Comrade Major. I want to read it" | +file trust:1 | A long silence. "You would, wouldn't you," he says. He leaves it on the steps, tied with string. It's thicker than you thought.
        """#

    // Endings are tested in this order.
    static let endings = #"""
        #e_dead title=THE COLD FLAT art=dark
        They took Ana to the county hospital on a Tuesday, in a bread van. You're allowed to telephone at four.
        At four the line's busy. You know better than anyone in this town what that means, and what it doesn't.
        She lives. The two of you will live. But the small hat stays in the drawer, and the revolution, when it comes, goes past under your window with singing, and you both listen to it through the glass.
        #e_arrest title=THE CANAL art=cell
        The fourth time, there's no table and no lamp. There's a lorry.
        In the new year a guard, who doesn't know any more whose guard he is, opens a gate and says that you can all go home. You walk for two days.
        Ana opens the door with a child on her arm who looks at you as one looks at a stranger, politely. You say: Good evening. Exchange. And the child laughs.
        #e_informer title=EMPLOYEE OF THE MONTH art=morning
        On 22 December, at about noon, a white helicopter lifts off from a roof in Bucharest. By the evening nobody had ever supported anybody.
        You kept the pen. In the spring Dobre calls, from an office with plants in it. He's in import-export now. He's always admired your ear.
        The child's healthy, the flat's warm. In the stairwell people say good evening and then stop talking till you've gone past. You hear every word of it.
        #e_file title=THE FILE art=morning
        On 22 December, at about noon, a white helicopter lifts off from a roof in Bucharest. The baby was born four hours earlier, by candlelight, with half the town singing outside.
        You read your file at the kitchen table. It's 214 pages. Mr. Costea wrote about you. Nelu wrote about you. Tanti Veta wrote, too, for eleven years: "The operator hears nothing. I would stake my life on it."
        You read that page to Ana, twice. Then you light the stove with the rest.
        #e_free title=THE OPEN LINE art=morning
        On 22 December, at about noon, a white helicopter lifts off from a roof in Bucharest. In Valea Rece nobody sees that, because everybody's in the square, with empty hands, and then with soup in them.
        The Colonel says the order never reached him. There was something wrong with the line.
        Ana comes home on a sledge with a bundle in your ugly coat. People you've never seen stop you in the street, and hear you say good morning, and go pale, and then embrace you. They know the voice.
        #e_blood title=THE ORDER WENT THROUGH art=board
        You put it through. It took a second and a half, a red plug and a cream plug.
        On 22 December, at about noon, a white helicopter lifts off from a roof in Bucharest, and it's all over. It had been over at first light too, when they fired in the square, only nobody had told Valea Rece.
        The child is born that morning. There are eleven candles at the bakery. Ana never asks who was on the board that night. She says: "You did what they told you." She says it kindly.
        #e_dark title=NOBODY HEARD ANYTHING art=dark
        You pulled the lever. All through that night, Valea Rece was as silent as a photograph, and each window thought it was the only one awake.
        On 22 December, at about noon, a white helicopter lifts off from a roof in Bucharest. You find out at five in the afternoon, from a man selling the news for a cigarette.
        Ana and the child are well. There's no file. There's nothing at all to say you were ever there. On some nights you lie awake and wait for somebody to ring you up about it.
        #e_through title=GETTING THROUGH art=morning
        On 22 December, at about noon, a white helicopter lifts off from a roof in Bucharest. You're asleep in the chair with the headphones on.
        You weren't a hero, and you weren't the other thing, or not more than most. You kept half the bread. You coughed, sometimes.
        Ana calls the Exchange that evening, from the maternity. "It's me," she says. "Say it again. Say how you say it." You can't, at first. Behind her somebody very small is complaining to the management.
        """#
}
