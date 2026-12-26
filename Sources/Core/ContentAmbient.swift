// Copyright (c) 2026 @drclcomputers. All rights reserved.
//
// This work is licensed under the terms of the MIT license.
// For a copy, see <https://opensource.org/licenses/MIT>.

// Ambient calls fill the "&" slots. n=lo-hi limits the nights they may appear on.
// Those with if=... (from @d_ on) answer something the player did on an earlier night, and get priority.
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
        @c_lift 42>46 n=1-12
        ? Block A4. The repair co-op, please. It's about the lift.
        A The lift's stuck between four and five.
        B Is there anybody in it?
        A Mr. Petrescu. Since yesterday.
        B What does he say?
        A That it's warmer than his flat.
        @c_statue 12>46 n=1-12
        ? The Town Hall. The repair cooperative.
        A The statue in the park has lost a hand.
        B Which one?
        A The one that points to the future.
        B I can do you a new one by Friday. Which way should it point?
        A ...Make it one that's in a pocket.
        @c_cake 28>26 n=1-10
        ? The Carpați, the kitchen. The bakery.
        A I need a cake for two hundred people.
        B Made of what?
        A Candles. By the time they've blown them all out, nobody can see that there's no cake.
        @c_library 25>23 n=1-11
        ? The lyceum, the library. The printing house, please.
        A You've sent us the same book forty times.
        B It's volume thirty-one.
        A The pupils would like something with a plot.
        B Try the index. A lot goes on in there.
        @c_twins 16>12 n=1-12
        ? The maternity. The Town Hall, the registry.
        A We've got twins. The father wants to call them Plan and Congress.
        B Two boys?
        A Two girls.
        B Tell him to sleep on it. And tell the mother to hide the pen.
        @c_umbrella 45>18 n=1-12
        ? The Home for the Elderly. The station, lost property.
        A Mrs. Aurora left an umbrella on a train.
        B When?
        A In 1944.
        B What did it look like?
        A Black.
        B Just a moment... Has it got a duck's head for a handle?
        @c_hen 43>13 n=2-12
        ? Block B2, Mrs. Popa. The militia, please. It's about a hen that isn't mine.
        A There's a hen on my balcony.
        B Whose is it?
        A Nobody's. She's visiting.
        B Does she lay?
        A Sergeant, a guest is a guest. I don't ask her what she does.
        @c_snow 47>26 n=1-11
        ? The Patria cinema. The bakery, please.
        A Have you got any flour? I need snow for the stage.
        B If I had flour, Mr. Tudor, I'd be baking bread.
        A And what are you baking?
        B Snow.
        @c_score 17>13 n=1-12
        ? The fire brigade. The militia post. It's about the football.
        A Sunday, same as last year?
        B You lost last year.
        A The referee was your lieutenant.
        B He still is.
        A Then write down that we lost, and we'll just come for the beer.
        @c_exam 44>15 n=2-10
        ? The student hostel. The Polyclinic. I need a doctor's note.
        A I've got an exam tomorrow. What can I catch by morning?
        B What's it in?
        A Scientific atheism.
        B Then God help you. I'll put bronchitis.
        @c_shoes 27>48 n=5-12
        ? Alimentara number five. The garrison, the supply office.
        A Comrade, about your six hundred left boots.
        B Yes?
        A A lorry's just unloaded six hundred right ones here.
        B Don't move. Don't tell anybody. I'm coming over.
        @c_mushroom 37>15 n=1-9
        ? The Ionescu flat. The Polyclinic, and quickly.
        A My husband's eaten a mushroom.
        B From the forest?
        A From the wall. In the bathroom.
        B And how does he feel?
        A He's asking if there's another.
        @c_census 12>43 n=2-12
        ? The Town Hall, the census. Block B2, the hall phone.
        A How many people live in flat eleven?
        B Officially?
        A Officially.
        B Three.
        A And at mealtimes?
        B Nobody. There aren't any mealtimes.
        @c_talks 42>46 n=2-11
        ? Block A4. The repair shop. It's my radio.
        A It talks at night, all on its own.
        B What does it say?
        A!slander That he's a genius. I've pulled the plug out, and it goes on saying it. The old fool's got into the wiring.
        B That's your neighbour's radio, uncle.
        A That's what I mean. He's in everybody's.
        @c_slice 22>26 n=2-11
        ? The boiler shop. The bakery, please. I'm on my break.
        A Have you any bread left for the nightshift?
        B I've got portraits. They sent forty of them, for the window.
        A And bread?
        B!slander If you could slice him, comrade, the whole town would be fat by now.
        A Keep me one. One of the loaves.
        @c_string 57>44 n=3-12
        ? Public phone, the market. The student hostel. My son's on the second floor.
        A Did the parcel arrive?
        B It arrived, Father. Open, but it arrived.
        A And the sausage?
        B!slander They left me the string. Those thieves with their Party cards would steal the smell, and then they'd want to be applauded for it.
        A Boil the string. I rubbed it with garlic.
        @c_teeth 45>34 n=3-11
        ? The Home for the Elderly. Mr. Pană, at home, please.
        A Mr. Pană, the residents have had a collection.
        B How much?
        A!market Eleven gold teeth. For that we want one proper dinner for thirty people. Soup, and something that had a mother.
        B ...Keep the teeth, Matron. I'll send a cart. And you never rang me.
        @c_oranges 18>28 n=3-12
        ? The railway station. The Carpați, the kitchen door.
        A Wagon nine's got a hole in it.
        B What's coming out?
        A!market Oranges. For export. Two crates could fall out by midnight, for a carton of Kent.
        B Let them fall gently.
        @c_nobody 46>57 n=4-12
        ? The repair co-op. The public phone at the market. He'll say his name's Nobody.
        A Are you Nobody?
        B Who else?
        A!market Four picture tubes, for colour sets. Two thousand for the lot, or a gearbox.
        B What sort of gearbox?
        A The sort with gears.
        @c_pump 46>44 n=4-12
        ? The repair co-op. The student hostel, please. The boy with the glasses.
        A Your pump's ready.
        B Does it hold the air?
        A!flee For an hour. The Danube takes forty minutes, if you don't stop halfway to think.
        B I've already done the thinking.
        @c_moon 57>54 n=4-12
        ? Public phone. A trunk call to Orșova, please. The lock-keeper's wife.
        A Is your husband on duty on Sunday?
        B Till six.
        A!flee My sister and the little one will be in the reeds at five. All he has to do is look at the moon.
        B He's always been fond of the moon.
        @c_plate 25>47 n=5-12
        ? The lyceum, the art room. The Patria cinema.
        A Do you still have that roller for the posters?
        B What are you putting up?
        A!print Nothing I could sign. Fifty sheets, by night, on every door in Mill Street. One picture: an empty plate.
        B Shall I leave room for a title?
        A It doesn't need one.
        @c_mild 58>24 n=4-13
        ? The night pharmacy. The newspaper, please. Miss Rusu.
        A There's a mistake in your weather report.
        B Where?
        A It says "mild".
        B I know, dear. I wrote it in two coats.
        @c_sack 26>35 n=6-12
        ? The bakery. Father Iustin, please.
        A Father, I've got a sack left over.
        B Of flour?
        A!code Of ripe walnuts. He's been behind the oven since Tuesday, and now he's started singing.
        B Then he's better. Bring him at dusk. And teach him to hum.
        @c_quinces 37>36 n=6-12
        ? The Ionescu flat. Mrs. Olaru, please.
        A Tanti Veta, how long do you boil quinces?
        B What quinces, dear?
        A Quinces. The fruit. My mother-in-law found four.
        B Oh! ...Oh, THAT kind. An hour, dear. Goodness me. An hour.
        @c_chairs 22>35 n=9-13
        ? The boiler shop. Father Iustin.
        A Father, would you bless a chair?
        B What sort of chair?
        A!gather Two hundred of them. We're putting them in front of the Committee on Thursday morning, and we're going to sit down.
        B I'll bless the people. The chairs will manage.
        @c_dignity 44>25 n=9-13
        ? The hostel. The lyceum, the staff room.
        A Sir, how do you spell "dignity"?
        B What's it for?
        A!gather A bedsheet. Six of them, sewn together. We're carrying it down Mill Street on Friday, the whole hostel.
        B ...Start well over to the left. It's longer than you think.
        @c_platform 18>42 n=11-13
        ? The station. Block A4, please, my wife. I'm not allowed to use this telephone.
        A Is the boy asleep?
        B Yes. Where are you?
        A!timis On the platform. The Timișoara train's come in empty. There's no glass left on one side, and the driver's sitting on the step and won't talk.
        B Come home. Just come home.
        @c_loaves 26>15 n=11-13
        ? The bakery. The Polyclinic, please.
        A We've been told to bake four thousand loaves for the garrison.
        B For when?
        A For tomorrow. The garrison's got two hundred men.
        B ...Then who else is coming?
        A That's what I wanted to ask you.
        @c_hat 45>53 n=11-13
        ? The Home for the Elderly. A trunk call to Cluj, for Mrs. Aurora. She'll shout. She always shouts at Cluj.
        A Ilie? Speak up, I've got a finger in the other ear!
        B!timis They're in the square here too, Grandmother! Because of Timișoara! Students, workers, everybody!
        A Are you wearing a hat?
        B Grandmother!
        A If you're going to do it, do it in a hat.
        @c_red 12>11 n=10-13
        ? The Town Hall. The County Committee.
        A We've run out of red cloth.
        B Use the reserve.
        A The reserve's been cut up. By the metre.
        B What does anybody want with so much red cloth?
        A There's some yellow missing too. And some blue.
        @c_bill 28>33 n=9-13
        ? The Carpați. The Văcaru residence, please.
        A Madam, your bill stands at eleven thousand lei.
        B Send it to the Works.
        A The Works sent it back.
        B Then send it to the County.
        A The County asks if you could pay tonight, madam. In cash. They're asking everybody.
        @c_eternal 24>25 n=10-13
        ? The newspaper. The lyceum, please. A question of grammar.
        A What's the past tense of "eternal"?
        B There isn't one.
        A There's going to have to be.
        @c_frozen 17>15 n=9-13
        ? The fire brigade. The Polyclinic.
        A They've ordered us to fill the engine and point it at the square.
        B Is there a fire in the square?
        A Not that I can see. There are people.
        B So what are you doing?
        A I've reported that the pump's frozen. I'm sitting next to it, holding its hand.
        @c_gate 48>26 n=9-13
        ? The garrison kitchen. The bakery.
        A Could you send the bread to the back gate from now on?
        B Why?
        A The lads at the front aren't allowed to talk to anybody. They look at your girl as if she were a window.
        B Then I'll send her twice a day.
        @c_bandages 57>58 n=8-13
        ? Public phone, the market. The night pharmacy.
        A Have you got any bandages?
        B How many?
        A All of them. For Thursday.
        B How do you know you'll be hurt on Thursday?
        A We don't. We're just good housekeepers.
        @c_prague 24>55 n=7-12
        ? The newspaper. An international line, Prague, the sister paper. Permit K-204.
        A Comrades! A few lines about your achievements this month?
        B The government's resigned.
        A ...Anything about agriculture?
        B It's resigned too.
        @c_collar 33>55 n=4-12 refuse
        ? Madam Văcaru. International, Vienna, the furrier. A permit? Do I sound to you like a woman with a permit?
        A Is my collar ready?
        B Yes, madam. Shall we send it to you?
        A Good God, no. Keep it there. I'll collect it in person.
        @c_wolf 12>28 n=3-12
        ? The Town Hall, the culture department. The Carpați.
        A What do you do with your bones?
        B Soup.
        A And after the soup?
        B Another soup. Why?
        A The zoo rang. The wolf's asking.
        @c_beard 25>43 n=5-12
        ? The lyceum. Block B2, Mr. Costea, please.
        A Mr. Costea, you've got a white beard. We need a Father Frost for the school party.
        B What would I have to do?
        A Hand out the presents.
        B What presents?
        A That's what the beard's for. They'll look at the beard.
        @c_control 51>18 n=2-12
        ? Bucharest, railway control. Valea Rece, the station.
        A Where's your 23:10?
        B It left at 23:10.
        A On which day?
        B You've never asked me that before.
        @c_yard 43>42 n=4-12
        ? Block B2. Block A4, the hall phone.
        A Have you got heating over there?
        B Ten minutes, at seven.
        A We get ours at six. If we all ran across the yard, everybody could have twenty.
        @d_sandu1 42>0 n=3-7 if=sandu_taken
        ? Block A4. No, don't put me through to anybody. I'm Sandu's mother.
        A He's twenty-four. He told a joke on the telephone. Eighteen months, they said.
        A Somebody must have heard it. I keep trying to think who was on that line.
        A He always liked you people at the Exchange. He said you sounded tired.
        A Well. Good evening.
        @d_sandu2 42>44 n=4-9 if=!sandu_taken
        ? It's Sandu, block A4. My cousin, at the hostel. I'll behave.
        A I've got a new one.
        B No.
        A It's about a telephone operator.
        B Sandu!
        A He hears a joke, and the next day he still hasn't told anybody. That's all. That's the joke.
        @d_lili1 43>12 n=3-8 if=lili_taken
        ? Block B2, second floor. The Town Hall, please. My name's Lili. They'll know.
        A My husband's at the Canal. Who do I give his boots to?
        B Did he go without boots?
        A He went without anything. He was in a telephone box.
        B Leave them at the counter. Write his name inside.
        A I've written mine in too. So he knows where they come from.
        @d_lili2 57>43 n=4-10 if=!lili_taken
        ? Public phone, the market. Block B2, my wife. I'm sober. You can smell the receiver.
        A Lili, I've got a chicken.
        B What sort of chicken?
        A A whole one. With a head.
        B ...Come home. The door's open.
        A You see? For the chicken, it's open.
        @d_pana1 34>0 n=4-10 if=pana_taken
        ? The Pană residence. It's his wife. I don't need a number.
        A They've sealed the cellar. They counted the jars, and then they ate one.
        A I'm not asking for anything. He used to ring at this time, from the shop. I picked up out of habit.
        A Can I stay on the line a little? You don't have to say anything. You never do.
        @d_pana2 27>43 n=4-10 if=pana_friend,!pana_taken
        ? Pană, at the Alimentara. Block B2, the hall. It's for your lady, not for you.
        A Miss Ana? Tell your husband that a bone's come in. With something on it.
        B Mr. Pană, he can hear you. He's the one who connected us.
        A Then good evening to him too! You see how much time that saves?
        = pass ana:3
        @d_pharm 57>58 n=4-10 if=pharm_taken
        ? Public phone, the market. The night pharmacy.
        A Miss, my heart drops. Same as always.
        B The lady who used to serve you isn't here any more.
        A When's she coming back?
        B There's a list of staff on the door. She isn't on it.
        @d_ducks1 54>41 n=5-11 if=couple_taken
        ? A trunk call from Orșova. An old woman. Number 41, the seamstress.
        A Mihaela? The dog hasn't barked.
        B This is her mother. Mihaela isn't here.
        A Has she left?
        B She got as far as the platform.
        A ...Then I'll let the dog in.
        @d_ducks2 41>0 n=5-9 if=couple_careful,!couple_taken
        ? Mihaela Dinu, on Willow Street. No number tonight. Just you.
        A You coughed, the other night. I was talking about ducks.
        A I've thought about it a lot. You only cough like that for somebody.
        A Your wife's coat has a torn lining. The whole stairwell's seen it. Tell her to bring it on Thursday. It won't cost her anything.
        = pass ana:4
        @d_ducks3 55>41 n=11-13 if=couple_free
        ? International. This is Vienna calling, for number 41. An incoming call doesn't need a permit, does it?
        A Mrs. Dinu? I'm to tell you that the trousers have arrived.
        B Both legs?
        A Both. They're drying on the radiator. It's warm all day here. They keep going over to touch it.
        = pass trust:1
        @d_ducks4 55>38 n=11-13 if=mihaela_free
        ? International, Trieste. Number 38, engineer Stan. The young lady says she hasn't got many coins.
        A Radu? It's me. There's a river here as well.
        B The phone rang that night, and then it stopped. I thought it was a wrong number.
        A It was me.
        B ...Are you warm?
        A I've got your trousers on. They're too big.
        @d_prof1 25>0 n=6-12 if=prof_taken
        ? The lyceum. It's Ilie, the caretaker. I'm not after a number.
        A The professor's satchel's still here. The brown one, with one buckle.
        A I opened it. Thirty-one essays, all marked. He gave everybody ten out of ten.
        A I'll hand them out on Monday. I just wanted somebody to know.
        @d_prof2 44>45 n=7-13 if=prof_taken
        ? The student hostel. The Home for the Elderly, please.
        A We've heard that Mr. Aurel knows the professor's poem by heart. The one about the snow.
        B He knows half of it.
        A We've got the other half. Could you put him on?
        B ...One moment. He wants to stand up for it.
        @d_prof3 31>0 n=6-12 if=prof_safe,!prof_taken
        ? Harap. No, nobody else tonight. I'd like to dedicate something to you.
        A It's a very short poem. It's called "The Cough".
        A "In the middle of the night a stranger caught cold, and that's why I'm still here." That's the whole thing.
        A It doesn't rhyme. I hope you'll forgive me. Neither did you.
        = pass trust:1
        @d_prof4 46>31 n=6-11 if=!prof_taken
        ? The repair cooperative. Professor Harap.
        A Your cake's ready.
        B Does the "e" still slip?
        A I've raised it. Now it sits a little above the others.
        B Leave it there. It's been through a lot.
        @d_veta1 46>36 n=7-13 if=veta_taken
        ? The repair co-op. Number 36, please. Yes, I know. Let it ring.
        A Good evening. Is that Mrs. Olaru's kitchen?
        B This flat's sealed. Who's speaking?
        A Nobody. It's about the cabbage rolls.
        B What about the cabbage rolls?
        A If you're going to eat them, let them rest until Thursday.
        @d_veta2 35>46 n=7-13 if=veta_taken,!iustin_taken
        ? Father Iustin. The repair cooperative, please.
        A Somebody's been leaving jars on Mrs. Olaru's doorstep. Empty ones, washed.
        B How many?
        A Nineteen, as of this morning.
        B Who's bringing them, Father?
        A I think it's what was in them.
        @d_veta3 36>0 n=7-12 if=veta_safe,!veta_taken
        ? It's Veta, dear. I haven't got a number for you tonight.
        A You ought to do something about that cough. I've left a jar with your wife. It's honey. It really is honey.
        A Don't thank me. I'm deaf in that ear.
        = pass ana:4
        @d_nurse1 16>15 n=8-12 if=ilinca_taken
        ? The maternity. The Polyclinic, personnel.
        A We're a nurse short.
        B We sent you a replacement.
        A She's from the poultry farm.
        B It was an exchange.
        A Every evening she counts the babies and asks me which ones are laying. Give us back Ilinca.
        @d_nurse2 15>0 n=8-12 if=!ilinca_taken
        ? The Polyclinic. It's Nurse Ilinca. It's you I want, just for a second.
        A Is your wife the one in the ugly coat? She waited here for four hours today, and gave up her turn twice.
        A I've put her at the front of the book. In ink. If anyone asks, she was always there.
        = pass ana:4
        @d_provo 14>56 n=6-11 if=provo1
        ? The Inspectorate. The public telephone at the station. Yes, the one that's out of order.
        A We've had a slip about you.
        B About me? But I'm one of yours!
        A I know. It says you shouted "Death to the tyrant". It's very well written.
        B You told me to shout it!
        A It doesn't say that on the slip.
        @d_boy1 57>43 n=11-13 if=deserter
        ? Public phone, the market. Block B2, please. I don't know the name. It's the flat where I washed the plate.
        A Is that the lady with the ugly coat?
        B Who's this?
        A I ate standing up in your kitchen. I've found some winter shoes.
        B Are you warm?
        A I'm in the middle of a queue, ma'am. It's the warmest place there is.
        = pass trust:1
        @d_boy2 13>48 n=11-13 if=boy_sold
        ? The militia post. The garrison, the duty officer.
        A That boy we sent you. He left his belt here.
        B He won't be needing it.
        A Is he on leave?
        B ...Keep the belt, Sergeant.
        @d_orange1 37>0 n=8-12 if=orange_given
        ? Hello? It's Ionuț. I want to talk to YOU.
        A I've eaten the orange. It took me two days.
        A I put the pips in the pot with the onion. Mama says nothing will come up.
        A If something comes up, half of it's yours. I've written your name on that side.
        A I don't know your name. I wrote "Exchange".
        = pass trust:1
        @d_orange2 45>27 n=8-12 if=kid_orange
        ? The Home for the Elderly. The Alimentara, please.
        A Mr. Aurel would like to know what an orange costs.
        B There aren't any.
        A He knows. He promised one to a child over the telephone. He's Father Frost this year.
        B ...Tell Father Frost I've got a lemon. We could paint it.
        @d_valve1 22>12 n=7-12 if=valve_dead
        ? The boiler shop. The Town Hall, the registry.
        A I've got two names for you. Moga, Vasile. Lupu, Ion.
        B Promotions or deaths?
        A The newspaper says promotions.
        B And what do you say?
        A I washed them. Put the other one.
        @d_valve2 15>22 n=7-12 if=valve_burst,!valve_dead
        ? The Polyclinic, the burns ward. The boiler shop, please.
        A Your two men are awake.
        B Thank God. What are they saying?
        A One of them wants to know if he'll lose the shift's pay.
        B Tell him I clocked him out myself. At six, like everybody.
        @d_iustin1 45>35 n=10-13 if=iustin_taken
        ? The Home for the Elderly. The parish house. Yes, I know. But Mr. Aurel insists.
        A Father?
        B The priest's away. This is the demolition crew.
        A Mr. Aurel would like to confess.
        B Lady, I drive a bulldozer.
        A He says in that case you go first. He's listening.
        @d_iustin2 12>35 n=10-13 if=church_vigil,!iustin_taken
        ? The Town Hall. Father Iustin, please.
        A Father, the bulldozer driver won't go in.
        B Did he say why?
        A He says there are forty old women in there, and one of them's his mother.
        B She's brought him his gloves. Tell him they're on the altar.
        @d_stefan1 22>0 n=10-12 if=stefan_taken
        ? The boiler shop. I don't want a number. Munteanu always did the ringing.
        A They took him from beside the valve. He asked them to wait till he'd closed it. They didn't wait.
        A Nobody else knows how to close it. We've been standing around it since Friday.
        A If you know who gave them his name, tell him it's at nine bars.
        @d_stefan2 22>26 n=10-12 if=strike,!stefan_taken
        ? The boiler shop. The bakery, please.
        A There are forty men here, sitting on a floor. Have you got anything?
        B Yesterday's.
        A Yesterday's is fine. What do we owe you?
        B Stay sitting.
        @d_tudor 25>47 n=10-13 if=tudor_taken
        ? The lyceum. The Patria cinema. The children are asking about Saturday.
        A Is there a film?
        B There's nobody to show it. The projectionist's gone.
        A And who are you?
        B I clean the seats. I found a ticket under row four, seat nine. It says: "The Rooster isn't one man."
        A ...Don't throw it away.
        @d_rooster 47>0 n=10-12 if=rooster_safe,!tudor_taken
        ? The Patria. I don't need a line. Are you alone there?
        A I've put two tickets aside for you. Row four, seats nine and ten.
        A There's no date on them. The film isn't finished yet.
        A They say it's good. At the end, the whole audience stands up.
        @d_lidia 24>23 n=10-12 if=lidia_taken
        ? The newspaper. It's Lidia Rusu. Yes. I'm back. The printing house.
        A Vasile, I've forgotten where we'd got to.
        B Page one. Are you all right?
        A For two days they asked me what colour ink is. I said black. I said less black.
        B I've found you a chair with a back to it.
        @d_pen1 14>0 n=10-12 if=informer
        ? Dobre. Stay on the line, colleague. Colleague! It sounds different now, doesn't it?
        A Your first report was very neat. "Mrs. Popa keeps a hen." I laughed for a whole minute.
        A Next time write to me about people. I already know about the hens.
        @d_pen2 43>42 n=10-13 if=informer
        ? Block B2, Mrs. Popa. Block A4... Hm. I'll be quick.
        A Dear, about that thing we were talking about.
        B Which thing?
        A The THING. I can't, on this line.
        B Why not? It's only the operator.
        A That's what I mean.
        @d_marcu1 16>32 n=13-13 if=marcu_taken
        ? The maternity. Dr. Marcu's flat, please. I know she isn't there.
        A Is there anybody in?
        B Her neighbour. I'm feeding the cat.
        A We've got a birth tonight, and nobody to do it. She kept a notebook, in the kitchen drawer.
        B Here it is. On the first page it says "Don't be afraid".
        A Read me the second one.
        @d_marcu2 14>13 n=11-13 if=marcu_watched,!marcu_taken
        ? The Inspectorate. The militia, please. It's about a man of ours.
        A Our man outside Dr. Marcu's window hasn't reported since yesterday.
        B He's not outside the window any more, Major.
        A Where is he, then?
        B On the second floor. She made him tea. He says he can see her much better from there.
        @d_minister 51>21 n=11-13 if=minister_reported
        ? Bucharest, the Ministry. The Works, Director Văcaru. This is the new Minister.
        A Văcaru, did you talk to my predecessor on the night of the storm?
        B What predecessor?
        A Very good. You'll go far.
        B How far do you mean, comrade Minister?
        @d_radio 43>46 n=12-13 if=costea
        ? Block B2, Mr. Costea. The repair cooperative.
        A I've got eleven people round my radio.
        B Isn't it loud enough?
        A It's too small. Can you make it any bigger?
        B Stand it in a saucepan. An empty one. You're bound to have one.
        @d_egg 43>0 n=4-10 if=egg
        ? Mrs. Popa, from block B2. It's about that egg you never saw.
        A The hen's stopped laying. It's the cold. I've put her in the wardrobe.
        A Your wife came and sang to her. I'm not saying that it helped.
        A I'm only saying that there's something on your doormat.
        = pass ana:4
        @d_socks 53>48 n=12-13 if=dumitru_taken
        ? A trunk call from Cluj. The garrison, please. I'm Private Dumitru's mother.
        A He hasn't written.
        B Private who, madam?
        A Dumitru. Size forty-three. I've knitted him some socks.
        B There's nobody of that name here.
        A Then give them to somebody with cold feet. They're already knitted.
        @d_sky 48>53 n=12-13 if=dumitru_sky,!dumitru_taken
        ? The garrison. Private Dumitru. My mother, in Cluj. I've swapped my bread for this call.
        A Mama, I told the others. About the sky.
        B What did they say?
        A Nothing. But at target practice today nobody hit anything. The sergeant's never seen such bad soldiers.
        B I'm so proud of you all.
        @d_florica 42>0 n=12-12 if=tim_heard
        ? Block A4. It's Florica. You put my sister through to me.
        A You weren't allowed to. I know that.
        A She's alive. She's under a table with the neighbours. They've got a radio, and half a cake.
        A I wanted you to have that too.
        = pass trust:1
        @d_veal 11>28 n=8-12 if=party_mad
        ? The County Committee. The Carpați.
        A It's about the veal.
        B What veal?
        A Correct. And about the birthday.
        B Whose birthday?
        A Correct. You're a credit to the catering trade.
        """#
}
