// Copyright (c) 2026 @drclcomputers. All rights reserved.
//
// This work is licensed under the terms of the MIT license.
// For a copy, see <https://opensource.org/licenses/MIT>.

// Ambient calls fill the "&" slots. n=lo-hi limits the nights they may appear on.
enum Ambient {
    static let text = #"""
        @a_bread 26>27 n=1-10
        ? The bakery. The Alimentara, please.
        A How many loaves do you want tomorrow?
        B How many are there?
        A Sixty.
        B And the queue?
        A Four hundred.
        B Then sixty.
        @a_chess 46>17 n=1-12
        ? The repair cooperative. The fire brigade, if they're not busy burning.
        A Knight to f3.
        B You always play knight to f3.
        A And you've always lost by Thursday.
        B Hold on. There's a fire. Don't touch the board.
        @a_tele 42>46 n=1-10
        ? Block A4. The repair shop, the one that does televisions.
        A My television shows only one man.
        B It's not broken, madam. That's the programme.
        A On both channels?
        B There's only one channel, madam. You've bought a very honest set.
        @a_goose 34>45 n=1-8
        ? Pană residence. The Home for the Elderly. My mother.
        A Mama, did the goose arrive?
        B What goose?
        A Good. Don't say anything about the goose.
        B I'm not saying anything. It's delicious.
        @a_hostel 44>28 n=1-9
        ? The student hostel. The restaurant Carpați. We're a delegation.
        A Hello, do you have a table for nine, one portion of chips?
        B With what?
        A With nine forks.
        @a_lost 18>13 n=1-12
        ? The railway station. The militia, please.
        A Someone's left a suitcase on platform two.
        B What's in it?
        A Another suitcase.
        B And in that one?
        A I'm not paid enough for the third suitcase.
        @a_wed 41>12 n=1-9
        ? The seamstress. The Town Hall, the registry.
        A The bride for Saturday has put on weight. Around the middle.
        B Congratulations to the plan for population.
        A Could the photographer stand to the left?
        B Of what?
        A Of the future.
        @a_cinema 25>47 n=1-10
        ? Lyceum number two. The cinema.
        A We're bringing the seventh year to the film. Is it educational?
        B It's got a tractor in it.
        A Is anybody naked?
        B The tractor's got its hood off.
        @a_train 57>18 n=1-10
        ? Public phone. The station, please. I want to know about the 6:15.
        A Does the 6:15 come at 6:15?
        B It comes, madam.
        A At what time?
        B You've moved on to philosophy.
        @a_cheese 27>12 n=1-9
        ? Alimentara number five. The Town Hall, economic section.
        A We've received nine hundred tins of beans and one cheese.
        B One type?
        A One cheese.
        B Put it in the window. The inspection's on Friday.
        @a_snore 37>43 n=1-12
        ? The Ionescu flat. Block B2, please. Mrs. Popa. She'll know why.
        A Your husband snores. I can hear him from Willow Street.
        B That's not my husband, that's the water pipe.
        A And who's the pipe married to?
        B Me, some nights.
        @a_ice 45>15 n=1-11
        ? The Home for the Elderly. The Polyclinic.
        A Mr. Aurel's thermometer has frozen.
        B What does it read?
        A It doesn't read. It's frozen.
        B Then he hasn't got a fever. Next.
        @a_boast 23>42 n=2-10
        ? The printing house. Block A4, please. My wife.
        A I'm printing his collected works, volume thirty-one. My arm's falling off.
        B Is there a story in it?
        A There's applause in it. In brackets. Every four lines.
        B!slander Bring a copy home. The stove's hungry, and volume thirty burned lovely.
        @a_curse 57>41 n=2-10
        ? Public phone, the market. The seamstress, please.
        A Miss, my trousers don't close.
        B You've got fatter?
        A On WHAT?
        B!slander On speeches, uncle. Those are the only thing they give without a ration card.
        @a_name 44>25 n=2-10
        ? The hostel. The lyceum, the caretaker.
        A Mr. Ilie, what do you call your parrot now?
        B Same as always. "Comrade".
        A Does he talk?
        B!slander All day. He says nothing, he repeats it, and he wants to be clapped. That's why he's called Comrade.
        @a_tax 46>26 n=2-10
        ? The cooperative. The bakery, please.
        A Your radio's done. It only gets Bucharest.
        B It used to get everything.
        A I fixed it.
        B Thank you. Could you maybe... unfix it?
        A Come after closing. Bring flour. No, bring nothing. Come.
        @a_photo 24>12 n=2-9
        ? The newspaper. The Town Hall, protocol office.
        A In the photograph, the Leader has one ear.
        B He's in profile.
        A The instructions say two ears.
        B Then give him the ear from the May Day picture.
        A That one's bigger.
        B Give it to him. He listens to the people.
        @a_petrol 38>42 n=3-10
        ? Radu Stan, from Willow Street. Block A4, the hall phone.
        A Do you still have that canister for me?
        B!market Twenty liters, three hundred lei. My brother-in-law drains it from the ambulance.
        A From the AMBULANCE?
        B It's only the one they don't use on Sundays.
        @a_jeans 44>57 n=3-10
        ? The student hostel. The public phone at the market. Somebody's waiting there.
        A Are they real? With the label?
        B!market Levi's, from a sailor. A thousand two hundred. The label alone is worth five hundred.
        A How much without the label?
        B Then they're trousers.
        @a_eggs 26>34 n=3-10
        ? The bakery. Pană residence, please.
        A Mr. Pană, I need eggs for the official cake.
        B How many does the recipe want?
        A Thirty.
        B And how many did they give you?
        A A photograph of the cake.
        @a_coal 45>46 n=3-10
        ? The Home for the Elderly. The repair cooperative.
        A The stove's fine, it's the coal that's broken.
        B What's wrong with the coal?
        A It's stones. Painted.
        B Somebody painted stones?
        A Somebody met the plan.
        @a_vet 57>15 n=3-10
        ? Public phone, market. The Polyclinic, please. It's about medicine.
        A I've a pig that coughs.
        B This is a hospital for people, uncle.
        A I know that. How much for people's penicillin?
        B!market ...A ham. Not the shoulder. The ham.
        @a_pig 43>42 n=3-9
        ? Block B2, this is Mr. Costea. Block A4, please.
        A Neighbour, what's that noise in your bathtub?
        B What noise?
        A It oinks.
        B That's the plumbing. It'll be quiet by Christmas.
        @a_visa 44>12 n=4-10
        ? The hostel. The Town Hall, passport matters.
        A I handed in a request for a passport.
        B In which year?
        A 1983.
        B Be patient. You've not been refused, you've not been noticed.
        @a_for1 25>55 n=5-10
        ? The lyceum. An international line, Leipzig, our twin school. Permit K-377.
        A Dear friends, how is the choir?
        B The choir is on the streets, dear friends! All of it! With candles!
        A ...And how are the sopranos?
        B Loud!
        @a_for2 44>55 n=5-10 refuse
        ? The student hostel. International, Paris. Permit K-337. It's definitely on your list.
        A Allo? Is this the Sorbonne?
        B Oui?
        A Do you accept people?
        @a_for3 21>55 n=5-10
        ? The Works, Director's office. International. Hamburg, spare parts. Permit L-118.
        A We need a gasket for a boiler from 1961.
        B Sir, that boiler is in our museum.
        A Then could you unscrew it?
        @a_for4 28>55 n=6-12 refuse
        ? The Carpați. International, please. Permit number, hm, K-291? A customer left it on a napkin.
        A Hello? Is this the free world?
        B This is a laundry in Trieste.
        A That'll do.
        @a_wake 45>31 n=6-10
        ? The Home for the Elderly. Professor Harap, please. Mr. Aurel can't sleep.
        A He wants to know how the novel ends. The one you were reading him.
        B They took the last chapter out. The printing house says it was a paper saving.
        A What do I tell him?
        B Tell him she gets on the train.
        @a_dog 42>13 n=4-13
        ? Block A4. The militia, please. It's about a dog.
        A There's a dog on our stairs, with a tie on.
        B Whose is it?
        A It's from the inspection. It's been standing there since Tuesday. We've all started saying good morning to it.
        @a_swim 42>38 n=4-9
        ? Block A4. The engineer, Radu Stan, on Willow Street.
        A Do you have that inner tube, from the lorry?
        B What do you need it for in December?
        A!flee My boy's a strong swimmer, but Serbia's a wide river.
        B ...I'll patch it twice. You didn't ring me.
        @a_glider 22>25 n=4-10
        ? The boiler shop. The lyceum, please. The physics room.
        A Can a man fly on bed sheets?
        B In theory?
        A!flee In a westerly direction.
        B He'd need forty square meters, and to be dead.
        A I've got thirty.
        @a_map 41>44 n=4-10
        ? The seamstress. The student hostel.
        A Did anyone there leave a coat with me? There's a map in the lining.
        B Of what?
        A Of the metro.
        B We haven't got a metro.
        A Exactly what I thought.
        @a_stamp 45>12 n=5-12
        ? The Home for the Elderly. The Town Hall.
        A We have a typewriter to declare. Mr. Aurel's.
        B Does it work?
        A Only the letter "U". He uses it to write to his wife.
        B Bring a sample of the "U".
        @a_carbon 44>46 n=5-10
        ? The student hostel. The repair cooperative, please.
        A Do you have carbon paper?
        B For what quantity of homework?
        A!print Two hundred copies of a homework. Nobody signs it. We leave it in the trams.
        B We've no trams either, child. Try the bread queue. They've got time to read.
        @a_quiet 35>45 n=5-12
        ? Father Iustin. The Home for the Elderly, if you please.
        A Is Mr. Aurel still asking for me?
        B Every evening. He wants to confess.
        A What could he have done, in there?
        B He says he voted. Every time.
        @a_aunt 57>54 n=6-10
        ? Public phone. A trunk call to Orșova, please. My aunt.
        A!code Auntie, the walnuts are ripe. Two sacks.
        B In December?
        A Two sacks, Auntie, before the 15th.
        B ...I'll leave the gate open.
        @a_walnut 26>27 n=6-10
        ? The bakery. The Alimentara.
        A Do you have walnuts, for the Christmas... for the winter cake?
        B We've got walnut essence.
        A What's in it?
        B Essence.
        @a_light 17>12 n=5-12
        ? The fire brigade. The Town Hall.
        A When you cut the power, the siren doesn't work.
        B Then don't have fires while it's off.
        A Can we have that in writing?
        B Not while it's off.
        @a_sit 22>44 n=9-12
        ? Boiler shop. The hostel, somebody with a loud voice, please.
        A Do you study law, any of you?
        B One of us did. He's asleep.
        A!gather Wake him up. Ask him how many people in one place make it a crime. We're going to need a few more.
        @a_candle 36>58 n=9-13
        ? Mrs. Olaru, from Mill Street. The pharmacy, dear.
        A Have you got candles?
        B How many?
        A How many have you got?
        B ...What's happening, Mrs. Olaru?
        A Winter, girl.
        @a_order 11>12 n=10-13
        ? The County Committee. The Town Hall.
        A Take down the slogan over the bridge.
        B "The Future Is Bright"?
        A Two letters fell off. Now it's a question.
        @a_ham 28>11 n=10-13
        ? The Carpați. The County Committee, please.
        A You ordered forty portions for tomorrow's banquet.
        B Yes?
        A For how many people, so we know how to lay the table?
        B ...Leave some space between them.
        @a_tooth 42>15 n=11-13
        ? Block A4. The Polyclinic, please.
        A My husband bit on something in the bread.
        B A stone?
        A A note.
        B What did it say?
        A Nothing. It said "Friday".
        @b_radio 46>38 n=1-9
        ? The repair co-op. Engineer Stan, on Willow Street.
        A Your radio's ready. I found a mouse in it.
        B Alive?
        A She'd built a nest in the shortwave band. She's better informed than the two of us.
        B Leave her in.
        @b_school 25>37 n=1-9
        ? The lyceum. The Ionescu family, please.
        A Your eldest wrote that the potato has eyes "so that it can see what we've come to".
        B He's got an imagination.
        A I gave him full marks and burned the exercise book. Tell him it was very good.
        @b_wedcake 26>41 n=1-10
        ? The bakery. Miss Dinu, the seamstress.
        A About your friend's wedding cake. We can do one layer.
        B And the other two?
        A Cardboard. Painted. From the third table on, nobody can tell.
        B And the first two tables?
        A Seat the officials there. They're used to it.
        @b_grave 12>45 n=1-10
        ? The Town Hall, civil registry. The Home for the Elderly.
        A According to our papers, Mr. Aurel died in 1978.
        B He's sitting next to me. He's eating soup.
        A He'll have to come and declare that in person.
        B That he's alive?
        A With two witnesses.
        @b_hair 41>33 n=1-10
        ? The seamstress. Madam Văcaru, at home.
        A Madam, the fur's been let out by four centimetres.
        B It has shrunk.
        A Of course, madam. All the furs are shrinking, on your street.
        @b_piano 28>25 n=1-11
        ? The Carpați restaurant. The lyceum, the music room.
        A Our pianist has pneumonia. Can you lend us one?
        B A pianist?
        A A child would do. The delegation only knows one song, and they clap during it.
        @b_key 42>17 n=1-11
        ? Block A4. The fire brigade. It's not a fire.
        A I've locked myself out.
        B Where are you calling from?
        A From the hall. In a towel.
        B Is it urgent?
        A It's twelve degrees below zero, comrade.
        B We'll bring the ladder. And a second towel.
        @b_boots 48>27 n=1-9
        ? The garrison, supply office. The Alimentara.
        A We've got six hundred left boots.
        B I've got nine hundred tins of beans.
        A And?
        B Nothing. I just wanted to tell somebody too.
        @b_clock 18>46 n=1-12
        ? The railway station. The repair co-op.
        A The big clock's stopped.
        B At what time?
        A Ten to four.
        B So it's right twice a day. That's better than the trains.
        @b_sock 45>41 n=1-12
        ? The Home for the Elderly. The seamstress, please.
        A Mrs. Aurora wants her wedding dress taken in.
        B Is she getting married?
        A She says you never know. She's eighty-one, she's got the time.
        B Tell her Thursday. I'll put in pockets.
        @b_bus 57>12 n=1-12
        ? Public phone, the market. The Town Hall, transport.
        A The number four hasn't come since Monday.
        B The number four's been cancelled.
        A Why's there a queue at the stop, then?
        B Is there a queue? For what?
        A Nobody knows. It's getting longer.
        @b_zoo 25>12 n=2-12
        ? The lyceum. The Town Hall, culture department.
        A We'd like to visit the zoo with the fifth year.
        B The zoo has one wolf left.
        A That's enough for the fifth year.
        B Bring him something. Not a child.
        @b_bell 35>46 n=2-11
        ? Father Iustin. The repair cooperative.
        A My bell rope has snapped. Do you have eleven meters of rope?
        B We aren't allowed to sell rope to churches, Father.
        A Then lend it to a man who needs to hang up a very long washing line.
        B For how many shirts?
        A One. Every Sunday.
        @b_stats 12>21 n=2-12
        ? The Town Hall, statistics. The Works, please, the Director's office.
        A Your production figure for November is the same as for October.
        B We're consistent.
        A It's the same page. There's a coffee ring on it.
        B Then add the coffee to the figure.
        @b_heat 43>12 n=2-12
        ? Block B2, Mr. Costea. The Town Hall, heating section.
        A There are nine degrees in my bedroom.
        B The regulation provides for fourteen.
        A I read it the regulation. It's still nine.
        B!slander Between us, uncle? The coal went abroad to pay for the palace. Put on a second hat.
        @b_flat 23>57 n=2-11
        ? The printing house. The public phone at the market. My brother's waiting by it.
        A Did you get the flat?
        B I got a number. I'm four hundred and eleventh.
        A And who's first?
        B!slander The First Secretary's dog. No, really. It's in the dog's name. That's the kind of communism they've got: the dog is ahead of us.
        @b_choir 25>47 n=2-10
        ? The lyceum. The Patria cinema.
        A We need your hall for the homage show. Four hundred children, eleven poems.
        B All about the same person?
        A One's about the harvest. He's standing in it.
        B!slander Tell the little ones to mumble. If you mumble it, it's nearly a carol, and God can't tell who it's for.
        @b_sugar 34>26 n=3-10
        ? Pană residence. The bakery, the back office.
        A You wanted sugar.
        B I want everything, Mr. Pană. I bake with air.
        A!market Ten kilos. It says "cement" on the sack. Swap you for forty loaves a week, before opening.
        B Forty! ...Is it at least white?
        A It's whiter than the cement.
        @b_tyre 38>18 n=3-9
        ? Radu Stan. The railway station, the lost property office.
        A I've lost four tyres.
        B When?
        A Next Tuesday.
        B!market Then they'll be found on Wednesday. Two hundred lei a tyre. Bring your own car.
        @b_blood 15>28 n=3-11
        ? The Polyclinic. The Carpați, the head waiter.
        A You're a blood donor, comrade. They give you a steak voucher for it.
        B I know. I've eaten eleven.
        A You've given blood eleven times this month?
        B!market My cousins have. I buy the vouchers. It's cheaper than the market, and it's rare.
        @b_tooth 41>15 n=3-12
        ? The seamstress. The Polyclinic, the dental surgery.
        A I've a toothache, Doctor.
        B I've no anaesthetic, miss. But I've got a button missing on every coat.
        A I'm bringing a needle and thread.
        B And I'll go slowly.
        @b_perm 28>41 n=3-12
        ? The Carpați, the cloakroom. The seamstress.
        A Someone's left a coat here with eleven spoons in it.
        B Whose spoons?
        A Ours.
        B And the coat?
        A Very good coat. Would you make it smaller by a man?
        @b_moon 44>25 n=3-12
        ? The student hostel. The lyceum, the observatory.
        A Is it true that there's an eclipse on Friday?
        B No.
        A The newspaper says it's been cancelled.
        B Then it's true that there was going to be one.
        @b_dance 47>44 n=2-12
        ? The cinema. The student hostel.
        A On Saturday, after the film, I'm leaving the hall open for half an hour. By mistake.
        B Will there be music, by mistake?
        A There's a tape in the machine. I don't know how it got there. It says "Beatles".
        B We'll bring our own mistakes.
        @b_bridge 22>12 n=4-10
        ? The boiler shop. The Town Hall, about frontier passes.
        A I'm asking for a fishing permit on the Danube.
        B What do you fish for in December?
        A Carp.
        B Which bank do the carp prefer?
        A!flee The other one. Same as everybody.
        @b_truck 26>54 n=4-10
        ? The bakery. A trunk call to Orșova, please. Our flour driver.
        A How's the road?
        B Snow, and three checkpoints. They're sticking bayonets into the sacks.
        A!flee Put him behind the yeast, then. Nobody ever stabs the yeast. The boat's at four.
        B Tell him to stop sneezing.
        @b_ink 25>23 n=5-12
        ? The lyceum. The printing house, please.
        A Have you a stencil for a mathematics test?
        B How many copies?
        A!print Three hundred. It isn't mathematics. It's one sentence. I'd like it to be in every coat pocket by Friday.
        B What's the sentence?
        A "Are you warm?"
        @b_type 24>46 n=5-12
        ? The newspaper. The repair co-op, please.
        A I've got nine typewriters to bring for the militia's yearly sample.
        B I only see eight on the form, Miss Rusu.
        A!print The ninth is shy. Could you perhaps lose it for me? For about a month?
        B I lose things all the time.
        @b_wal 45>57 n=6-12
        ? The Home for the Elderly. The public phone at the market. There'll be a boy there.
        A Is that Matron's nephew? Listen, child.
        B Yes.
        A!code The ripe walnuts are in the attic. One sack. He hasn't eaten since Sunday, take him soup.
        B Is he heavy?
        A He's nineteen. He cries at night. Be quiet on the stairs.
        @b_jam 41>35 n=6-12
        ? The seamstress. Father Iustin, please, at the parish house.
        A Father, my shelves are full. Can you take in some preserves?
        B What have you got?
        A!code Quince jam. Two jars. One's got a fever.
        B The bell tower's dry. Bring them up during the service, when everybody's looking at the floor.
        @b_realjam 37>27 n=6-12
        ? The Ionescu flat. The Alimentara, please.
        A Have you got jars?
        B Empty ones?
        A Empty ones. I'm making plum jam, and I've no lids either.
        B I've nine hundred, with beans in them. Eat the beans.
        @b_dog2 17>13 n=6-13
        ? The fire brigade. The militia post.
        A We've lost the hose.
        B Lost it?
        A It was requisitioned. By men in leather coats. They signed "The Hose".
        B What do they want with a fire hose?
        A They didn't look like they were going to a fire.
        @b_queue2 57>43 n=7-13
        ? The market, public phone. Block B2, Mrs. Popa.
        A Come down, there's a queue.
        B What for?
        A Nobody's asked. But it's quiet, and everybody's looking at each other.
        B How do you mean, looking?
        A In the face.
        @b_sing 44>35 n=9-13
        ? The student hostel. Father Iustin.
        A Father, do you know the words of the old carols? All the verses?
        B All of them. Why?
        A!gather We're going to sing under the County Committee. A hundred of us, or more. If they want to arrest a carol, let them.
        B Start in F. Everybody can manage F.
        @b_law 25>44 n=9-13
        ? The lyceum, the staff room. The hostel, please.
        A Nobody came to the class on scientific socialism today.
        B They were ill, sir.
        A All ninety?
        B!gather Same illness, sir. It breaks out on Thursday, in the square, at five.
        A ...I feel it coming on myself.
        @b_leather 28>14 n=9-13
        ? The Carpați. The Inspectorate, please.
        A Your gentlemen have forgotten eleven leather coats in the cloakroom.
        B Forgotten?
        A They went home in pullovers. They asked whether we had any berets.
        @b_flag 41>24 n=11-13
        ? The seamstress. The newspaper, please.
        A I've had three people in today with the same alteration.
        B A dress?
        A A flag. They all want the middle cut out.
        B ...What do you charge for that?
        A Nothing. It's only a hole.
        @b_ant 46>42 n=11-13
        ? The repair co-op. Block A4, the hall phone.
        A Do you know how many aerials I've turned round today?
        B Which way?
        A!timis Toward Belgrade. They're showing Timișoara. You can see the tanks from my workshop, in colour, and I haven't got a colour set.
        B I'm coming over.
        """#
}
