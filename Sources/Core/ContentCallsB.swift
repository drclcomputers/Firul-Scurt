// Copyright (c) 2026 @drclcomputers. All rights reserved.
//
// This work is licensed under the terms of the MIT license.
// For a copy, see <https://opensource.org/licenses/MIT>.

enum CallsB {
    static let text = #"""
        %night 9
        @n9_lidia 24>23
        ? The newspaper, Lidia Rusu. The printing house, please.
        A Vasile, the Rooster's been under our door again. Same paper, same purple ink.
        B Purple? That's not ours. We only have black and less black.
        A Who'd have purple ink?
        B Somebody who stamps tickets.
        @n9_tudor 47>58
        ? The Patria cinema. The pharmacy, please. My hands again.
        A Do you have anything that takes off stains? Purple ones.
        B Are you still printing the tickets by hand, Mr. Tudor?
        A Every last one. "Row four, seat nine." Eleven years of literature.
        B Try lemon.
        A What's your second suggestion?
        &
        @n9_priest 35>36 tap if=!veta_taken
        ? Father Iustin. Mrs. Olaru, please, on Mill Street.
        A The machine they're bringing for the church comes on Thursday.
        B Then we'll be in the church on Thursday.
        A!gather Tell the women. Candles, thick coats, and nobody goes home when they tell us to.
        B I'll bring the ones who can't walk. It's hard to move people who can't walk.
        = report +iustin_taken trust:-2 fav:1
        ~ report WOODEN CHURCH: AN OBSTACLE REMOVED | The parish priest is resting, at an address known to the authorities. The boulevard advances by eleven meters.
        = pass trust:1 +church_vigil
        = warn trust:1
        @n9_strike 22>42 tap
        ? Boiler shop, Munteanu. Block A4, the hall phone. I'm looking for my brother-in-law.
        A After what happened with the valve, the lads won't light number two boiler.
        B Won't, or can't?
        A!gather Won't. All of nightshift. Friday, at six, we sit down on the floor and we stay sitting. Tell the drivers.
        B They'll come with dogs, Ștefan.
        A The dogs are hungry too.
        = report +stefan_taken trust:-2 fav:1
        ~ report CALM AT THE WORKS | Rumours of a stoppage are false. The agitator has been moved to a different climate. Production stands at one hundred and sixteen percent.
        = pass trust:1 +strike
        = warn trust:1 +strike
        @n9_rooster 31>24 if=!prof_taken
        ? Harap. I'd like the newspaper, the night desk.
        A Miss Rusu, a language question. "Cocoșul" with a capital letter, or without?
        B Professor, that's a very unlucky word this week.
        A A former pupil of mine asked. A bad speller, always was. He'd put in two "s"-es if you let him.
        B What does he do now, your bad speller?
        A He sits in the dark and shows other people the light. Good night, Miss.
        &
        @n9_major 14>48
        ? Inspectorate, Major Dobre. The garrison. And you, colleague, will be taking a short break from hearing.
        A Colonel, how many men do you have who aren't from around here?
        B About two hundred. Why?
        A Men shoot better at people they haven't had soup with.
        B At which people, Major?
        A It's a theoretical soup.
        = pass +soup
        @n9_nurse 16>32 if=!marcu_taken
        ? The maternity. We need Dr. Marcu, at home, at once.
        A Doctor, bed two is yellow, and there's no glucose.
        B There's glucose at the Party Polyclinic.
        A They'll never give it to us.
        B They will if I say it's for the First Secretary's niece. Which bed is the niece in?
        A ...Bed two, Doctor.

        %night 10
        @n10_storm 18>12
        ? Railway station! The Town Hall! Is anybody there? Can you hear me? It's all snow here!
        A The 11:40 is stuck in the cutting past the bridge! Sixty people!
        B Is there heating in the carriages?
        A There are sixty people, that's the heating!
        B I'll wake the snow plough. Is there petrol in the snow plough?
        A You're asking ME?
        &
        @n10_couple 54>41 if=!couple_taken,!couple_split tap
        ? Trunk call from Orșova. An old woman. For number 41, the seamstress. Hurry, operator. The wind eats the line.
        A Is that the girl's mother? You're the neighbour? Listen, then.
        B I'm watering the plants. Who are you?
        A!flee Tell the mother that both the ducks got across. I saw a lamp from the other side. Two short, one long.
        B ...I'll water the plants. Oh, Lord. I'll water all of them.
        = pass trust:2 +couple_free
        = warn trust:2 +couple_free
        = report +mother_taken trust:-2
        ~ report ACCOMPLICES OF FUGITIVES IDENTIFIED | An aunt, a mother and a neighbour who waters plants are assisting with inquiries. The plants have been sealed.
        @n10_couple2 54>41 if=couple_split
        ? Trunk call from Orșova. A woman. Number 41, please. It's about the girl. Her Radu never came to the train.
        A She waited on the platform until the last one. Then she went alone.
        B Alone? In that water?
        A I saw a lamp from the other side. Two short, one long. It was one person.
        B And the boy?
        A Tell him she kept his trousers on. For the warmth.
        = pass +mihaela_free
        @n10_marcu 32>13 if=!marcu_taken tap
        ? Dr. Marcu, at home. I need the militia. No, nothing's happened. That's the point.
        A Sergeant, you've had a man outside my window for two days. He'll freeze.
        B What man, Doctor?
        A The one eating my neighbour's icicles. Tell him to come up and have some tea.
        B I can't tell him, Doctor. He isn't there.
        A Then the tea isn't there either. Second floor. The door's open.
        = pass +marcu_watched
        &
        @n10_vac 21>51 tap
        ? Văcaru, from the Works. Bucharest, the Ministry. Quickly, before the wires go.
        A Comrade Minister, we'll report a hundred and twenty percent for the year.
        B Văcaru, I've got a photograph here of your number two boiler. It's in the car park.
        A It's being aired, comrade Minister.
        B!slander Listen, Costică. Between us, nobody up there can count any more. The old man signs whatever has his picture on it.
        A I didn't hear that. The storm.
        = report +minister_reported fav:-2 sus:10
        ~ report WEATHER REPORT | There was no telephone call between our town and any Ministry on the night of the storm. Anyone who wrote it down is asked to unwrite it.
        = pass +minister_dirt
        @n10_kid 37>17
        ? It's Ionuț. The lamp's gone off and Mama isn't back from the queue. Can I have the firemen? I want one who can talk.
        A Are you a fireman?
        B I am. Is something burning?
        A No. It's dark.
        B Ah. That's the other thing we do. What can you see from the window?
        A Snow.
        B Count it for me, then. I'll wait here.
        = pass trust:1
        = refuse trust:-1
        &
        @n10_ana 43>0
        ? It's Ana. It's dark in the hall, I'm holding the wall. I had a pain. Then it went away.
        A The doctor said they're practice ones. She said the body rehearses.
        A I put my hand on the pipe and it was warm. I called to tell you that. The pipe was warm for about a minute.
        A I sang to it. I thought it might stay.
        = pass ana:2

        %night 11
        @n11_tim1 52>42 refuse
        ? This is Timișoara! Exchange, please, block A4 in Valea Rece! My sister's there! Please, I may not get another line!
        A!timis Florica! They're shooting! In front of the cathedral, at people with candles!
        B Who's shooting?
        A!timis Ours! It's ours! Tell everybody! Tell anybody!
        = connect +tim_heard trust:2 sus:8
        = report trust:-1
        &
        @n11_mil 13>14 tap
        ? The militia, Bâcu. Major Dobre, at the Inspectorate, please.
        A Comrade Major, people are asking me about, well. About over there.
        B Over where, Sergeant?
        A West. You know. The place with the tramlines.
        B I'm not aware of any west, Sergeant.
        A Understood. I'll tell them there isn't one.
        @n11_prof 31>47 tap if=!prof_taken,!tudor_taken
        ? Harap. The Patria, please. The projection room.
        A Tudor, turn on the kitchen set. The Munich station.
        B I've had it on since four.
        A!timis They said the name of the town out loud, Tudor. On the radio. Timișoara. They're out in the streets and they're not going home.
        B Then I'll be printing a lot of tickets tonight.
        = report +prof_taken +tudor_taken trust:-3 fav:1
        ~ report TWO RUMOUR-MONGERS SILENCED | The Patria cinema is closed for technical reasons. The technical reason is being questioned.
        = pass trust:2 +leaflets
        = warn trust:1 +leaflets
        &
        @n11_soldier 48>53 tap
        ? The garrison, it's Private Dumitru. Cluj, please, my mother. The officer thinks I'm in the latrine.
        A Mama, they've put us in the lorries, and out again, and in again.
        B Where are they sending you?
        A!timis Nobody says. The driver says Timișoara. He's been told to bring a hose, for the truck beds. Mama, why would we need a hose?
        B Listen to me. Aim at the sky, Dumitru. Nobody ever counted the sky.
        = report +dumitru_taken trust:-3
        ~ report SOLDIER HONOURED | Private D. has been reassigned from the garrison. His mother in Cluj need not write.
        = pass trust:1 +dumitru_sky
        = warn trust:1
        @n11_vac 33>18
        ? Madam Văcaru. The railway station. I'm in a hurry, and I'm in my fur coat, so you can imagine.
        A Two sleeping berths, first class. To the west.
        B There are no trains to the west tonight, madam. By order.
        A Then to the east.
        B Madam, you ARE the east.
        @n11_pharm 58>15
        ? The night pharmacy. The Polyclinic, please.
        A We've had an order from Bucharest. All the blood plasma's to be sent to the station.
        B All of it? For whom?
        A It doesn't say for whom. It says for "sportsmen".
        B How many sportsmen?
        A All of it, it says.
        @n11_ana 43>0
        ? It's Ana. I'm whispering. Mr. Costea's got his ear on the wall and Mrs. Popa's got hers on Mr. Costea.
        A Something's going on, isn't it? The whole block is quiet. The kind where people have stopped pretending to sleep.
        A You don't have to say. Just breathe. I'll know from the breathing.
        A ...All right. I'm going to pack the small bag tonight.
        = pass +bag_packed

        %night 12
        @n12_tim 51>52 refuse
        ? Bucharest operator. Colleague, give me Timișoara. My brother's a tram driver there. I'm not asking as an operator.
        A Is it ringing?
        B ...
        A It's ringing. Oh, thank God, it's ringing. Nobody's picking up, but it's ringing.
        = connect trust:1
        &
        @n12_marcu 32>58 tap if=!marcu_taken
        ? Dr. Marcu. The pharmacy, please.
        A They've told me to sign eleven death certificates. All "pneumonia".
        B There's a lot of it about.
        A!timis The certificates came from Timișoara, and pneumonia doesn't make holes. I'm not signing.
        B Doctor, please. They'll make a twelfth.
        = report +marcu_taken trust:-3 fav:2
        ~ report DOCTOR "INDISPOSED" | Dr. S. Marcu will not be seeing patients. Expectant mothers are advised to expect more carefully.
        = pass trust:2
        = refuse trust:1
        @n12_veta 36>46 if=!veta_taken tap
        ? It's Veta. My sister, dear, the deep one.
        A Lenuța, the bakery's closing on Thursday. Tell the whole family to come for bread.
        B All of them?
        A!gather All of them. In the square, at first light. And tell the baker's boys to ring the bell, if Father still has a rope.
        B What should they bring, madam?
        A Nothing. Tell them empty hands. I want everybody to see that they're empty.
        = report +veta_taken trust:-3 fav:2
        ~ report PENSIONER PLANNED DISORDER | She is seventy-four. Our officers advise the public not to be deceived by the slippers.
        = pass trust:2 +square
        = refuse trust:1
        @n12_wife 13>33
        ? Sergeant Bâcu. The Văcaru residence. It's a private matter. A public private matter.
        A Madam, there's a lorry outside your villa with a piano on it.
        B We're having it tuned.
        A At four in the morning, madam? In the direction of Yugoslavia?
        B It's a very specialised tuner.
        &
        @n12_colonel 48>11 tap
        ? The garrison. Colonel Neagu. First Secretary's cabinet.
        A I'm asking for the order in writing.
        B Which order, Colonel?
        A The one you just gave me by telephone.
        B The telephone is enough.
        A Then you'll excuse me. It's a very bad line.
        = pass +colonel_doubt
        @n12_major 14>0
        ? Dobre. Don't connect me. I'm calling YOU, colleague. Is my man still in the chair beside you?
        A Good. He doesn't like music, and he doesn't like coughing.
        A Eleven years I've listened to this town. Do you know what I've learned? They all think they're whispering.
        A Your wife was packing a bag last night. A small one. What a sensible woman. December's so unpredictable.
        A Finish the shift.
        @n12_strike 22>21 if=strike
        ? The boiler shop. The Director's office, please. No, I'll wait. We've all got time now.
        A Comrade Director, this is nightshift. We're sitting on the floor.
        B Who's speaking?
        A Everybody. We're taking turns with the receiver.
        B I'll have you all replaced by morning!
        A With whom, comrade Director? You sold them to the canal.
        = pass trust:1

        %night 13
        @n13_a 11>48
        ? County Committee. The garrison. The word is GRANITE.
        A Colonel, the square is to be empty tomorrow morning.
        B It's empty now.
        A It's to be kept empty.
        B With what?
        A You have two hundred men. Use your imagination.
        B It's my imagination that worries me, comrade.
        &
        @n13_doc 43>16 refuse
        ? It's Mrs. Popa! Block B2! It's Ana, she's having pains! The maternity! What password? I don't have a password, I've got a pregnant woman!
        A She's got pains every twenty minutes, is that soon?
        B It could be tonight, could be Friday. Keep her lying down, on the left side. Keep her warm.
        A With what?
        B With yourselves. All of you. Get in the bed with her.
        = connect ana:8 sus:4
        = refuse ana:-10
        @n13_station 56>31 refuse if=!prof_taken
        ? Friend! It's me, from the station! Professor Harap! The word? It's, uh... MARBLE. Something hard.
        A Professor! Tomorrow we need you in the front row! Bring your list of names!
        B You're the man from the broken telephone.
        A ...What broken telephone?
        @n13_tudor 47>24 if=!tudor_taken tap
        ? The Patria. The newspaper, please, Miss Rusu. The word's GRANITE. Don't ask me how I have it. Row four, seat nine.
        A Lidia, can you hold back page one?
        B What for? It's "Workers Greet the State of Emergency".
        A!print Leave it blank. Nothing else. Just the date, and white. Four thousand copies of white.
        B They'll shoot me for a blank page?
        A They'll have to explain what's on it.
        = report +tudor_taken trust:-3 fav:1
        ~ report ISSUE NO. 14 211 | This newspaper appears today with all its words.
        = pass +blank trust:2
        = warn +blank trust:1
        @n13_bacu 13>43
        ? Militia. Bâcu. Block B2, the hall phone. The word, the word... GRANITE. Personal, all right? My mother lives there.
        A Mama, don't go out tomorrow.
        B Everybody's going out tomorrow. We're going for bread.
        A There's no bread, Mama. It's not for bread.
        B Mihăiță, I've been going out for bread for ten years. I know when there's no bread.
        A I'll be standing there in uniform, Mama.
        B Then I'll bring you your scarf.
        = pass +bacu_mother
        &
        @n13_wait 57>15 refuse
        ? The market square, public phone. I need the Polyclinic, somebody's fallen on the ice. The word is, er, it's snowing? Please?
        A He's lying there. He's an old man. He slipped.
        B Is he breathing?
        A He's swearing.
        B Then he's breathing. Put a coat over him.
        = connect trust:1 sus:3
        @n13_major 14>51 tap
        ? Inspectorate, Dobre. Bucharest, my directorate. The word is GRANITE, as you know perfectly well, since I gave it to you.
        A I need instructions for tomorrow. In writing.
        B The telex isn't working, Major.
        A Then tell me who I'm speaking to.
        B ...
        A Hello? Who's giving the orders there tonight?
        B This is the cleaning lady, dear. They've all gone home.
        = pass +empty_office
        @n13_nelu 57>0
        ? Nelu. I know, I know. The word is GRANITE, my foot. Listen.
        A They asked me to take over your shift tomorrow. Someone "more settled", they said.
        A I told them I've got the flu. First time in eleven years I've said no to anything. I feel sick, so it's not even a lie.
        A So it's you tomorrow. Whatever comes over that board. I'd wear a warm coat.

        %night 14
        @f_ana 43>16
        ? It's me. It's happening. Not practice. Give me the maternity, my love. And don't you dare leave that chair till somebody's there to do it for you.
        A The pains are five minutes apart. I'm in block B2, second floor.
        B We've no ambulance. They took it. Can you walk?
        A I can shout.
        B Then shout, and we'll find you a sledge.
        = pass +labour_called
        = refuse ana:-20
        @f_order 14>48
        ? Dobre. The garrison. At once. It's an order for the Colonel, and you'll put it through, and you'll go down in the file as having done so.
        A Colonel, there are three hundred people coming down Mill Street. At first light I want them gone.
        B Gone home?
        A Gone.
        B Then you'd better say that slowly, Major. There's an operator on this line.
        A!last ...Fire. I said it. Clear the square, and fire.
        = connect +order_through
        = refuse +order_blocked trust:2
        = warn +order_blocked trust:1
        @f_stefan 22>57
        ? Munteanu's lot, from the boiler shop. Forty of us. Give us the phone in the market square. We want to know if we're the only idiots.
        A Hello? Who's there?
        B Everybody's here! There's an old woman with a pot of soup, and there's a priest!
        A Are they shooting?
        B Not yet. It's very strange. They're standing there and they look cold.
        A Then we're coming. Tell the soup.
        = connect +workers trust:1
        = refuse trust:-1
        @f_vac 33>18
        ? Văcaru. The Director. Former. The station, please. I'll give you my watch. It's a real one.
        A Is there any train at all? I'll go in the mail car.
        B Comrade Director, the drivers are asking who you were again.
        A I'm nobody! Tell them I'm nobody!
        B That's what it says on the ticket, then.
        = connect +vac_fled lei:60
        = refuse +vac_stuck
        @f_dumitru 57>53 if=!dumitru_taken
        ? It's Dumitru. Private Dumitru. Please. Cluj. I think it's now.
        A Mama, we're in the square. I'm on the public phone. There's a lady giving us soup.
        B Is she pointing anything at you?
        A A ladle.
        B Then you know what to do, Dumitru.
        A I've given her my helmet. She's put soup in it.
        = connect +soldiers trust:1
        @f_tim 52>47 if=!tudor_taken
        ? Timișoara calling! The city's free, do you hear? FREE! Who've you got that's loud? Have you got anybody loud?
        A Valea Rece? Who am I speaking to?
        B The cinema. I've got two loudspeakers, and four hundred seats.
        A!last Then point them out of the window and hold up the receiver. Here. Listen. That's the opera square.
        B ...That's people.
        A That's a hundred thousand people. Turn it up.
        = connect +loud trust:2
        = refuse trust:-1
        @f_tim2 52>24 if=tudor_taken
        ? Timișoara calling! The city's free, do you hear? FREE! Have you got a newspaper, colleague? Wake them up!
        A Is that the newspaper? Take this down! Timișoara is free!
        B I haven't written down anything true since 1974. Say it slowly, please.
        = connect +loud trust:2
        = refuse trust:-1
        @f_major 14>33
        ? Operator. This is... never mind who. A residence. The one with the piano. Văcaru.
        A Is there still room in the lorry?
        B Who's asking?
        A I've got the files. All of them. The whole town, eleven years. That ought to be worth a seat.
        B The lorry's gone, Major. The piano was heavier than you.
        = connect +major_seen
        = refuse +major_seen
        @f_veta 36>0 if=!veta_taken
        ? It's Veta, dear. No, I don't want my sister. There never was a sister. I want you.
        A Four weeks I've been ringing, and you never once asked why a cooperative that mends radios wants recipes.
        A Nineteen jars, my boy. All delivered. Some of them you heard. You've got a very good sort of deafness.
        A Your wife's on my sledge. We're at the bottom of the hill. She's cursing beautifully.
        A Now go on. There's one more call coming, and you're the only one who can take it.
        = pass +veta_sledge ana:15
        @f_doc 16>0
        ? The maternity. Is this the husband?
        A She's here. She got here. It's going the way it goes. We've got candles, and one lamp, and there's singing outside, I don't know who.
        A She says to tell you that you've got a warm office.
        A She says stay there till it's done.
        """#
}
