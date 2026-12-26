// Copyright (c) 2026 @drclcomputers. All rights reserved.
//
// This work is licensed under the terms of the MIT license.
// For a copy, see <https://opensource.org/licenses/MIT>.

// Call script format
//   %night N            start of a night, calls arrive in this order
//   &                   a slot filled with an unused "ambient" call
//   @id from>to flags   tap = a third party is listening, refuse = must not be connected,
//                       if=a,!b = conditions on story flags, to 0 = the caller wants the operator
//   ? ask   A/B line    A!category = an offence, if that category is in force
//   = trigger effects   ~ trigger HEADLINE | body   (printed in the next newspaper)
enum CallsA {
    static let text = #"""
        %night 1
        @n1_docs 15>58
        ? Good evening, Exchange. Polyclinic here. Number 58, please.
        A Night pharmacy? It's the Polyclinic. Have you any aspirin?
        B We have a poster about aspirin.
        A And the aspirin?
        B The poster says it is plentiful.
        A ...I'll send someone to look at the poster.
        @n1_nelu 57>0
        ? Hey, new voice! It's Nelu, from the day shift. No, don't connect me. I'm calling you.
        A Just checking you didn't plug yourself in. How's the chair? I warmed it for eleven years.
        A Listen. The red plug answers, the cream plug connects. When the green lamp dies, pull them out.
        A And the third thing: nobody on this board is boring. Not after ten o'clock.
        A Kiss Ana for me. December, isn't it? You'll want to save up. Good night, colleague.
        @n1_veta 36>46
        ? Hello, dear? This is Tanti Veta, from Mill Street. I want my sister, at 46.
        A Lenuța, is that you?
        B This is the repair cooperative, madam. We repair radios.
        A Your voice has got very deep. Are you eating?
        B Madam, this is number forty-six.
        A Then I'll be quick. For the cabbage rolls: two hundred of rice, and let it rest until Thursday.
        B ...Until Thursday. Thank you, madam.
        @n1_vac 21>33
        ? Director Văcaru, from the Works. My home. That's 33, if they haven't told you who I am.
        A Put the wine out. The delegation liked the figures.
        B Which figures?
        A The ones I gave them. A hundred and twelve percent.
        B Of what, dear?
        A Of the plan! Nobody asks of what. Is there ham?
        B There is always ham, Costică. That's what worries me.
        &
        @n1_prof 31>25
        ? Emil Harap, I teach at the lyceum. Would you give me 25? The caretaker should still be there.
        A Mr. Ilie, I left my satchel in the staff room. Brown, one buckle.
        B It's here, Professor. Heavy as a goose. What do you keep in it?
        A Homework. Thirty-one essays on "Why I Love My Factory".
        B Any good ones?
        A One girl wrote that she loves it because her father comes home from it. I gave her ten out of ten.
        &
        @n1_ana 43>0
        ? It's me. Don't be angry, I'm in the hall by the block telephone.
        A I only wanted to hear how you say it. "Exchange, good evening." Say it again.
        A You sound like a man with a warm office. The baby kicked when I dialled.
        A The radiators are off again. I've put on your coat, the ugly one. It's the warmest thing you own.
        A Come home in one piece. I'll keep half the bread.
        = pass ana:2

        %night 2
        @n2_mil 13>28
        ? Militia post. Sergeant Bâcu. Put me on to the restaurant, the Carpați.
        A Is the table by the stove free?
        B For you, Sergeant, the stove is free.
        A And the schnitzel?
        B The schnitzel is a matter of definition.
        A Is it meat?
        B It has been near meat, comrade Sergeant.
        &
        @n2_joke 42>44
        ? Hello, it's Sandu from block A4. Give me the student hostel, my cousin's there.
        A Heard the new one? A man goes into a shop. "Don't you have any meat?"
        B "No, here we don't have any fish. The shop with no meat is across the road."
        A You've heard it!
        B Everybody has heard it. The shop assistant told it to me.
        A!slander Then here's one they haven't heard. Why does the Leader never go to the seaside? The tide comes in and won't stand up for him.
        B Sandu, for God's sake, this is a telephone.
        = report +sandu_taken trust:-1
        ~ report STUDENT'S COUSIN CORRECTED | Alexandru S., 24, of block A4, has been invited to reflect on the difference between humour and hostility. He will reflect for eighteen months.
        = pass trust:1
        @n2_prof 31>47
        ? Good evening, Harap here. The Patria cinema, please, the projection room.
        A Tudor! What are you showing on Friday?
        B The same as last Friday. The tractor film.
        A Does the girl still marry the tractor driver?
        B I cut that reel. Now she just looks at him for eleven minutes. People cry.
        A You are the last artist in this town. Same chess, same evening?
        B Bring your own light bulb.
        &
        @n2_boiler 22>21 tap
        ? Ștefan Munteanu, boiler shop, at the Works. I need the Director. In his office, not at home, he's hiding there.
        A Comrade Director, valve six is held on with wire. I've written it up three times.
        B Then stop writing, Munteanu. Paper is also a planned resource.
        A If it goes, it goes with nine men standing beside it.
        B It will not go before the Congress ends. That is an instruction.
        A To me or to the valve?
        B Good night, Munteanu.
        = pass +valve_known
        @n2_drunk 57>43 tap
        ? Public telephone, the market. Lemme have... block B2. The hall phone. My wife's on the second floor.
        A Lili? Lili, open the door when I come. I've been in the queue since noon.
        B You've been in the bar since noon.
        A!slander The bar WAS the queue! Fifteen years I've worked for these bandits, and that cobbler can't even give me a chicken!
        B Get off the phone. Get off it now.
        A!slander A cobbler, Lili! We're run by a cobbler and his wife the chemist who can't spell water!
        = report +lili_taken trust:-1
        ~ report ABSENTEE UNMASKED | A resident of block B2 who slandered the leadership from a public telephone will now contribute to the Danube Canal project. His neighbours are said to be relieved. His neighbours have been told so.
        @n2_veta 36>46
        ? It's Veta, dear, Mill Street. My sister, please. The one with the deep voice. The repair shop.
        A Lenuța? I tried it with the two hundred of rice.
        B And how was it, madam?
        A Too salty. Two of the rolls came apart in the pot.
        B I'm sorry to hear that. The others?
        A The others held. You tell that to the family.

        %night 3
        @n3_pana 27>28
        ? Alimentara number five, Pană speaking. The Carpați, please. The kitchen.
        A Tell the chef the delivery came. Feet and beaks.
        B All feet and beaks?
        A On the ticket, all feet and beaks.
        B!market And off the ticket?
        A!market Off the ticket, two pork legs and a neck. Forty a kilo, or Kent. Back door, before five.
        B You're a patriot, Gogu.
        = report +pana_taken fav:1
        ~ report SPECULATORS OUT OF OUR SHOPS! | Gh. Pană, shopkeeper, hid from the working people two pork legs and a neck. The shop will reopen under honest management as soon as there is something to sell in it.
        = pass +pana_owes trust:1
        &
        @n3_coffee 58>34 tap if=!pana_taken
        ? Night pharmacy. Give me Mr. Pană, at home. No, not the shop. Home.
        A Mr. Pană, the lady with the heart wants to know if you got any of the real coffee.
        B Real coffee? Miss, in this country there is only nechezol, and we're grateful.
        A She'd pay with the heart drops. The Swiss ones.
        B!market ...Two hundred grams. Wrap the drops in a newspaper. The front page, so nobody looks at it.
        = report +pana_taken +pharm_taken
        ~ report PHARMACY "HEART" SCANDAL | Swiss drops were bartered for coffee. The pharmacist has been relieved of her duties. The coffee has been confiscated and is being examined, one cup at a time.
        @n3_lidia 24>23 tap
        ? The newspaper, night desk. Lidia Rusu. Printing house, quickly, please, we've got a problem on page one.
        A Stop the plates! Line three. It says "the Leader was re-elected with unanimous VOICES".
        B That's right, isn't it? Unanimous.
        A You've set "NOISES".
        B Mother of God. How many are printed?
        A Tell me you can count to zero, Vasile.
        B Zero. I'm burning zero of them right now.
        = pass trust:1
        @n3_marcu 32>16
        ? Dr. Marcu, at home. The maternity ward, and please hurry.
        A The girl in bed nine. Is the militiaman still sitting by the door?
        B He's asleep, Doctor.
        A Then write that she fell on the stairs. Write it now. In ink.
        B She's nineteen, Doctor. She keeps asking if they'll take her to prison.
        A She fell on the stairs, Sister. I was there. I'll sign that I was there.
        = pass trust:1 +marcu_seen
        &
        @n3_kid 37>45
        ? Hello? Is this the telephone? I'm Ionuț, I'm six. I want my grandpa. He lives at the old people's home.
        A Grandpa, did you have teeth today?
        B Today I had them, yes. It was soup.
        A Mama says you can't come for Christmas because it's cancelled.
        B It isn't cancelled, little man. It's only... called something else.
        A What's it called?
        B Tuesday.
        @n3_love 38>41
        ? Radu Stan. I'm an engineer at the Works. The seamstress, please, Mihaela Dinu. It's about, ah, trousers.
        A It's about the trousers.
        B Radu, everybody knows it isn't about the trousers.
        A Then marry me and I'll stop ordering them. I have nine pairs.
        B And live where? With your mother, behind the curtain?
        A Somewhere with a river.
        B ...Don't say things like that. Come on Sunday. Bring the trousers.

        %night 4
        @n4_perm1 24>55
        ? Newspaper, night desk. An international line, to Sofia, the sister paper. Permit K-219.
        A Comrade from Sofia! Congratulations on your harvest.
        B Congratulations on YOUR harvest!
        A How was your harvest?
        B We were hoping you'd tell us.
        &
        @n4_perm2 38>55 refuse
        ? Radu Stan, from the Works. International, Vienna. Permit... K-291. They told me it was approved.
        A Hello, Vienna? Herr Doktor Lang? It's about the position we wrote about...
        B Yes, yes, Herr Stan! When can you come?
        A That's the difficult part.
        = connect +radu_vienna
        @n4_mih 41>54 tap
        ? Mihaela Dinu, on Willow Street. I need a trunk call, please. Orșova. My aunt.
        A Auntie, is the river high?
        B High and black, girl. Why d'you ask? In December only fools and ducks ask.
        A!flee There may be two people coming, Auntie. After the tenth. They swim well.
        B ...The patrol passes at two. Then nothing until ten past three. I only say it because the dog barks.
        A Thank you, Auntie. For the dog.
        = report +couple_taken trust:-2 fav:1
        ~ report BORDER VIOLATION PREVENTED | Two young people from our town, on whom the State had spent years of schooling, intended to repay it by swimming away. Vigilant organs met them on the platform.
        = warn trust:1 +couple_careful
        = pass +couple_noticed
        @n4_cous 42>55 refuse
        ? International, please. My cousin in Munich. A permit? Of course I have a permit. It's K-something. It's in my other coat.
        A Cousin! Did you send the parcel?
        B In October! With the coffee, the soap, the stockings!
        A We got the string.
        &
        @n4_nelu 57>0
        ? It's Nelu. Psst. Look down at the little needles, above your cords.
        A When a needle shivers, there's three on the line. You, them, and somebody from Major Dobre's floor.
        A If something ugly is said on a line like that, and you don't send the slip... they know you heard it.
        A You can cough. People hear a cough and remember where they live. But they'll hear you cough too.
        A I never told you this. I called about the chair.
        = pass +needle_told
        @n4_prof 31>36 tap
        ? Harap. Mrs. Veta Olaru, please, on Mill Street.
        A Dear lady, you wanted a poem for your name day.
        B I did, maestro. A short one. My eyes.
        A It's about winter. It says that the snow is very obedient, and very deep, and that nobody asked it.
        B That's lovely. Is it about snow?
        A Entirely about snow.
        B Then I'll learn it by heart. It's safer there.

        %night 5
        @n5_vac 21>12
        ? Director Văcaru. The Town Hall. The mayor's waiting for me.
        A Listen, for the Danish visit I need four hundred meters of green.
        B Green what?
        A Grass! Paint, turf, I don't care. And cows. The good-looking kind.
        B The cows from the last visit are still in Region Three.
        A Then have them brought by night. They're professionals.
        &
        @n5_station 56>31 tap
        ? Hello, brother. I'm at the station, at the public phone. Connect me with that teacher. Harap. I'm a friend.
        A Professor! You don't know me. I've read what you write. We're many.
        B I write homework corrections. Who is this?
        A!slander Somebody who hates the old tyrant as much as you do! Say the word and we'll put an end to him!
        B Sir, it's late, and I've no idea what you're talking about.
        A!slander Come on, say it! Death to the tyrant! Say it with me!
        = report +provo1 fav:1 lei:15
        = pass sus:6
        = warn sus:6
        @n5_type 31>46 tap
        ? Good evening, it's Harap. The repair cooperative, please.
        A You repair typewriters as well, don't you? The letter "e" drops below the line.
        B Is it a registered machine, Professor?
        A!print It is... a machine that never had the pleasure of being introduced to the militia.
        B Bring it wrapped as a cake. Wednesday.
        = report +prof_taken trust:-2 fav:1
        ~ report TEACHER HID UNDECLARED TYPEWRITER | Emil H., teacher of literature, kept an unregistered writing machine under his bed. His pupils will be given a replacement teacher, and a replacement literature.
        = warn trust:2 +prof_safe
        = pass trust:1
        @n5_steaua 43>17
        ? Fire brigade! Quick! Block B2, there's smoke on the stairs!
        A Block B2, third floor! Mr. Costea is heating his flat with the gas oven and a brick!
        B Is there a flame?
        A There's Mr. Costea, he won't leave the oven! He says it's the first time he's been warm since October!
        B Open the windows, all of them. We're coming. Tell him he can bring the brick.
        = done +oven
        = refuse ana:-8
        @n5_marcu 32>58 if=marcu_seen
        ? Dr. Marcu. The night pharmacy.
        A I need ampoules. Ergometrine. Six.
        B Doctor, I have to write a name against each one.
        A Write mine.
        B Six times?
        A I'm a sick woman.
        B ...I'll write that the box was broken in transport. Come round the back.
        = pass trust:1
        &
        @n5_radu 38>41 if=!couple_taken
        ? Radu Stan. The seamstress. Yes, trousers. Yes, again.
        A I've been swimming at the pool. An hour every day.
        B The pool's not heated.
        A That's why I go.
        B My aunt says the ducks are leaving. She says after the tenth it'll be quiet.
        A Then I'll need the thick trousers.
        @n5_veta 36>46
        ? Veta, from Mill Street. The shop with the radios, dear, that my sister works at.
        A Lenuța, I'm making jam now. Quince.
        B So late in the year?
        A The best ones hang on till the frost. I've four jars. They need to go to the country.
        B The bread van goes on Monday.
        A Not next to the bread. They sweat.

        %night 6
        @n6_quince 36>46 tap
        ? It's Veta, dear. My sister, at the repair shop. I've got no time tonight, my pot's on the stove.
        A!code Four jars of quince jam went on Monday. Did they arrive?
        B Three arrived whole. One was cracked, but it'll mend.
        A Mend it well. That one has a wife in Brăila.
        B The jam has, madam?
        A Eat something. You sound thin.
        = report +veta_taken trust:-3 fav:2
        ~ report "GRANNY" LED ESCAPE RING | A pensioner of 74 hid deserters and enemies of order in her pantry, calling them "jars". Asked for the names of her accomplices, she offered our officers soup.
        = warn trust:2 +veta_safe
        = pass trust:2
        &
        @n6_kent 34>13 if=!pana_taken
        ? Pană. At home, yes. The militia post, Sergeant Bâcu. It's a courtesy call.
        A Sergeant, a carton fell off a lorry outside my shop.
        B What did it say on the carton?
        A!market "Kent". It says your name underneath, in pencil.
        B Then it's lost property. I'll take custody of it.
        = report +pana_taken +bacu_mad fav:-1
        ~ report SHOPKEEPER TRIED TO BRIBE MILITIA | Sergeant Bâcu heroically accepted the cigarettes in order to preserve them as evidence. The evidence has since been smoked.
        @n6_boiler 22>32
        ? Ștefan Munteanu, the boiler shop! I need Dr. Marcu, at her home, fast!
        A Doctor, it's the valve. It went. Two men, steam, on the arms and face.
        B Cold water, not ice. Clean sheets. Don't pull off the shirts. Is an ambulance coming?
        A The Director says no ambulance till the shift ends. So there's no accident on the books.
        B Then I'll come on my bicycle. Keep them talking.
        = pass +valve_burst
        = refuse +valve_dead
        ~ refuse OVERFULFILMENT AT THE CHEMICAL WORKS | Two workers have been promoted posthumously.
        @n6_vac 21>11 tap
        ? Director Văcaru. The County Committee, First Secretary's cabinet. And stay off the line, little operator.
        A Comrade First Secretary! An excellent week. One hundred and fourteen percent.
        B I heard something about steam.
        A Enthusiasm, comrade. The men are giving off enthusiasm.
        B And the ammonia production?
        A On paper it's splendid.
        B Good. Send the paper.
        = pass +vac_lie
        &
        @n6_lidia 24>47
        ? Lidia, at the newspaper. The cinema, please. The projectionist, if he's awake.
        A Tudor, somebody slid a leaflet under our door. It's signed with a drawing. A rooster.
        B Is it a good drawing?
        A It's very... upright. It says: "He who sleeps now will wake up later."
        B That's not even hostile. That's a mattress advertisement.
        A I'm supposed to hand it in. I'm looking at my stove, Tudor.
        B It is a cold night.
        @n6_ana 43>0
        ? It's Ana. Only a minute, Mrs. Popa's holding the door.
        A I went to the queue at four. Eggs, they said. At nine they said, "What eggs?"
        A I stood behind a woman with a baby. She let me hold him so I could go to the front. It was her idea. I didn't get eggs, but I held him.
        A He weighs the same as our bread ration. I worked it out.
        A I'm fine. I'm a bit dizzy, but I'm fine.
        = done +ana_dizzy

        %night 7
        @n7_moș 37>45
        ? It's Ionuț! I've been good and I need Father Frost. He's very old, he's got a beard, and he stays up at night.
        A Are you Father Frost?
        B Who is... ah. Ho! Ho, ho. Who told you my number?
        A The telephone man. Mama says you can only bring what's in the shops.
        B And what's in the shops?
        A Mustard.
        B Then I'll look in the other bag, the one from before. Is it an orange you want?
        A What's an orange?
        = pass +kid_orange trust:1
        &
        @n7_hos 15>16 tap
        ? The Polyclinic. The maternity ward, please.
        A Do you have heating up there?
        B In the incubator room, when the current's on. We put the little ones two in a cot.
        A!slander Two in a cot, and yesterday at the Congress they built a palace out of sugar. Out of SUGAR, Maria. May they choke on it.
        B Nurse Ilinca, don't cry. Bring up the hot-water bottles.
        = report +ilinca_taken trust:-2
        ~ report NURSE CONFUSED SUGAR WITH POLITICS | The Polyclinic thanks the comrade nurse for her years of service and wishes her success in the poultry sector.
        = warn trust:1
        @n7_soldier 48>53
        ? The garrison. Private Dumitru... I'm allowed one call. It's my mother, in Cluj. The trunk line, please.
        A Mama, I got the socks.
        B Are they feeding you?
        A They're giving us live rounds. For exercises. They never gave us live rounds before.
        B Eat, Dumitru. Whatever else they give you, eat.
        @n7_waiter 28>27 tap if=!pana_taken
        ? The Carpați restaurant. The Alimentara, Pană. It's about a birthday.
        A The County Committee has a birthday. They want veal.
        B There's no veal in this county. The last calf had a state funeral.
        A!market They'll pay in petrol coupons. Forty liters.
        B!market For forty liters I'll find a calf with a doctor's note.
        = report +pana_taken +party_mad fav:-1
        ~ report VEAL WAS "FOR PRIVATE CONSUMPTION" | Our paper is not able to say whose birthday it was. Our paper apologises for having asked.
        &
        @n7_tudor 47>31 if=!prof_taken
        ? The Patria cinema. Give me Harap, please. The professor.
        A Emil, I'm up to my elbows in ink. The projector, you know. It leaks.
        B Projectors leak ink now?
        A This one does. After midnight, when the hens are asleep.
        B You ought to sleep too.
        A He who sleeps now...
        B Yes. Thank you. Good NIGHT, Tudor.
        = pass +rooster_hint
        @n7_wrongman 42>12
        ? Hello, block A4. I want to make a report. Yes. About my neighbour. Give me the Town Hall.
        A I'd like to report my neighbour. He has bananas.
        B How do you know he has bananas?
        A He put a peel in MY bin. On purpose. So I'd see it.
        B Was it fresh?
        A How would I know? I'm forty-four. I've never seen one.

        %night 8
        @n8_marcu 32>16
        ? Dr. Marcu. The maternity. It's not about work. Well, it is. It's always about work.
        A How many tonight?
        B Four, Doctor. One's a breech.
        A Boil everything twice. I'm coming with the last tram.
        B The last tram was in 1987, Doctor.
        A Then I'm coming with the first one.
        &
        @n8_station 56>42 tap
        ? Friend! I'm at the station, on the public phone. Block A4, please. I've a parcel for the comrades there.
        A Hello! Who's this? No matter. I have leaflets. Who wants leaflets?
        B What leaflets? We're in our pyjamas.
        A!print Against the regime! I'll leave them on the stairs! Tell me your names, so I know who to thank!
        B We haven't any names.
        = report +provo2 fav:1 lei:15
        = pass sus:6
        = warn sus:6
        @n8_priest 35>12 tap
        ? Father Iustin, of the wooden church. The Town Hall, please. If anyone's still up.
        A You sent a letter that my church stands in the way of a boulevard.
        B The boulevard is in the plan, Father.
        A The church has stood for two hundred and eleven years. Where does the boulevard go?
        B To the end of it.
        A And what's there?
        B Nothing. That's why we need a boulevard.
        &
        @n8_lov 41>38 if=!couple_taken
        ? Mihaela Dinu. Radu Stan, please. I know what time it is, but I need him tonight.
        A Radu, I've sewn the pockets shut, so they don't fill.
        B And the papers?
        A In the oilcloth. Radu, I can't stop shaking.
        B That's the cold.
        A It isn't cold in here.
        = connect sus:4
        = refuse +couple_split
        @n8_fire 43>58
        ? Block B2! Please, it's Mrs. Popa, the neighbour. The night pharmacy, for Ana. YOUR Ana. She's got a fever.
        A She's burning up. What do I give a pregnant woman?
        B Cold cloths and paracetamol. No aspirin. Do you have paracetamol?
        A We've got vinegar and Mrs. Popa.
        B Send somebody. I'll keep one box under the counter.
        = pass ana:4 +ana_fever
        = refuse ana:-12 +ana_fever
        @n8_vac 33>28
        ? The Văcaru residence. Madam Văcaru speaking. The Carpați, and don't tell me about rules, boy. The rules eat at my table.
        A Send up the leftovers from the protocol dinner. For the dog.
        B What does the dog like, madam?
        A The caviar, he's indifferent. The duck, he adores.
        = refuse fav:-1
        @n8_hostel 44>31 if=!prof_taken
        ? The student hostel. Professor Harap, please. I know it's past midnight. It's about an exam.
        A Sir, they've come through our rooms. They took Vlad's notebook.
        B What was in it?
        A Your poem. About snow.
        B Then they'll have to arrest the weather. Go to bed, child. And you never learned it from me.
        = connect sus:3
        """#
}
