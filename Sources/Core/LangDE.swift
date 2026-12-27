// Copyright (c) 2026 @drclcomputers. All rights reserved.
//
// This work is licensed under the terms of the MIT license.
// For a copy, see <https://opensource.org/licenses/MIT>.

/// German. Sections, in any order: &ui (interface, same order as Loc.english), &dir (name|TAG for each line),
/// %1-%14 (newspaper and briefing of each night), @call (what the caller asks, then each line, then newspaper reports),
/// #event (title if it has one, each paragraph, then "choice | result"). One text per line. Straight quotes are converted.
enum LangDE {
    static let text = #"""
        &ui
        Neue Schicht
        Fortsetzen
        Beenden
        Nachtvermittler im Fernsprechamt. Valea Rece, Rumänien, 1989.
        Weiter
        Ton: an
        Ton: aus
        Bildzeilen: an
        Bildzeilen: aus
        Schicht verlassen
        LEITUNG GEHALTEN
        Gespeichert wird zu Beginn jeder Nacht.
        Werktätige des Kreises, vereinigt euch!  50 Bani
        (Die Seite ist weiß. Alle viertausend Exemplare.)
        Der Bäcker hat sie ins Schaufenster gehängt.
        GROSSE KUNDGEBUNG IN BUKAREST BEWEIST EINHEIT; BEGEISTERUNG UNTERBRICHT ÜBERTRAGUNG
        Auf dem Platz war ein Geräusch. Der Conducător hob die Hand. Das Geräusch verstand die Hand nicht. Es folgte patriotische Musik.
        WETTER|Ungewöhnlich mild für Dezember. Die Bürger könnten den Wunsch verspüren, vor die Tür zu gehen.
        HEUTE ABEND IM FERNSEHEN
        20:00  Nachrichten.  20:20  Gute.
        Gesang und Tanz über Stahl.
        Der Conducător besucht eine Hühnerfarm.
        Die Hühnerfarm dankt dem Conducător.
        Ein Film. Der Schluss fehlt.
        Testbild bei Kerzenlicht.
        22:00  Sendeschluss. Licht aus.
        Klick
        EINHEIT
        EINHEIT?
        AUFNAHME
        NICHT VERFÜGBAR
        MAJOR DOBRE
        Das schwarze Telefon.
        HEUTE NACHT
        DIREKTIVE Nr. %@
        GENEHMIGT
        Klick: weiter
        Klick: Schicht beginnen
        SCHICHTBERICHT
        Deine Akte: %@
        Geldbeutel: %@ Lei, %@ Kent
        Weiter
        dünn
        ein paar Seiten
        dick
        beim Major
        gut
        müde
        schwach
        in Gefahr
        "Das ist unser viertes Gespräch", sagt der Major und klappt die Akte zu. Man muss sie inzwischen verschnüren. "Ich wiederhole mich ungern. Nehmt ihm die Schnürsenkel ab."
        Im Morgengrauen bringen sie dich heim. Ein Auge ist zugeschwollen. Deine Hände hören nicht auf zu zittern, und morgen müssen sie Stecker in Löcher fädeln. Ana wäscht dir das Gesicht und fragt nichts, sehr laut.
        An den Fonds für öffentliche Ordnung ging ein Beitrag von %@ Lei. Eine Quittung hast du nicht bekommen.
        Um vier Uhr früh langweilst du ihn. "Geh nach Hause, Vermittler", sagt er. "Du redest gut. Das holt dich noch ein."
        An der Tür sagt er: "Ein anderes Gespräch wird es nicht geben. Nur noch eins."
        Deine Akte kommt zurück in die Schublade. Die Schublade bleibt einen Spalt offen.
        ZU HAUSE
        Nacht %@ von 14
        Geldbeutel
        %@ Schachteln
        Ana: %@
        Essen
        Heizung
        Medizin für Ana
        Miete, Block B2
        Bleibt übrig
        1 Kent verkaufen (+25)
        Schlafen
        Mietschulden kommen in deine Akte.
        Ana braucht Medizin.
        Ana wird hungern.
        Heute Nacht wird es kalt.
        Im Treppenhaus verstummen die Leute, wenn du vorbeigehst. Keiner hält Ana mehr einen Platz in der Schlange frei.
        Wieder hat jemand Kartoffeln vor die Tür gelegt. Kein Zettel.
        Alles ist bezahlt. Keiner hat geklopft.
        Ana hält dir einen kalten Löffel ans Auge. "Durftest du dich wenigstens setzen?" sagt sie.
        Ana ist heute nicht aufgestanden. Sie sagt, die Decke sei recht interessant, wenn man sie näher kennt.
        Anas Hände sind kalt, und sie versteckt sie, damit du es nicht merkst.
        Ana sagt guten Abend, wie du es im Dienst sagst, und lacht über sich selbst.
        Ana ist im Stuhl eingeschlafen, mit einer Lebensmittelkarte als Lesezeichen.
        Ana legt deine Hand auf ihren Bauch. "Warte", sagt sie. Ihr wartet beide.
        Ana hat dem Heizkörper wieder etwas vorgesungen.
        Ana fragt, ob heute Nacht jemand Nettes angerufen hat.
        Ana hat von Frau Popa stricken gelernt. Was es wird, ist noch nicht klar.
        Ana sagt, es habe Schluckauf. Du horchst. Es stimmt.
        Ana hat das Bettchen an den Ofen gerückt, dann weg davon, dann wieder zurück.
        Du hast %@ Zettel durch das Rohr geschickt. Für dich waren das Nummern. In der Schlange nach Brot, jetzt, wo es Brot gibt, lernst du die Namen.
        WAS AUS IHNEN WURDE
        Emil Harap kam im Januar zurück, ohne Brille. Er fragte nach den einunddreißig Aufsätzen.
        Emil Harap veröffentlichte das Gedicht über den Schnee. Die Kritik fand es sehr gehorsam.
        Mihaela und Radu kamen in verschiedenen Monaten frei, in verschiedenen Städten. Keiner von beiden hat ein Telefon.
        Mihaela hat in Linz eine Schneiderei eröffnet. Im Schaufenster hängt eine Hose, die nicht zu verkaufen ist.
        Mihaela und Radu leben in Linz. Ihr Sohn darf nicht schwimmen.
        Gogu Pană hat nie wieder Fleisch verkauft. Er verkauft Telefone.
        Gogu Pană hat die erste private Metzgerei im Kreis eröffnet. Er gibt dir Nacken und schreibt es nie auf.
        Dr. Marcus Name stand auf dem zwölften Schein. Da stand Lungenentzündung.
        Dr. Marcu fährt immer noch mit dem Rad zur Arbeit. Das Mädchen aus Bett neun ist ihre Assistentin.
        Tanti Veta kam nie nach Hause. Neunzehn Familien haben ein Glas Quittenmarmelade im Regal, ungeöffnet.
        Tanti Veta hat keine Schwester. An ihrem Namenstag kamen neunzehn Gäste, und keiner erklärte, warum.
        Die Mutter des Soldaten Dumitru legt immer noch zwei Paar Socken auf die Heizung.
        Soldat Dumitru bekam seinen Helm zurück, gespült.
        Das Kino Patria machte im Frühjahr wieder auf. Keiner kam mit dem Projektor zurecht.
        Der Boulevard wurde nie fertig. Er endet dort, wo die Kirche stand.
        Ionuț arbeitet bei der Telefongesellschaft. Er sagt, das liege an einem alten Mann mit tiefer Stimme und an einer Orange.
        Das Kind heißt %@ und redet ununterbrochen.
        %@ Gespräche.  %@ Zettel geschickt.  %@ davon umsonst.  %@-mal gehustet.
        Acht Enden. Das war eins davon. Klick führt zum Titel.
        Leitung %@ hat das Warten aufgegeben.
        Du hast Leitung %@ abgewiesen.
        Du hast Leitung %@ getrennt.
        Der Strom ist weg. Die Lampen laufen auf Batterie.
        Das letzte Gespräch ist zu Ende. Sechs Uhr.
        Falsche Leitung: %@.
        %@, %@: "Falsch verbunden, Kollege."
        Abgewiesen: %@.
        Auf Leitung %@ ruft niemand an.
        Zuerst der rote Stecker. Er nimmt das Gespräch an.
        Zettel geschickt: %@.
        Zettel geschickt. Hoffentlich war es der richtige Satz.
        (du hast nicht zugehört)
        (abgewiesen)
        (die Leitung verstummt)
        (Du hustest.)
        ...Na ja. Es ist spät. Gute Nacht.
        ...Wie gesagt, ein schöner Winter. Gute Nacht.
        ...Die Suppe kocht über. Gute Nacht.
        Das Kennwort? Seit wann gibt es ein Kennwort?
        Das Wort ist... KIES? Es war ein Stein.
        Und das Wort, ja, das hatte ich. GRANATE.
        Ich darf das Wort nicht sagen, oder?
        Das Wort ist GRANIT.
        GRANIT. Stimmt das?
        Man hat mir gesagt, ich soll GRANIT sagen.
        kein Kennwort
        kein gültiger Schein
        Leitung 52 ist gesperrt
        Ausgangssperre
        Verleumdung
        Schieberei
        Flucht
        Flugblätter
        Codewörter
        Versammlung
        Gerücht
        Befehl
        EINER WENIGER | Ein Teilnehmer auf Leitung %@ wurde vorgeladen, um über seine Ausdrucksweise zu sprechen. Die Leitung ist frei für einen neuen Teilnehmer.
        BEDAUERLICHE TÜCHTIGKEIT | Eine Person unter der Nummer %@ wurde zwei Tage lang zu nichts Bestimmtem befragt. Man dankte ihr für ihre Geduld.
        Nachttarif
        Verbundene Gespräche: %@
        Vorschriftsgemäß abgewiesen: %@
        Falsch verbunden: %@
        Verloren, getrennt, abgewiesen: %@
        Meldungen angenommen: %@. Der Kreis dankt
        Meldungen ohne jedes Vergehen: %@
        Gegen den Befehl verbunden. Leitung %@ mit %@: %@
        Leitung %@: %@. Wir haben es gehört. Dein Zettel kam nie
        Soll: 1. Geliefert: %@
        Nachttarif. Keiner hat dafür unterschrieben
        Zettel: 0. Es ist niemand mehr da, der sie annimmt
        Ausgezahlt
        Melden (R)
        Husten (C)
        Bericht unterschreiben
        06:00. Die Schicht ist vorbei.
        Leertaste: schneller    Esc: Pause
        SCHNELL >>
        Akte: %@
        DEFEKT
        ZU WEM?
        KLINGELT
        FALSCH
        SPRECHEN
        BEENDET
        FREI
        HÖREN
        Taste %@
        GEMELDET
        Setz die Kopfhörer auf.
        VERZEICHNIS
        DIREKTIVEN
        die Vermittlung
        SCHEINE FÜR DIE 55:
        CODEWÖRTER:  Quittenmarmelade,  reife Walnüsse
        WEITER IN KRAFT, ZU MELDEN:
        Beleidigung der Partei oder des Conducătors
        Verkauf oder Tausch unter der Hand
        Pläne, über die Grenze zu gehen
        Schreibmaschinen, Flugblätter
        die Codewörter oben
        Streiks, Versammlungen
        der Name Timișoara
        Sie wollen eine Nummer. Zieh den WEISSEN Stecker von Paar %@ zu dieser Buchse.
        Grüne Lampe: Sie haben aufgelegt. Klick auf einen Stecker im Schrank, um das Paar freizumachen.
        Eine Lampe brennt. Nimm einen ROTEN Stecker und steck ihn in diese Buchse, um abzunehmen.
        Der hier will nur mit dir reden. Lass ihn.
        Verbunden. Leuchtet noch eine Lampe, nimm ein anderes Paar. Die Nummer ist Reihe und Platz: 25 ist Reihe 2, Buchse 5.
        Eine Beleidigung gehört? Klick auf die Worte, dann "Melden". Oder auch nicht. Mit HÖREN unter einem Paar wechselst du das Gespräch.
        Um abzuweisen, zieh den roten Stecker heraus und lass los. Die Liste der Scheine steht unter DIREKTIVEN.
        Die Zeiger sind über den Schaltern HÖREN. Im Roten: Es ist noch jemand in der Leitung.
        Der Major will bis morgen früh einen Zettel. Jede Leitung genügt. Er prüft es erst morgen.
        Mitternacht. Ab jetzt erreichen die 30er und 40er nur noch 11-18 und die 58.
        Wer ist der Hahn? Achte auf lila Tinte, Schreibfehler, Nachtarbeit.
        AMTLICH
        ARBEIT
        PRIVAT
        STADT
        FERN
        Am nächsten Tag
        Zwei Tage später
        Drei Tage später
        Vier Tage später
        Fortsetzen - %@ % geschafft
        Enden: %@/%@
        ENDEN
        Noch nicht gefunden
        Klick irgendwohin, um zurückzugehen.
        Zu Hause wartet jemand in der Kälte auf dich. Vergiss sie.
        Der Major ärgert sich nicht ewig. Finde heraus, was er beim vierten Mal macht.
        Einen guten Stift, den man geschenkt bekommt, bezahlt man später.
        Bitte in der letzten Nacht um etwas zu lesen.
        Wenige Zettel, viele Freunde. Und ein bestimmter Befehl kommt nie an.
        Tu im Morgengrauen genau, was man dir sagt.
        Hinter deinem Stuhl ist ein Hebel. Hast du dich nie gefragt, wozu?
        Fall nicht auf. Nicht im Guten, nicht im Schlechten. Halt einfach durch.
        Stimmen: alles
        Stimmen: ein paar Silben
        Stimmen: keine
        Die Lampen in Reihe %@ sind durchgebrannt. Achte auf das Schild, das klappert.
        Jemand hat die Lampen in Reihe %@ gewechselt.
        Leitungen gekreuzt. Eine Weile hörst du auch Fetzen aus den anderen Gesprächen.
        Die Heizung ist aus, der Schrank friert zu. Wisch ihn mit der Maus frei.
        &dir
        Kreiskomitee|KOMITEE
        Rathaus|RATHAUS
        Milizposten|MILIZ
        Inspektorat|INSPEKT.
        Poliklinik|KLINIK
        Entbindungsstation|GEBURTEN
        Feuerwehr|FEUERW.
        Bahnhof|BAHNHOF
        Werk: Direktor|DIREKTOR
        Werk: Kesselhaus|KESSEL
        Druckerei|DRUCKEREI
        Zeitung|ZEITUNG
        Lyzeum Nr. 2|LYZEUM
        Bäckerei|BÄCKEREI
        Alimentara Nr. 5|ALIMENT.
        Rest. Carpați|CARPAȚI
        Harap, Emil|HARAP
        Marcu, Stela, Dr.|DR.MARCU
        Văcaru, privat|VĂCARU
        Pană, privat|PANĂ
        Pater Iustin|P. IUSTIN
        Olaru, Veta|VETA
        Familie Ionescu|IONESCU
        Stan, Radu, Ing.|R. STAN
        Dinu, Schneiderin|SCHNEID.
        Block A4, Flur|BLOCK A4
        Block B2, Flur|BLOCK B2
        Studentenheim|STUDENTEN
        Altersheim|ALTERSH.
        Reparatur-Koop|REPARAT.
        Kino Patria|KINO
        Garnison|GARNISON
        Bukarest|BUKAREST
        Timișoara|TIMIȘOARA
        Cluj|CLUJ
        Orșova|ORȘOVA
        AUSLAND|AUSLAND
        Zelle, Bahnhof|ZELLE BHF
        Zelle, Markt|ZELLE MKT
        Nachtapotheke|APOTHEKE
        %1
        Montag, 20. November 1989
        KONGRESS IN EINER ATMOSPHÄRE BEBENDER BEGEISTERUNG ERÖFFNET
        Die Delegierten applaudierten einundvierzig Minuten. Der Applaus wurde dann unterbrochen, damit die Eröffnungsworte gesprochen und beklatscht werden konnten.
        NACHTVERMITTLER GESUCHT|Fernsprechamt Nr. 3, Valea Rece. Klare Aussprache, ruhige Hände, gesunde Akte. Beheizte Räume.
        Du bist der neue Nachtvermittler. Ich bin Major Dobre. Ich bin der Grund, warum das Gebäude beheizt ist.
        Heute Nacht verbindest du nur. Abnehmen, anhören, wen sie wollen, durchstellen. Das kann ein Kind. Der Letzte hatte elf Jahre Zeit, es zu lernen, und sieh ihn dir an.
        Du kannst nicht allen gleichzeitig zuhören. Das kann keiner. Such dir die Gespräche aus, die zählen. Und wenn du mal etwas melden willst, schick mir eine kleine Notiz. Dafür gibt es einen Knopf: Melden.
        Morgen oder übermorgen bitte ich dich um eine Kleinigkeit. Gute Nacht.
        Jeden Anrufer mit der gewünschten Leitung verbinden. Höflich. Ohne Geplauder.
        %2
        Mittwoch, 22. November 1989
        ERNTE BRICHT ALLE REKORDE, AUCH DEN GEBROCHENEN REKORD VOM VORJAHR
        Sechzig Millionen Tonnen Getreide wurden eingebracht. Bürger, denen kein Brot aufgefallen ist, werden daran erinnert, dass Brot eine Form der Ungeduld ist.
        ÜBER DEN HUMOR|Es gibt den gesunden Humor, der verbindet, und den feindlichen Humor, der am Telefon erzählt wird. Der zweite hat ein Publikum, das er nicht erwartet.
        Dobre. Du hast es gut gemacht. Keiner hat sich beschwert, oder es wurde keiner durchgestellt, um sich zu beschweren.
        Jetzt die Kleinigkeit. Leg den Schalter unter einer Schnur um, und du kannst mithören. Beleidigt jemand die Partei oder den Conducător, klickst du die Worte an und schickst mir den Zettel.
        Klick die richtigen Worte an. Ich verschwende ungern einen Wagen.
        VERLEUMDUNG: Beleidigungen der Partei, ihrer Führung oder ihrer Errungenschaften sind zu melden.
        %3
        Freitag, 24. November 1989
        CONDUCĂTOR EINSTIMMIG WIEDERGEWÄHLT. NACHZÄHLUNG BESTÄTIGT: MEHR ALS EINSTIMMIG
        Der Saal erhob sich siebenundsechzig Mal. Zwei Delegierte erholen sich von ihren Knien.
        RATIONELLE ERNÄHRUNG|Die Wissenschaft bestätigt: Ein Erwachsener braucht weniger Kalorien, als er sich einbildet. Hunger ist oft Durst. Durst ist oft Gewohnheit.
        Aus den Läden verschwindet Fleisch. Fleisch läuft nicht. Irgendwer trägt es hinten hinaus.
        Jeder, der verkauft, was ihm nicht gehört, für Lei, für Kent oder für einen Gefallen: Ich will seine Stimme.
        Du hast doch eine schwangere Frau. Ihr stünde dieses Fleisch zu, wenn man es recht bedenkt.
        SCHIEBEREI: Verkauf und Tausch von Waren außerhalb der Läden sind zu melden.
        %4
        Dienstag, 28. November 1989
        NACHBARLÄNDER ERLEBEN WETTER
        Gewisse Ereignisse in Berlin und Prag sind jahreszeitlich bedingt. Unser eigenes Klima ist stabil und wird es bleiben.
        SCHEINE|Auslandsgespräche erfordern einen Schein. Scheine erteilt das Scheinamt an Inhaber eines Scheins zum Betreten des Scheinamts.
        Ausland. Ab heute Nacht bekommt keiner die 55 ohne einen Schein von deiner Liste. Steht die Nummer nicht drauf, ziehst du den Stecker.
        Und die Donau. Jeden Winter halten sie ein paar Idioten für schmaler, als sie ist. Hörst du jemanden, der hinüber will, will ich es auch hören.
        Meine Leute sind manchmal mit in der Leitung, zur Gesellschaft. Du wirst es nicht merken.
        AUSLAND (55): nur mit einem Schein von der Liste verbinden.  FLUCHT: Pläne, über die Grenze zu gehen, sind zu melden.
        %5
        Freitag, 1. Dezember 1989
        REKORDMENGEN AN STROM EINGESPART, DANK DER DUNKELHEIT
        Zum Wohle der Bevölkerung finden heute Abend planmäßige Abschaltungen statt. Glühbirnen über 40 Watt sind abzugeben.
        MITTEILUNG DER BAHN|Der öffentliche Fernsprecher am Bahnhof (56) ist bis zum 15. Dezember defekt und kann von niemandem benutzt werden.
        Irgendwer tippt Dreck und lässt ihn in der Brotschlange liegen. Jede Schreibmaschine im Kreis ist bei uns gemeldet. Wir haben Proben. Wir haben eine Schublade voller Buchstaben "e".
        Also: nicht gemeldete Schreibmaschinen, Flugblätter, Kohlepapier. Schick mir die Worte.
        Heute Abend geht das Licht aus. Es geht für alle aus. Arbeite weiter. Die Ruflampen laufen auf Batterie.
        FLUGBLÄTTER: Nicht gemeldete Schreibmaschinen und Flugblätter sind zu melden.
        %6
        Montag, 4. Dezember 1989
        WERKTÄTIGE BIETEN SPONTAN AN, SONNTAGS ZU ARBEITEN
        Das Angebot wurde angenommen, bevor es gemacht wurde. An der Brücke wird eine neue Losung enthüllt: DIE ZUKUNFT IST HELL.
        REZEPT DER WOCHE|Festtagstorte ohne Eier, Butter, Zucker und Mehl. Man nehme einen sauberen Teller.
        Wir haben bei Orșova einen Jungen gefasst. Am dritten Tag war er sehr gesprächig. Sie benutzen Küchenwörter.
        "Quittenmarmelade", in Gläsern. "Reife Walnüsse", in Säcken. Jedes ist ein Deserteur oder ein Flüchtling, der von Speisekammer zu Speisekammer gereicht wird.
        Wenn du diese Wörter hörst, geht es nicht um Nachtisch.
        CODEWÖRTER: "Quittenmarmelade" und "reife Walnüsse" bedeuten Flüchtlinge. Melde, wer sie ausspricht.
        %7
        Mittwoch, 6. Dezember 1989
        VÄTERCHEN FROST FÜR DEN 30. DEZEMBER BESTÄTIGT
        Gerüchte über eine frühere, bärtige Gestalt im Zusammenhang mit dem 6. Dezember entbehren jeder Grundlage. Vor Türen abgestellte Stiefel werden eingezogen.
        WENIGER FEINDE DENN JE|Der Kreis bittet jede Einrichtung, das Tempo zu halten, in dem ihre Zahl zurückgeht.
        Die Buchhaltung war bei mir. Das Amt hinkt hinterher. Andere Ämter finden zwei, drei pro Woche.
        Also gibt es heute ein Soll. Ein Name bis zum Morgen. Mindestens einer.
        Wenn niemand etwas Falsches sagt, dann hat jemand etwas gesagt, was du nicht verstanden hast. Denk darüber nach.
        SOLL FÜR HEUTE: Mindestens 1 Zettel muss geschickt werden.
        %8
        Samstag, 9. Dezember 1989
        DANK AN DIE BÜRGER FÜR FRÜHES ZUBETTGEHEN
        Ein ausgeruhtes Volk ist ein ruhiges Volk. Private Gespräche nach Mitternacht führen nachweislich zu Ermüdung.
        FERNSPRECHER|Der Fernsprecher am Bahnhof ist weiterhin defekt. Personen, die behaupten, von dort anzurufen, irren sich.
        Ausgangssperre auf den Drähten. Nach Mitternacht erreichen die Privatleitungen, die Dreißiger und Vierziger, nur noch die amtlichen und die Apotheke. Sonst niemanden.
        Keine Ausnahmen für Liebe, Schach oder Schlaflosigkeit. Schau auf die Uhr, bevor du irgendetwas einsteckst.
        Wie geht's Ana? Siebter Monat? Achter? Bei meiner war es eine leichte Geburt. Allerdings wurde damals geheizt.
        AUSGANGSSPERRE: Nach 00:00 dürfen 31-48 nur mit 11-18 oder der Apotheke (58) verbunden werden.
        %9
        Dienstag, 12. Dezember 1989
        FEINDLICHES GEFLÜGEL
        In mehreren Treppenhäusern wurden Flugblätter mit einem kindlich gezeichneten Hahn gefunden. Die Bevölkerung hat sie angewidert abgegeben, manche sogar zweimal.
        WERK ÜBERTRIFFT SICH SELBST|Das Chemiewerk meldet 116 %. Kessel Nummer zwei wurde für andere Aufgaben freigestellt.
        Man nennt ihn den Hahn. Cocoșul. Er hat bestimmt auch dich angerufen. Dich rufen sie alle an.
        Bis zum Morgen will ich einen Namen. Hör allen zu. Lila Tinte, Schreibfehler, was du findest. Du sagst es mir nach der Schicht.
        Und im Werk redet man davon, sich hinzusetzen. Versammlungen jeder Art: Ich will sie.
        VERSAMMLUNG: Streiks und Zusammenkünfte sind zu melden.  Finde heraus, wer DER HAHN ist.
        %10
        Donnerstag, 14. Dezember 1989
        SCHNEE FÄLLT PLANMÄSSIG
        Vier Züge ruhen zwischen den Bahnhöfen aus. Die Reisenden berichten von einer warmen Atmosphäre.
        KONTROLLE IM FERNSPRECHAMT|Am Schrank des Amtes Nr. 3 wurden unerlaubte Bleistiftnotizen gefunden und mit großer Sorgfalt entfernt.
        Der Schnee reißt die Drähte herunter. Du wirst nur die Hälfte hören. Melde die Hälfte, die du hörst.
        Mein Inspektor sagt, du hättest Namen auf den Schrank geschrieben. Mit Bleistift. Wir haben das für dich weggemacht. Seine Stadt sollte man auswendig kennen.
        Ich kenne sie.
        STURM: Die Leitungen sind schlecht, Worte gehen verloren. Das ist keine Entschuldigung.
        %11
        Sonntag, 17. Dezember 1989
        IN TIMIȘOARA IST NICHTS GESCHEHEN
        Bürgern, die gefragt haben, was dort nicht geschehen ist, wird mitgeteilt, dass es bereits den zweiten Tag in Folge nicht geschieht.
        SPORT|Alle Spiele im Westen des Landes sind aus technischen Gründen verschoben. Auch die Straßenbahnlinien sind verschoben.
        Kurz und knapp. Leitung 52. Keiner hinaus, keiner herein. Ruft Timișoara an, ziehst du den Stecker, und du hast Wind gehört.
        Wer das Wort laut ausspricht, kommt auf einen Zettel. Und wenn er Erdkundelehrer ist.
        Frag mich heute Nacht nichts.
        LEITUNG 52 IST GESPERRT: Alle Gespräche von und nach Timișoara abweisen. Melde jeden, der die Stadt nennt.
        %12
        Dienstag, 19. Dezember 1989
        ROWDYS
        Eine Handvoll Rowdys, bezahlt in Devisen, wurde vom gesamten Volk verurteilt. Von wem genau, wird dem Volk zu einem späteren Zeitpunkt mitgeteilt.
        TANNENBÄUME|Tannen für das Neujahrsfest dürfen nicht in Gruppen von mehr als drei Personen getragen werden.
        Heute Nacht sitzt ein Mann auf dem Stuhl neben dir. Er wird sich nicht vorstellen.
        Er ist zu deinem Schutz da. Falls du dir einen Husten zugezogen hast, würde ich ihn loswerden, bevor er kommt.
        Leitung 52 bleibt gesperrt. Alles andere bleibt verboten.
        NEBEN DIR SITZT EIN INSPEKTOR. Husten geht heute nicht. Einen Stecker ziehen geht immer.
        %13
        Mittwoch, 20. Dezember 1989
        AUSNAHMEZUSTAND MIT FREUDE BEGRÜSST
        Gruppen von mehr als fünf Personen werden aufgelöst. Familien mit sechs Personen werden um Augenmaß gebeten.
        VON DER REDAKTION|Diese Zeitung hat nichts hinzuzufügen. Diese Zeitung wüsste es zu schätzen, wenn man bemerkte, dass sie nichts hinzuzufügen hat.
        Kennwort heute Nacht: GRANIT. Wer es nicht hat, hat kein Telefon. Mir egal, wer brennt.
        Fünfundzwanzig Jahre habe ich... nein. Schon gut.
        Ist dir aufgefallen, dass mich heute keiner aus Bukarest angerufen hat? Haben sie dich angerufen?
        KENNWORT: Nur verbinden, wer GRANIT sagt. Alle anderen abweisen.
        %14
        Donnerstag, 21. Dezember 1989
        -
        -
        -|-
        Du hast die Kundgebung gehört. Alle haben sie gehört. Die Übertragung lief vier Sekunden zu lang.
        Heute Nacht gibt es keine Zettel. Die Jungs am anderen Ende des Rohrs sind heimgegangen, sich umziehen.
        Verbinde einfach, wen ich dir sage, Vermittler. Heute Nacht ist nur wirklich, was durch deinen Schrank geht.
        Es gibt keine Direktiven mehr.
        @n1_docs
        Guten Abend, Vermittlung. Hier die Poliklinik. Nummer 58, bitte.
        Nachtapotheke? Hier die Poliklinik. Haben Sie Aspirin?
        Wir haben ein Plakat über Aspirin.
        Und das Aspirin?
        Auf dem Plakat steht, es sei reichlich vorhanden.
        ...Ich schicke jemanden, der sich das Plakat ansieht.
        @n1_nelu
        Hoppla, eine neue Stimme! Hier Nelu, aus der Tagschicht. Nein, nicht verbinden. Ich rufe dich an.
        Wollte nur sehen, ob du dich nicht selbst eingesteckt hast. Wie ist der Stuhl? Ich hab ihn elf Jahre gewärmt.
        Hör zu. Der rote Stecker nimmt ab, der weiße verbindet. Wenn die grüne Lampe leuchtet, ziehst du beide.
        Und das Dritte: Auf diesem Schrank ist keiner langweilig. Nicht nach zehn Uhr abends.
        Gib Ana einen Kuss von mir. Dezember, oder? Leg was zurück. Gute Nacht, Kollege.
        @n1_veta
        Hallo, mein Lieber? Hier Tanti Veta, aus der Mühlenstraße. Ich möchte meine Schwester, auf der 46.
        Lenuța, bist du's?
        Hier ist die Reparaturgenossenschaft, gute Frau. Wir reparieren Radios.
        Deine Stimme ist aber tief geworden. Isst du auch?
        Gute Frau, hier ist Nummer sechsundvierzig.
        Dann mach ich's kurz. Für die Krautwickel: zweihundert Reis, und lass sie bis Donnerstag ziehen.
        ...Bis Donnerstag. Danke, gute Frau.
        @n1_vac
        Direktor Văcaru, vom Werk. Zu mir nach Hause. Das ist die 33, falls man Ihnen nicht gesagt hat, wer ich bin.
        Stell den Wein raus. Der Delegation haben die Zahlen gefallen.
        Welche Zahlen?
        Die ich ihnen gegeben habe. Hundertzwölf Prozent.
        Wovon, Schatz?
        Vom Plan! Keiner fragt, wovon. Ist Schinken da?
        Schinken ist immer da, Costică. Das ist es ja, was mich beunruhigt.
        @n1_prof
        Emil Harap, ich unterrichte am Lyzeum. Würden Sie mir die 25 geben? Der Hausmeister müsste noch da sein.
        Herr Ilie, ich habe meine Tasche im Lehrerzimmer vergessen. Braun, eine Schnalle.
        Hier ist sie, Herr Professor. Schwer wie eine Gans. Was haben Sie denn da drin?
        Hausaufgaben. Einunddreißig Aufsätze: "Warum ich meine Fabrik liebe".
        Gute dabei?
        Ein Mädchen schreibt, sie liebt sie, weil ihr Vater von dort nach Hause kommt. Ich habe ihr eine Eins gegeben.
        @n1_ana
        Ich bin's. Sei nicht böse, ich steh im Flur, am Telefon vom Block.
        Ich wollte nur hören, wie du es sagst. "Vermittlung, guten Abend." Sag's noch mal.
        Du klingst wie ein Mann mit einem warmen Büro. Als ich gewählt habe, hat das Kleine getreten.
        Die Heizung ist wieder aus. Ich hab deinen Mantel an, den hässlichen. Er ist das Wärmste, was du besitzt.
        Komm heil nach Hause. Ich heb dir das halbe Brot auf.
        @n2_mil
        Milizposten. Sergeant Bâcu. Gib mir das Restaurant, das Carpați.
        Ist der Tisch am Ofen frei?
        Für Sie, Sergeant, ist auch der Ofen frei.
        Und das Schnitzel?
        Das Schnitzel ist eine Frage der Definition.
        Ist es Fleisch?
        Es war in der Nähe von Fleisch, Genosse Sergeant.
        @n2_joke
        Hallo, hier Sandu aus Block A4. Gib mir das Studentenheim, da wohnt mein Cousin.
        Kennst du den schon? Kommt einer in den Laden. "Haben Sie kein Fleisch?"
        "Nein, wir haben hier keinen Fisch. Der Laden, der kein Fleisch hat, ist gegenüber."
        Du kennst ihn!
        Den kennt jeder. Mir hat ihn die Verkäuferin erzählt.
        Dann einer, den sie noch nicht kennen. Warum fährt der Conducător nie ans Meer? Die Flut kommt rein und steht nicht für ihn auf.
        Sandu, um Gottes willen, das ist ein Telefon.
        COUSIN EINES STUDENTEN BERICHTIGT | Alexandru S., 24, aus Block A4, wurde eingeladen, über den Unterschied zwischen Humor und Feindseligkeit nachzudenken. Er wird achtzehn Monate nachdenken.
        @n2_prof
        Guten Abend, hier Harap. Das Kino Patria bitte, den Vorführraum.
        Tudor! Was zeigst du am Freitag?
        Dasselbe wie letzten Freitag. Den Traktorfilm.
        Heiratet das Mädchen immer noch den Traktoristen?
        Die Rolle hab ich herausgeschnitten. Jetzt sieht sie ihn elf Minuten lang nur an. Die Leute weinen.
        Du bist der letzte Künstler in dieser Stadt. Dasselbe Schach, derselbe Abend?
        Bring deine eigene Glühbirne mit.
        @n2_boiler
        Ștefan Munteanu, Kesselhaus, vom Werk. Ich brauche den Direktor. Im Büro, nicht zu Hause, da versteckt er sich.
        Genosse Direktor, Ventil sechs hält nur noch mit Draht. Ich hab's dreimal gemeldet.
        Dann hören Sie auf zu schreiben, Munteanu. Auch Papier ist eine geplante Ressource.
        Wenn es hochgeht, geht es mit neun Mann daneben hoch.
        Vor Ende des Kongresses geht es nicht hoch. Das ist eine Anweisung.
        An mich oder an das Ventil?
        Gute Nacht, Munteanu.
        @n2_drunk
        Telefonzelle, am Markt. Gib mir mal... Block B2. Das Flurtelefon. Meine Frau wohnt im zweiten Stock.
        Lili? Lili, mach auf, wenn ich komme. Ich steh seit Mittag in der Schlange.
        Du sitzt seit Mittag in der Kneipe.
        Die Kneipe WAR die Schlange! Fünfzehn Jahre schufte ich für diese Banditen, und dieser Schuster kann mir nicht mal ein Huhn geben!
        Leg auf. Leg sofort auf.
        Ein Schuster, Lili! Uns regiert ein Schuster und seine Frau, die Chemikerin, die Wasser nicht buchstabieren kann!
        BUMMELANT ENTLARVT | Ein Bewohner von Block B2, der die Führung aus einer Telefonzelle verleumdet hat, leistet nun seinen Beitrag zum Donaukanal. Seine Nachbarn sind angeblich erleichtert. Das hat man auch den Nachbarn gesagt.
        @n2_veta
        Hier Veta, mein Lieber, Mühlenstraße. Meine Schwester bitte. Die mit der tiefen Stimme. Die Werkstatt.
        Lenuța? Ich hab's mit zweihundert Reis versucht.
        Und wie war es, gute Frau?
        Zu salzig. Zwei Wickel sind im Topf aufgegangen.
        Das tut mir leid. Und die anderen?
        Die anderen haben gehalten. Sag das der Familie.
        @n3_pana
        Alimentara Nummer fünf, Pană. Das Carpați bitte. Die Küche.
        Sag dem Koch, die Lieferung ist da. Füße und Schnäbel.
        Nur Füße und Schnäbel?
        Auf dem Schein nur Füße und Schnäbel.
        Und neben dem Schein?
        Neben dem Schein zwei Schweinekeulen und ein Nacken. Vierzig das Kilo, oder Kent. Hintertür, vor fünf.
        Du bist ein Patriot, Gogu.
        SCHIEBER RAUS AUS UNSEREN LÄDEN! | Gh. Pană, Verkaufsleiter, versteckte vor dem werktätigen Volk zwei Schweinekeulen und einen Nacken. Der Laden öffnet wieder unter ehrlicher Leitung, sobald es darin etwas zu verkaufen gibt.
        @n3_coffee
        Nachtapotheke. Herrn Pană, zu Hause. Nein, nicht im Laden. Zu Hause.
        Herr Pană, die Dame mit dem Herzen fragt, ob Sie echten Kaffee bekommen haben.
        Echten? Fräulein, in diesem Land gibt es nur Eichelkaffee, und wir sind dankbar.
        Sie würde mit den Herztropfen bezahlen. Den Schweizer.
        ...Zweihundert Gramm. Wickeln Sie die Tropfen in Zeitung. In die Titelseite, da schaut keiner hin.
        APOTHEKENSKANDAL UM "HERZ" | Schweizer Tropfen wurden gegen Kaffee getauscht. Die Apothekerin wurde von ihren Pflichten entbunden. Der Kaffee wurde beschlagnahmt und wird untersucht, Tasse für Tasse.
        @n3_lidia
        Die Zeitung, Nachtredaktion. Lidia Rusu. Die Druckerei, schnell bitte, wir haben ein Problem auf Seite eins.
        Halt die Maschinen an! Zeile drei. Da soll stehen: "Der Conducător wurde mit allen STIMMEN wiedergewählt".
        Stimmt doch, oder? Mit allen.
        Du hast "STINKEN" gesetzt.
        Heilige Mutter Gottes. Wie viele sind gedruckt?
        Sag mir, dass du bis null zählen kannst, Vasile.
        Null. Ich verbrenne gerade null Stück davon.
        @n3_marcu
        Doktor Marcu, von zu Hause. Die Entbindungsstation, und bitte schnell.
        Das Mädchen in Bett neun. Sitzt der Milizionär noch an der Tür?
        Er schläft, Frau Doktor.
        Dann schreiben Sie, dass sie die Treppe hinuntergefallen ist. Schreiben Sie es jetzt. Mit Tinte.
        Sie ist neunzehn, Frau Doktor. Sie fragt dauernd, ob sie ins Gefängnis kommt.
        Sie ist die Treppe hinuntergefallen, Schwester. Ich war dabei. Ich unterschreibe, dass ich dabei war.
        @n3_kid
        Hallo? Ist da das Telefon? Ich bin Ionuț, ich bin sechs. Ich will meinen Opa. Der wohnt bei den alten Leuten.
        Opa, hattest du heute Zähne?
        Heute hatte ich sie, ja. Es gab Suppe.
        Mama sagt, du kannst Weihnachten nicht kommen, weil es abgesagt ist.
        Es ist nicht abgesagt, Kleiner. Es heißt nur... anders.
        Wie heißt es denn?
        Dienstag.
        @n3_love
        Radu Stan. Ich bin Ingenieur im Werk. Die Schneiderin bitte, Mihaela Dinu. Es geht um, äh, eine Hose.
        Es geht um die Hose.
        Radu, jeder weiß, dass es nicht um die Hose geht.
        Dann heirate mich, und ich höre auf, welche zu bestellen. Ich habe neun.
        Und wo sollen wir wohnen? Bei deiner Mutter, hinter dem Vorhang?
        Irgendwo mit einem Fluss.
        ...Sag so was nicht. Komm am Sonntag. Bring die Hose mit.
        @n4_perm1
        Die Zeitung, Nachtredaktion. Eine Auslandsleitung, Sofia, die Bruderzeitung. Schein K-219.
        Genosse aus Sofia! Glückwunsch zu eurer Ernte!
        Glückwunsch zu EURER Ernte!
        Wie war eure Ernte?
        Wir hatten gehofft, ihr sagt es uns.
        @n4_perm2
        Radu Stan, vom Werk. Ausland, Wien. Schein... K-291. Man hat mir gesagt, er sei genehmigt.
        Hallo, Wien? Herr Doktor Lang? Es geht um die Stelle, über die wir geschrieben haben...
        Ja, ja, Herr Stan! Wann können Sie kommen?
        Das ist der schwierige Teil.
        @n4_mih
        Mihaela Dinu, aus der Weidenstraße. Ich brauche ein Ferngespräch, bitte. Orșova. Meine Tante.
        Tantchen, steht der Fluss hoch?
        Hoch und schwarz, Mädchen. Warum fragst du? Im Dezember fragen das nur Narren und Enten.
        Es kommen vielleicht zwei Leute, Tantchen. Nach dem Zehnten. Sie schwimmen gut.
        ...Die Streife kommt um zwei vorbei. Dann nichts mehr bis zehn nach drei. Ich sag's nur, weil der Hund bellt.
        Danke, Tantchen. Für den Hund.
        GRENZVERLETZUNG VERHINDERT | Zwei junge Leute aus unserer Stadt, für deren Ausbildung der Staat Jahre aufgewendet hat, wollten es ihm danken, indem sie davonschwimmen. Wachsame Organe empfingen sie auf dem Bahnsteig.
        @n4_cous
        Ausland bitte. Mein Cousin in München. Ein Schein? Natürlich habe ich einen Schein. Es ist K-irgendwas. Er steckt im anderen Mantel.
        Vetter! Hast du das Paket geschickt?
        Im Oktober! Mit Kaffee, Seife, Strümpfen!
        Die Schnur ist angekommen.
        @n4_nelu
        Hier Nelu. Pst. Schau auf die kleinen Zeiger über deinen Schnüren.
        Wenn ein Zeiger zittert, seid ihr zu dritt in der Leitung. Du, die, und einer aus Major Dobres Stockwerk.
        Sagt auf so einer Leitung jemand was Schlimmes, und du schickst keinen Zettel... dann wissen die, dass du es gehört hast.
        Du kannst husten. Die Leute hören einen Husten und wissen wieder, wo sie leben. Aber die hören dich auch husten.
        Das hast du nicht von mir. Ich hab wegen dem Stuhl angerufen.
        @n4_prof
        Harap. Frau Veta Olaru bitte, in der Mühlenstraße.
        Verehrte Frau Olaru, Sie wünschten sich ein Gedicht zum Namenstag.
        Ja, Maestro. Ein kurzes. Meine Augen.
        Es handelt vom Winter. Es sagt, dass der Schnee sehr gehorsam ist, und sehr tief, und dass ihn keiner gefragt hat.
        Wie schön. Geht es um Schnee?
        Ausschließlich um Schnee.
        Dann lerne ich es auswendig. Da ist es sicherer.
        @n5_vac
        Direktor Văcaru. Das Rathaus. Der Bürgermeister wartet.
        Hör zu, für den dänischen Besuch brauche ich vierhundert Meter Grün.
        Grünes was?
        Gras! Farbe, Rasen, ist mir gleich. Und Kühe. Von den gut aussehenden.
        Die Kühe vom letzten Besuch sind noch im Nachbarkreis.
        Dann lass sie nachts herbringen. Das sind Profis.
        @n5_station
        Hallo, Bruder. Ich steh am Bahnhof, an der Zelle. Verbinde mich mit diesem Lehrer, Harap. Ich bin ein Freund.
        Herr Professor! Sie kennen mich nicht. Ich habe gelesen, was Sie schreiben. Wir sind viele.
        Ich schreibe Korrekturen in Schulhefte. Wer spricht da?
        Einer, der den alten Tyrannen genauso hasst wie Sie! Ein Wort von Ihnen, und wir machen Schluss mit ihm!
        Mein Herr, es ist spät, und ich habe keine Ahnung, wovon Sie reden.
        Na los, sagen Sie's! Tod dem Tyrannen! Sagen Sie's mit mir!
        @n5_type
        Guten Abend, hier Harap. Die Reparaturgenossenschaft, bitte.
        Sie reparieren doch auch Schreibmaschinen? Das "e" rutscht mir unter die Zeile.
        Ist die Maschine gemeldet, Herr Professor?
        Es ist... eine Maschine, die nie das Vergnügen hatte, der Miliz vorgestellt zu werden.
        Bringen Sie sie eingepackt wie eine Torte. Mittwoch.
        LEHRER VERSTECKTE NICHT GEMELDETE SCHREIBMASCHINE | Emil H., Lehrer für Literatur, hielt unter seinem Bett ein nicht registriertes Schreibgerät. Seine Schüler bekommen einen anderen Lehrer und eine andere Literatur.
        @n5_steaua
        Feuerwehr! Schnell! Block B2, im Treppenhaus ist Rauch!
        Block B2, dritter Stock! Herr Costea heizt seine Wohnung mit dem Gasofen und einem Ziegelstein!
        Sieht man Flammen?
        Man sieht Herrn Costea, er geht nicht vom Ofen weg! Er sagt, ihm ist zum ersten Mal seit Oktober warm!
        Machen Sie die Fenster auf, alle. Wir kommen. Sagen Sie ihm, den Ziegel darf er mitnehmen.
        @n5_marcu
        Doktor Marcu. Die Nachtapotheke.
        Ich brauche Ampullen. Ergometrin. Sechs.
        Frau Doktor, ich muss zu jeder einen Namen eintragen.
        Tragen Sie meinen ein.
        Sechsmal?
        Ich bin eine kranke Frau.
        ...Ich schreibe, die Schachtel ist beim Transport zerbrochen. Kommen Sie hintenherum.
        @n5_radu
        Radu Stan. Die Schneiderin. Ja, eine Hose. Ja, schon wieder.
        Ich gehe schwimmen, im Hallenbad. Jeden Tag eine Stunde.
        Das Bad ist nicht geheizt.
        Deshalb gehe ich hin.
        Meine Tante sagt, die Enten ziehen fort. Sie sagt, nach dem Zehnten wird es ruhig.
        Dann brauche ich die dicke Hose.
        @n5_veta
        Veta, aus der Mühlenstraße. Der Laden mit den Radios, mein Lieber, wo meine Schwester arbeitet.
        Lenuța, ich koche jetzt ein. Quitten.
        So spät im Jahr?
        Die besten hängen bis zum Frost. Ich hab vier Gläser. Die müssen aufs Land.
        Am Montag fährt der Brotwagen.
        Nicht neben das Brot. Sie schwitzen.
        @n6_quince
        Hier Veta, mein Lieber. Meine Schwester, in der Werkstatt. Ich hab heute keine Zeit, mein Topf steht auf dem Herd.
        Am Montag sind vier Gläser Quittenmarmelade los. Sind sie angekommen?
        Drei kamen heil an. Eins hatte einen Sprung, aber das wird wieder.
        Flickt es gut. Das hat eine Frau in Brăila.
        Die Marmelade, gute Frau?
        Iss was. Du klingst dünn.
        "OMA" LEITETE FLUCHTHELFERRING | Eine Rentnerin von 74 Jahren versteckte in ihrer Speisekammer Deserteure und Feinde der Ordnung, die sie "Gläser" nannte. Nach Komplizen befragt, bot sie unseren Offizieren Suppe an.
        @n6_kent
        Pană. Von zu Hause, ja. Den Milizposten, Sergeant Bâcu. Ein Höflichkeitsanruf.
        Sergeant, vor meinem Laden ist ein Karton vom Lastwagen gefallen.
        Was stand drauf?
        "Kent". Und darunter Ihr Name, mit Bleistift.
        Dann ist es eine Fundsache. Ich nehme sie in Verwahrung.
        VERKAUFSLEITER WOLLTE MILIZ BESTECHEN | Sergeant Bâcu nahm die Zigaretten heldenhaft an, um sie als Beweismittel zu sichern. Das Beweismittel wurde inzwischen geraucht.
        @n6_boiler
        Ștefan Munteanu, das Kesselhaus! Ich brauche Doktor Marcu, zu Hause, schnell!
        Frau Doktor, das Ventil. Es ist weg. Zwei Mann, Dampf, Arme und Gesicht.
        Kaltes Wasser, kein Eis. Saubere Laken. Reißt ihnen nicht die Hemden herunter. Kommt der Krankenwagen?
        Der Direktor sagt, kein Krankenwagen bis Schichtende. Damit es in den Büchern keinen Unfall gibt.
        Dann komme ich mit dem Rad. Haltet sie am Reden.
        PLANÜBERERFÜLLUNG IM CHEMIEWERK | Zwei Arbeiter wurden postum befördert.
        @n6_vac
        Direktor Văcaru. Das Kreiskomitee, Büro des Ersten Sekretärs. Und raus aus der Leitung, kleiner Vermittler.
        Genosse Erster Sekretär! Eine ausgezeichnete Woche. Hundertvierzehn Prozent.
        Ich habe etwas von Dampf gehört.
        Begeisterung, Genosse. Die Männer dampfen vor Begeisterung.
        Und die Ammoniakproduktion?
        Auf dem Papier ist sie prächtig.
        Gut. Schicken Sie das Papier.
        @n6_lidia
        Lidia, von der Zeitung. Das Kino bitte. Den Vorführer, falls er wach ist.
        Tudor, jemand hat uns ein Flugblatt unter der Tür durchgeschoben. Unterschrieben mit einer Zeichnung. Einem Hahn.
        Gut gezeichnet?
        Sehr... aufrecht. Da steht: "Wer jetzt schläft, wacht später auf."
        Das ist nicht mal feindlich. Das ist Reklame für Matratzen.
        Ich müsste es abgeben. Ich schaue gerade meinen Ofen an, Tudor.
        Es ist eine kalte Nacht.
        @n6_ana
        Hier Ana. Nur kurz, Frau Popa hält die Tür auf.
        Ich hab mich um vier angestellt. Eier, hieß es. Um neun hieß es: "Welche Eier?"
        Ich stand hinter einer Frau mit einem Baby. Sie hat es mir gegeben, damit ich nach vorn darf. Es war ihre Idee. Eier hab ich keine bekommen, aber ich hab es gehalten.
        Es wiegt so viel wie unsere Brotration. Ich hab's ausgerechnet.
        Mir geht's gut. Mir ist ein bisschen schwindlig, aber es geht mir gut.
        @n7_moș
        Hier ist Ionuț! Ich war brav und brauche Väterchen Frost. Er ist ganz alt, er hat einen Bart, und er schläft nachts nicht.
        Bist du Väterchen Frost?
        Wer ist... ah. Ho! Ho, ho. Wer hat dir denn meine Nummer gegeben?
        Der Mann vom Telefon. Mama sagt, du kannst nur bringen, was es in den Läden gibt.
        Und was gibt es in den Läden?
        Senf.
        Dann schau ich im anderen Sack nach, in dem von früher. Möchtest du eine Orange?
        Was ist eine Orange?
        @n7_hos
        Die Poliklinik. Die Entbindungsstation bitte.
        Habt ihr oben Heizung?
        Im Raum mit den Brutkästen, wenn Strom da ist. Die Kleinen legen wir zu zweit in ein Bettchen.
        Zu zweit in ein Bettchen, und gestern beim Kongress haben sie einen Palast aus Zucker gebaut. Aus ZUCKER, Maria. Ersticken sollen sie dran.
        Schwester Ilinca, nicht weinen. Bring die Wärmflaschen hoch.
        SCHWESTER VERWECHSELT ZUCKER MIT POLITIK | Die Poliklinik dankt der Genossin Krankenschwester für ihre Dienstjahre und wünscht ihr viel Erfolg in der Geflügelwirtschaft.
        @n7_soldier
        Die Garnison. Soldat Dumitru... ich darf einmal telefonieren. Meine Mutter, in Cluj. Ein Ferngespräch bitte.
        Mama, die Socken sind da.
        Geben sie dir zu essen?
        Sie geben uns scharfe Munition. Für Übungen. Scharfe hatten wir noch nie.
        Iss, Dumitru. Was sie dir sonst auch geben, iss.
        @n7_waiter
        Das Restaurant Carpați. Die Alimentara, Pană. Es geht um einen Geburtstag.
        Das Kreiskomitee hat Geburtstag. Sie wollen Kalb.
        Im ganzen Kreis gibt's kein Kalb. Das letzte bekam ein Staatsbegräbnis.
        Sie zahlen in Benzinmarken. Vierzig Liter.
        Für vierzig Liter finde ich ein Kalb mit ärztlichem Attest.
        KALB WAR "FÜR DEN EIGENBEDARF" | Unsere Zeitung kann nicht sagen, wessen Geburtstag es war. Unsere Zeitung entschuldigt sich dafür, gefragt zu haben.
        @n7_tudor
        Das Kino Patria. Harap bitte. Den Professor.
        Emil, ich stecke bis zu den Ellbogen in Tinte. Der Projektor, du weißt schon. Er läuft aus.
        Seit wann läuft aus Projektoren Tinte?
        Aus dem schon. Nach Mitternacht, wenn die Hühner schlafen.
        Du solltest auch schlafen.
        Wer jetzt schläft...
        Ja. Danke. Gute NACHT, Tudor.
        @n7_wrongman
        Hallo, Block A4. Ich möchte etwas melden. Ja. Über meinen Nachbarn. Geben Sie mir das Rathaus.
        Ich möchte meinen Nachbarn melden. Er hat Bananen.
        Woher wissen Sie, dass er Bananen hat?
        Er hat eine Schale in MEINEN Eimer geworfen. Absichtlich. Damit ich sie sehe.
        War sie frisch?
        Woher soll ich das wissen? Ich bin vierundvierzig. Ich hab noch nie eine gesehen.
        @n8_marcu
        Doktor Marcu. Die Entbindungsstation. Nicht dienstlich. Doch, dienstlich. Es ist immer dienstlich.
        Wie viele heute Nacht?
        Vier, Frau Doktor. Eine Steißlage.
        Alles zweimal auskochen. Ich komme mit der letzten Straßenbahn.
        Die letzte Straßenbahn fuhr 1987, Frau Doktor.
        Dann komme ich mit der ersten.
        @n8_station
        Freund! Ich bin am Bahnhof, an der Zelle. Block A4 bitte. Ich hab ein Paket für die Genossen dort.
        Hallo! Wer ist da? Egal. Ich habe Flugblätter. Wer will Flugblätter?
        Welche Flugblätter? Wir sind im Schlafanzug.
        Gegen das Regime! Ich lege sie ins Treppenhaus! Sagt mir eure Namen, damit ich weiß, wem ich danken soll!
        Wir haben keine Namen.
        @n8_priest
        Pater Iustin, von der Holzkirche. Das Rathaus bitte. Falls noch jemand wach ist.
        Sie haben mir geschrieben, meine Kirche stehe einem Boulevard im Weg.
        Der Boulevard steht im Plan, Pater.
        Die Kirche steht seit zweihundertelf Jahren. Wohin führt der Boulevard?
        Bis an sein Ende.
        Und was ist dort?
        Nichts. Deshalb brauchen wir ja einen Boulevard.
        @n8_lov
        Mihaela Dinu. Radu Stan bitte. Ich weiß, wie spät es ist, aber ich brauche ihn heute Nacht.
        Radu, ich hab die Taschen zugenäht, damit sie nicht volllaufen.
        Und die Papiere?
        Im Wachstuch. Radu, ich höre nicht auf zu zittern.
        Das ist die Kälte.
        Hier ist es nicht kalt.
        @n8_fire
        Block B2! Bitte, hier ist Frau Popa, die Nachbarin. Die Nachtapotheke, für Ana. IHRE Ana. Sie hat Fieber.
        Sie glüht. Was gibt man einer Schwangeren?
        Kalte Umschläge und Paracetamol. Kein Aspirin. Haben Sie Paracetamol?
        Wir haben Essig und Frau Popa.
        Schicken Sie jemanden. Ich lege eine Schachtel unter den Ladentisch.
        @n8_vac
        Bei Văcaru. Hier spricht Frau Văcaru. Das Carpați, und komm mir nicht mit Vorschriften, Junge. Die Vorschriften essen an meinem Tisch.
        Schicken Sie herauf, was vom Protokollessen übrig ist. Für den Hund.
        Was mag der Hund denn, gnädige Frau?
        Kaviar lässt ihn kalt. Ente vergöttert er.
        @n8_hostel
        Das Studentenheim. Professor Harap bitte. Ich weiß, es ist nach Mitternacht. Es geht um eine Prüfung.
        Herr Professor, die waren in unseren Zimmern. Sie haben Vlads Heft mitgenommen.
        Was stand darin?
        Ihr Gedicht. Über den Schnee.
        Dann müssen sie das Wetter verhaften. Geh schlafen, Kind. Und von mir hast du es nicht.
        @n9_lidia
        Die Zeitung, Lidia Rusu. Die Druckerei bitte.
        Vasile, der Hahn war wieder unter unserer Tür. Dasselbe Papier, dieselbe lila Tinte.
        Lila? Nicht unsere. Wir haben nur Schwarz und weniger Schwarz.
        Wer hat denn lila Tinte?
        Einer, der Karten stempelt.
        @n9_tudor
        Das Kino Patria. Die Apotheke bitte. Wieder meine Hände.
        Haben Sie etwas gegen Flecken? Lila.
        Drucken Sie die Karten immer noch von Hand, Herr Tudor?
        Jede einzelne. "Reihe vier, Platz neun." Elf Jahre Literatur.
        Versuchen Sie's mit Zitrone.
        Und Ihr zweiter Vorschlag?
        @n9_priest
        Pater Iustin. Frau Olaru bitte, in der Mühlenstraße.
        Die Maschine für die Kirche kommt am Donnerstag.
        Dann sind wir am Donnerstag in der Kirche.
        Sagen Sie's den Frauen. Kerzen, dicke Mäntel, und keiner geht heim, wenn sie es uns sagen.
        Ich bringe auch die mit, die nicht laufen können. Leute, die nicht laufen können, bewegt man schwer.
        HOLZKIRCHE: EIN HINDERNIS BESEITIGT | Der Gemeindepfarrer ruht sich aus, an einer den Behörden bekannten Adresse. Der Boulevard rückt um elf Meter vor.
        @n9_strike
        Kesselhaus, Munteanu. Block A4, das Flurtelefon. Ich suche meinen Schwager.
        Nach der Sache mit dem Ventil heizen die Jungs Kessel zwei nicht mehr an.
        Wollen sie nicht oder können sie nicht?
        Wollen nicht. Die ganze Nachtschicht. Freitag um sechs setzen wir uns auf den Boden und bleiben sitzen. Sag's den Fahrern.
        Die kommen mit Hunden, Ștefan.
        Die Hunde haben auch Hunger.
        RUHE IM WERK | Gerüchte über eine Arbeitsniederlegung sind falsch. Der Aufwiegler wurde in ein anderes Klima versetzt. Die Produktion steht bei hundertsechzehn Prozent.
        @n9_rooster
        Harap. Ich hätte gern die Zeitung, die Nachtredaktion.
        Fräulein Rusu, eine Sprachfrage. "Der Hahn", schreibt man den mit einem "h" am Anfang oder mit zweien?
        Herr Professor, das ist diese Woche ein sehr unglückliches Wort.
        Ein früherer Schüler von mir. Konnte noch nie schreiben. Der hätte zwei "h" hingesetzt, wenn man ihn gelassen hätte.
        Und was macht er heute, Ihr schlechter Schreiber?
        Er sitzt im Dunkeln und zeigt anderen Leuten das Licht. Gute Nacht, Fräulein.
        @n9_major
        Inspektorat, Major Dobre. Die Garnison. Und du, Kollege, machst jetzt eine kleine Pause vom Hören.
        Herr Oberst, wie viele Männer haben Sie, die nicht von hier sind?
        Etwa zweihundert. Warum?
        Männer schießen besser auf Leute, mit denen sie keine Suppe gegessen haben.
        Auf welche Leute, Major?
        Es ist eine theoretische Suppe.
        @n9_nurse
        Die Entbindungsstation. Wir brauchen Doktor Marcu, zu Hause, sofort.
        Frau Doktor, Bett zwei ist ganz gelb, und wir haben keine Glukose.
        In der Poliklinik der Partei gibt es Glukose.
        Die geben sie uns nie.
        Doch, wenn ich sage, sie ist für die Nichte des Ersten Sekretärs. In welchem Bett liegt die Nichte?
        ...In Bett zwei, Frau Doktor.
        @n10_storm
        Bahnhof! Das Rathaus! Ist da jemand? Hören Sie mich? Hier ist alles nur Schnee!
        Der 11:40 steckt hinter der Brücke im Einschnitt fest! Sechzig Leute!
        Gibt es Heizung in den Waggons?
        Da sind sechzig Leute, das ist die Heizung!
        Ich wecke den Schneepflug. Ist Benzin im Schneepflug?
        Das fragen Sie MICH?
        @n10_couple
        Ferngespräch aus Orșova. Eine alte Frau. Für die 41, die Schneiderin. Schnell, Vermittlung. Der Wind frisst den Draht.
        Ist da die Mutter von dem Mädchen? Sie sind die Nachbarin? Dann hören Sie zu.
        Ich gieße die Blumen. Wer sind Sie?
        Sagen Sie der Mutter, die Enten sind beide drüben. Ich hab vom anderen Ufer eine Lampe gesehen. Zweimal kurz, einmal lang.
        ...Ich gieße die Blumen. Ach, Herrgott. Ich gieße sie alle.
        HELFER DER FLÜCHTLINGE ERMITTELT | Eine Tante, eine Mutter und eine Nachbarin, die Blumen gießt, unterstützen die Ermittlungen. Die Blumen wurden versiegelt.
        @n10_couple2
        Ferngespräch aus Orșova. Eine Frau. Die 41 bitte. Es geht um das Mädchen. Ihr Radu kam nicht zum Zug.
        Sie hat auf dem Bahnsteig gewartet, bis zum letzten. Dann ist sie allein gegangen.
        Allein? In das Wasser?
        Ich hab vom anderen Ufer eine Lampe gesehen. Zweimal kurz, einmal lang. Es war ein einziger Mensch.
        Und der Junge?
        Sagen Sie ihm, sie hat seine Hose anbehalten. Wegen der Wärme.
        @n10_marcu
        Doktor Marcu, von zu Hause. Ich brauche die Miliz. Nein, es ist nichts passiert. Das ist es ja.
        Sergeant, seit zwei Tagen steht ein Mann von Ihnen unter meinem Fenster. Er wird erfrieren.
        Was für ein Mann, Frau Doktor?
        Der, der die Eiszapfen vom Nachbarn isst. Sagen Sie ihm, er soll auf einen Tee heraufkommen.
        Das kann ich ihm nicht sagen, Frau Doktor. Er ist nicht da.
        Dann ist der Tee auch nicht da. Zweiter Stock. Die Tür ist offen.
        @n10_vac
        Văcaru, vom Werk. Bukarest, das Ministerium. Schnell, bevor die Drähte reißen.
        Genosse Minister, wir melden hundertzwanzig Prozent fürs Jahr.
        Văcaru, ich habe hier ein Foto von deinem Kessel Nummer zwei. Er steht auf dem Parkplatz.
        Er wird gelüftet, Genosse Minister.
        Hör zu, Costică. Unter uns, da oben kann keiner mehr rechnen. Der Alte unterschreibt alles, wo sein Bild drauf ist.
        Das habe ich nicht gehört. Der Sturm.
        WETTERBERICHT | In der Sturmnacht fand zwischen unserer Stadt und irgendeinem Ministerium kein Telefongespräch statt. Wer es aufgeschrieben hat, wird gebeten, es zu entschreiben.
        @n10_kid
        Hier ist Ionuț. Die Lampe ist aus, und Mama ist noch nicht aus der Schlange zurück. Kann ich die Feuerwehr haben? Ich will einen, der reden kann.
        Bist du Feuerwehrmann?
        Bin ich. Brennt etwas?
        Nein. Es ist dunkel.
        Ah. Das ist das andere, was wir machen. Was siehst du aus dem Fenster?
        Schnee.
        Dann zähl ihn mal für mich. Ich warte hier.
        @n10_ana
        Hier Ana. Im Flur ist es dunkel, ich halte mich an der Wand fest. Ich hatte Schmerzen. Dann waren sie weg.
        Die Ärztin sagt, das sind Übungswehen. Sie sagt, der Körper probt.
        Ich hab die Hand ans Rohr gelegt, und es war warm. Darum rufe ich an, um dir das zu sagen. Ungefähr eine Minute war es warm.
        Ich hab ihm vorgesungen. Ich dachte, vielleicht bleibt es.
        @n11_tim1
        Hier ist Timișoara! Vermittlung, bitte, Block A4 in Valea Rece! Meine Schwester ist dort! Bitte, vielleicht krieg ich keine Leitung mehr!
        Florica! Sie schießen! Vor der Kathedrale, auf Leute mit Kerzen!
        Wer schießt?
        Unsere! Es sind unsere! Sag es allen! Sag es irgendwem!
        @n11_mil
        Miliz, Bâcu. Major Dobre, im Inspektorat bitte.
        Genosse Major, die Leute fragen mich nach, na ja. Nach da drüben.
        Wo drüben, Sergeant?
        Im Westen. Sie wissen schon. Der Ort mit den Straßenbahnen.
        Mir ist kein Westen bekannt, Sergeant.
        Verstanden. Ich sage ihnen, es gibt keinen.
        @n11_prof
        Harap. Das Patria bitte. Den Vorführraum.
        Tudor, mach das Radio in der Küche an. Den Münchner Sender.
        Läuft seit vier.
        Sie haben den Namen der Stadt laut gesagt, Tudor. Im Radio. Timișoara. Die Leute sind auf der Straße und gehen nicht heim.
        Dann hab ich heute Nacht viele Karten zu drucken.
        ZWEI GERÜCHTEMACHER VERSTUMMT | Das Kino Patria ist aus technischen Gründen geschlossen. Der technische Grund wird verhört.
        @n11_soldier
        Die Garnison, hier Soldat Dumitru. Cluj bitte, meine Mutter. Der Offizier glaubt, ich bin auf der Latrine.
        Mama, sie haben uns auf die Lastwagen geladen, dann wieder runter, dann wieder rauf.
        Wohin schicken sie euch?
        Keiner sagt was. Der Fahrer sagt, Timișoara. Er soll einen Schlauch mitnehmen, für die Ladeflächen. Mama, wozu brauchen wir einen Schlauch?
        Hör mir zu. Ziel in den Himmel, Dumitru. Den Himmel hat noch nie einer gezählt.
        SOLDAT GEEHRT | Soldat D. wurde aus der Garnison versetzt. Seine Mutter in Cluj braucht nicht zu schreiben.
        @n11_vac
        Frau Văcaru. Der Bahnhof. Ich hab es eilig, und ich sitze im Pelzmantel, also stell dir das vor.
        Zwei Schlafwagenplätze, erste Klasse. Nach Westen.
        Heute fahren keine Züge nach Westen, gnädige Frau. Auf Befehl.
        Dann nach Osten.
        Gnädige Frau, Sie SIND der Osten.
        @n11_pharm
        Die Nachtapotheke. Die Poliklinik bitte.
        Wir haben einen Befehl aus Bukarest. Das gesamte Blutplasma muss zum Bahnhof.
        Das gesamte? Für wen?
        Da steht nicht, für wen. Da steht: für "Sportler".
        Wie viele Sportler?
        Das gesamte, steht da.
        @n11_ana
        Hier Ana. Ich flüstere. Herr Costea hat das Ohr an der Wand, und Frau Popa hat ihres an Herrn Costea.
        Da ist etwas los, oder? Der ganze Block ist still. So still, wie wenn die Leute nicht mal mehr so tun, als ob sie schlafen.
        Du musst nichts sagen. Atme einfach. Ich hör es am Atmen.
        ...Gut. Ich packe heute Nacht die kleine Tasche.
        @n12_tim
        Vermittlung Bukarest. Kollege, gib mir Timișoara. Mein Bruder fährt dort Straßenbahn. Ich frage nicht als Vermittler.
        Klingelt es?
        ...
        Es klingelt. Gott sei Dank, es klingelt. Keiner geht ran, aber es klingelt.
        @n12_marcu
        Doktor Marcu. Die Apotheke bitte.
        Ich soll elf Totenscheine unterschreiben. Alle "Lungenentzündung".
        Das geht gerade um.
        Die Scheine kommen aus Timișoara, und eine Lungenentzündung macht keine Löcher. Ich unterschreibe nicht.
        Frau Doktor, bitte. Sie machen sonst einen zwölften.
        ÄRZTIN "UNPÄSSLICH" | Dr. S. Marcu empfängt keine Patienten mehr. Werdenden Müttern wird geraten, vorsichtiger guter Hoffnung zu sein.
        @n12_veta
        Hier Veta. Meine Schwester, mein Lieber, die Tiefe.
        Lenuța, am Donnerstag macht die Bäckerei zu. Sag der ganzen Familie, sie soll Brot holen kommen.
        Allen?
        Allen. Auf den Platz, wenn es hell wird. Und sag den Jungs vom Bäcker, sie sollen die Glocke läuten, falls der Pater noch ein Seil hat.
        Was sollen sie mitbringen, gute Frau?
        Nichts. Sie sollen mit leeren Händen kommen. Ich will, dass alle sehen, dass sie leer sind.
        RENTNERIN PLANTE UNRUHEN | Sie ist vierundsiebzig. Unsere Offiziere raten der Bevölkerung, sich von den Pantoffeln nicht täuschen zu lassen.
        @n12_wife
        Sergeant Bâcu. Bei Văcaru. Es ist privat. Öffentlich privat.
        Gnädige Frau, vor Ihrer Villa steht ein Lastwagen mit einem Klavier drauf.
        Wir lassen es stimmen.
        Um vier Uhr morgens, gnädige Frau? Richtung Jugoslawien?
        Es ist ein sehr spezialisierter Stimmer.
        @n12_colonel
        Die Garnison. Oberst Neagu. Das Büro des Ersten Sekretärs.
        Ich bitte um den Befehl in schriftlicher Form.
        Welchen Befehl, Herr Oberst?
        Den, den Sie mir eben am Telefon gegeben haben.
        Das Telefon genügt.
        Dann entschuldigen Sie mich. Die Leitung ist sehr schlecht.
        @n12_major
        Dobre. Nicht verbinden. Ich rufe DICH an, Kollege. Sitzt mein Mann noch auf dem Stuhl neben dir?
        Gut. Er mag keine Musik, und er mag kein Husten.
        Elf Jahre höre ich dieser Stadt zu. Weißt du, was ich gelernt habe? Sie glauben alle, sie flüstern.
        Deine Frau hat gestern Abend eine Tasche gepackt. Eine kleine. Eine vernünftige Frau. Der Dezember ist so unberechenbar.
        Mach deine Schicht zu Ende.
        @n12_strike
        Das Kesselhaus. Das Büro des Direktors bitte. Nein, ich warte. Wir haben jetzt alle Zeit.
        Genosse Direktor, hier die Nachtschicht. Wir sitzen auf dem Boden.
        Wer spricht da?
        Alle. Wir reichen den Hörer herum.
        Bis morgen früh habe ich euch alle ersetzt!
        Durch wen, Genosse Direktor? Sie haben sie an den Kanal verkauft.
        @n13_a
        Kreiskomitee. Die Garnison. Das Wort ist GRANIT.
        Herr Oberst, morgen früh hat der Platz leer zu sein.
        Er ist jetzt schon leer.
        Er muss leer gehalten werden.
        Womit?
        Sie haben zweihundert Mann. Benutzen Sie Ihre Fantasie.
        Meine Fantasie ist es ja, die mir Sorgen macht, Genosse.
        @n13_doc
        Hier ist Frau Popa! Block B2! Es ist Ana, sie hat Wehen! Die Entbindungsstation! Welches Kennwort? Ich hab kein Kennwort, ich hab eine schwangere Frau!
        Sie hat alle zwanzig Minuten Wehen, ist das bald?
        Kann heute Nacht sein, kann Freitag sein. Sie soll liegen, auf der linken Seite. Halten Sie sie warm.
        Womit?
        Mit euch. Mit allen. Legt euch zu ihr ins Bett.
        @n13_station
        Freund! Ich bin's, vom Bahnhof! Professor Harap! Das Wort? Das ist, äh... MARMOR. Irgendwas Hartes.
        Herr Professor! Morgen brauchen wir Sie in der ersten Reihe! Bringen Sie Ihre Namensliste mit!
        Sie sind der Mann vom kaputten Telefon.
        ...Von welchem kaputten Telefon?
        @n13_tudor
        Das Patria. Die Zeitung bitte, Fräulein Rusu. Das Wort ist GRANIT. Frag nicht, woher ich es habe. Reihe vier, Platz neun.
        Lidia, kannst du die Titelseite zurückhalten?
        Wieso? Da steht "Werktätige begrüßen den Ausnahmezustand".
        Lass sie leer. Sonst nichts. Nur das Datum und Weiß. Viertausend Stück Weiß.
        Die erschießen mich wegen einer leeren Seite?
        Dann müssen sie erklären, was darauf steht.
        AUSGABE NR. 14 211 | Diese Zeitung erscheint heute mit allen ihren Wörtern.
        @n13_bacu
        Miliz. Bâcu. Block B2, das Flurtelefon. Das Wort, das Wort... GRANIT. Privat, klar? Meine Mutter wohnt da.
        Mama, geh morgen nicht raus.
        Morgen gehen alle raus. Wir gehen Brot holen.
        Es gibt kein Brot, Mama. Es geht nicht um Brot.
        Mihăiță, ich gehe seit zehn Jahren Brot holen. Ich weiß, wann es keins gibt.
        Ich werde dort in Uniform stehen, Mama.
        Dann bringe ich dir deinen Schal.
        @n13_wait
        Der Marktplatz, die Zelle. Ich brauche die Poliklinik, jemand ist auf dem Eis gestürzt. Das Wort ist, äh, es schneit? Bitte?
        Da liegt er. Ein alter Mann. Er ist ausgerutscht.
        Atmet er?
        Er flucht.
        Dann atmet er. Legen Sie einen Mantel über ihn.
        @n13_major
        Inspektorat, Dobre. Bukarest, meine Direktion. Das Wort ist GRANIT, wie du sehr gut weißt, ich hab es dir ja gegeben.
        Ich brauche Anweisungen für morgen. Schriftlich.
        Das Telex geht nicht, Major.
        Dann sagen Sie mir, mit wem ich spreche.
        ...
        Hallo? Wer gibt bei Ihnen heute Nacht die Befehle?
        Hier ist die Putzfrau, mein Lieber. Die sind alle nach Hause gegangen.
        @n13_nelu
        Nelu. Ich weiß, ich weiß. Das Wort ist GRANIT, von wegen. Hör zu.
        Sie wollten, dass ich morgen deine Schicht nehme. Einen "Gesetzteren", haben sie gesagt.
        Ich hab gesagt, ich hab Grippe. Das erste Mal in elf Jahren, dass ich zu irgendwas Nein sage. Mir ist schlecht davon, also war es nicht mal gelogen.
        Morgen bist also du dran. Was immer über den Schrank kommt. Ich würde einen warmen Mantel anziehen.
        @f_ana
        Ich bin's. Es ist so weit. Keine Übung. Gib mir die Entbindungsstation, mein Schatz. Und wehe, du stehst von dem Stuhl auf, bevor jemand kommt, der es für dich macht.
        Die Wehen kommen alle fünf Minuten. Ich bin in Block B2, zweiter Stock.
        Wir haben keinen Krankenwagen. Den haben sie geholt. Können Sie laufen?
        Ich kann schreien.
        Dann schreien Sie, und wir besorgen Ihnen einen Schlitten.
        @f_order
        Dobre. Die Garnison. Sofort. Es ist ein Befehl für den Oberst, du stellst ihn durch, und in der Akte wird stehen, dass du es warst.
        Herr Oberst, dreihundert Leute kommen die Mühlenstraße herunter. Bei Tagesanbruch will ich sie weg haben.
        Weg, nach Hause?
        Weg.
        Dann sagen Sie es lieber langsam, Major. In dieser Leitung sitzt ein Vermittler.
        ...Feuer. Ich hab es gesagt. Räumen Sie den Platz, und feuern Sie.
        @f_stefan
        Munteanus Haufen, vom Kesselhaus. Vierzig Mann. Gib uns das Telefon am Marktplatz. Wir wollen wissen, ob wir die einzigen Idioten sind.
        Hallo? Wer ist da?
        Alle sind da! Da ist eine alte Frau mit einem Topf Suppe, und da ist ein Priester!
        Schießen sie?
        Noch nicht. Es ist ganz komisch. Sie stehen da, und sie sehen aus, als ob sie frieren.
        Dann kommen wir. Sag's der Suppe.
        @f_vac
        Văcaru. Der Direktor. Der ehemalige. Den Bahnhof bitte. Ich geb dir meine Uhr. Die ist echt.
        Fährt irgendein Zug? Ich nehme auch den Postwagen.
        Genosse Direktor, die Lokführer fragen schon wieder, wer Sie waren.
        Ich bin niemand! Sagen Sie ihnen, ich bin niemand!
        Dann schreiben wir das auf die Fahrkarte.
        @f_dumitru
        Hier ist Dumitru. Soldat Dumitru. Bitte. Cluj. Ich glaube, es ist jetzt.
        Mama, wir sind auf dem Platz. Ich rufe aus der Zelle an. Eine Frau gibt uns Suppe.
        Zielt sie mit irgendwas auf dich?
        Mit einer Kelle.
        Dann weißt du, was du zu tun hast, Dumitru.
        Ich hab ihr meinen Helm gegeben. Sie hat Suppe reingetan.
        @f_tim
        Hier Timișoara! Die Stadt ist frei, hörst du? FREI! Wen hast du, der laut ist? Hast du irgendwen, der laut ist?
        Valea Rece? Mit wem spreche ich?
        Mit dem Kino. Ich habe zwei Lautsprecher und vierhundert Plätze.
        Dann stell sie ans Fenster und halt den Hörer hoch. Hier. Hör hin. Das ist der Opernplatz.
        ...Das sind Menschen.
        Das sind hunderttausend Menschen. Mach lauter.
        @f_tim2
        Hier Timișoara! Die Stadt ist frei, hörst du? FREI! Habt ihr eine Zeitung, Kollege? Weck sie auf!
        Ist da die Zeitung? Schreiben Sie mit! Timișoara ist frei!
        Ich habe seit 1974 nichts Wahres mehr aufgeschrieben. Bitte langsam.
        @f_major
        Vermittler. Hier ist... egal wer. Privat. Die mit dem Klavier. Văcaru.
        Ist im Lastwagen noch Platz?
        Wer fragt?
        Ich habe die Akten. Alle. Die ganze Stadt, elf Jahre. Das wird ja wohl einen Platz wert sein.
        Der Lastwagen ist weg, Major. Das Klavier war schwerer als Sie.
        @f_veta
        Hier Veta, mein Lieber. Nein, nicht meine Schwester. Es gab nie eine Schwester. Dich will ich.
        Seit vier Wochen rufe ich an, und nie hast du gefragt, was eine Genossenschaft, die Radios repariert, mit Rezepten will.
        Neunzehn Gläser, mein Junge. Alle ausgeliefert. Ein paar hast du gehört. Du hast eine sehr gute Art von Taubheit.
        Deine Frau sitzt auf meinem Schlitten. Wir sind unten am Hügel. Sie flucht ganz wunderbar.
        Na los, weiter. Ein Anruf kommt noch, und nur du kannst ihn annehmen.
        @f_doc
        Die Entbindungsstation. Spreche ich mit dem Ehemann?
        Sie ist da. Sie hat es geschafft. Es geht, wie es eben geht. Wir haben Kerzen und eine Lampe, und draußen wird gesungen, ich weiß nicht, von wem.
        Ich soll Ihnen von ihr sagen, dass Sie ein warmes Büro haben.
        Sie sagt, Sie sollen sitzen bleiben, bis es vorbei ist.
        @a_bread
        Die Bäckerei. Die Alimentara bitte.
        Wie viele Brote willst du für morgen?
        Wie viele gibt es?
        Sechzig.
        Und die Schlange?
        Vierhundert.
        Dann sechzig.
        @a_chess
        Die Reparaturgenossenschaft. Die Feuerwehr, falls es bei denen nicht brennt.
        Springer auf f3.
        Du ziehst immer Springer auf f3.
        Und du hast immer bis Donnerstag verloren.
        Moment. Es brennt irgendwo. Fass das Brett nicht an.
        @a_tele
        Block A4. Die Werkstatt, die mit den Fernsehern.
        Mein Fernseher zeigt nur einen einzigen Mann.
        Der ist nicht kaputt, gute Frau. Das ist das Programm.
        Auf beiden Kanälen?
        Es gibt nur einen Kanal, gute Frau. Sie haben ein sehr ehrliches Gerät gekauft.
        @a_goose
        Pană, von zu Hause. Das Altersheim. Meine Mutter.
        Mama, ist die Gans angekommen?
        Welche Gans?
        Gut. Kein Wort über die Gans.
        Ich sag ja nichts. Sie ist köstlich.
        @a_hostel
        Das Studentenheim. Das Restaurant Carpați. Wir sind eine Delegation.
        Guten Abend, haben Sie einen Tisch für neun, eine Portion Pommes?
        Womit?
        Mit neun Gabeln.
        @a_lost
        Der Bahnhof. Die Miliz bitte.
        Auf Gleis zwei hat jemand einen Koffer stehen lassen.
        Was ist drin?
        Noch ein Koffer.
        Und in dem?
        Für den dritten Koffer werde ich nicht gut genug bezahlt.
        @a_wed
        Die Schneiderin. Das Rathaus, das Standesamt.
        Die Braut für Samstag hat zugenommen. Um die Mitte.
        Glückwunsch an den Bevölkerungsplan.
        Könnte der Fotograf sich links hinstellen?
        Links wovon?
        Von der Zukunft.
        @a_cinema
        Lyzeum Nummer zwei. Das Kino.
        Wir kommen mit der Siebten in den Film. Ist er lehrreich?
        Es kommt ein Traktor vor.
        Ist jemand nackt?
        Der Traktor hat die Haube offen.
        @a_train
        Telefonzelle. Den Bahnhof bitte. Wegen dem Zug um 6:15.
        Kommt der 6:15 um 6:15?
        Er kommt, gute Frau.
        Um wie viel Uhr?
        Jetzt sind Sie bei der Philosophie.
        @a_cheese
        Alimentara Nummer fünf. Das Rathaus, Wirtschaftsabteilung.
        Wir haben neunhundert Dosen Bohnen bekommen und einen Käse.
        Eine Sorte?
        Einen Käse.
        Stellt ihn ins Schaufenster. Am Freitag ist Kontrolle.
        @a_snore
        Bei Ionescu. Block B2 bitte. Frau Popa. Sie weiß schon, warum.
        Ihr Mann schnarcht. Man hört ihn bis in die Weidenstraße.
        Das ist nicht mein Mann, das ist die Wasserleitung.
        Und mit wem ist die verheiratet?
        In manchen Nächten mit mir.
        @a_ice
        Das Altersheim. Die Poliklinik.
        Herrn Aurels Thermometer ist eingefroren.
        Was zeigt es an?
        Es zeigt nichts an. Es ist eingefroren.
        Dann hat er kein Fieber. Der Nächste.
        @a_boast
        Die Druckerei. Block A4 bitte. Meine Frau.
        Ich drucke seine gesammelten Werke, Band einunddreißig. Mir fällt der Arm ab.
        Gibt es eine Handlung?
        Es gibt Applaus. In Klammern. Alle vier Zeilen.
        Bring ein Exemplar mit. Der Ofen hat Hunger, und Band dreißig hat herrlich gebrannt.
        @a_curse
        Telefonzelle, der Markt. Die Schneiderin bitte.
        Fräulein, meine Hose geht nicht mehr zu.
        Haben Sie zugenommen?
        Von WAS denn?
        Von Reden, Onkel. Das ist das Einzige, was man ohne Karte kriegt.
        @a_name
        Das Heim. Das Lyzeum, den Hausmeister.
        Herr Ilie, wie heißt Ihr Papagei jetzt?
        Wie immer. "Genosse".
        Spricht er?
        Den ganzen Tag. Er sagt nichts, er wiederholt es, und er will Applaus. Darum heißt er Genosse.
        @a_tax
        Die Genossenschaft. Die Bäckerei bitte.
        Dein Radio ist fertig. Es empfängt nur Bukarest.
        Früher hat es alles empfangen.
        Ich hab es repariert.
        Danke. Könntest du es vielleicht... entreparieren?
        Komm nach Ladenschluss. Bring Mehl mit. Nein, bring nichts mit. Komm.
        @a_photo
        Die Zeitung. Das Rathaus, das Protokoll.
        Auf dem Foto hat der Conducător nur ein Ohr.
        Er ist im Profil.
        In der Anweisung steht: zwei Ohren.
        Dann geben Sie ihm das Ohr vom Bild vom 1. Mai.
        Das ist größer.
        Geben Sie es ihm. Er hört auf das Volk.
        @a_for1
        Das Lyzeum. Eine Auslandsleitung, Leipzig, unsere Partnerschule. Schein K-377.
        Liebe Freunde, was macht der Chor?
        Der Chor ist auf der Straße, liebe Freunde! Der ganze! Mit Kerzen!
        Ah... Und wie sind die Sopranstimmen?
        Laut!
        @a_for2
        Das Studentenheim. Ausland, Paris. Schein K-337. Der steht ganz sicher auf Ihrer Liste.
        Allo? Ist da die Sorbonne?
        Oui?
        Nehmen Sie Leute auf?
        @a_for3
        Das Werk, Büro des Direktors. Ausland. Hamburg, Ersatzteile. Schein L-118.
        Wir brauchen eine Dichtung für einen Kessel von 1961.
        Mein Herr, dieser Kessel steht bei uns im Museum.
        Könnten Sie sie dann vielleicht abschrauben?
        @a_for4
        Das Carpați. Ausland bitte. Schein Nummer, hm, K-291? Ein Gast hat ihn auf einer Serviette liegen lassen.
        Hallo? Ist da die freie Welt?
        Hier ist eine Wäscherei in Triest.
        Das reicht.
        @a_wake
        Das Altersheim. Professor Harap bitte. Herr Aurel kann nicht schlafen.
        Er will wissen, wie der Roman ausgeht. Der, den Sie ihm vorgelesen haben.
        Das letzte Kapitel haben sie herausgenommen. Die Druckerei sagt, um Papier zu sparen.
        Was soll ich ihm sagen?
        Sagen Sie ihm, sie steigt in den Zug.
        @a_dog
        Block A4. Die Miliz bitte. Es geht um einen Hund.
        Auf unserer Treppe steht ein Hund mit Krawatte.
        Wem gehört er?
        Der ist von der Kontrolle. Er steht da seit Dienstag. Wir sagen ihm inzwischen alle guten Morgen.
        @a_swim
        Block A4. Den Ingenieur Radu Stan, in der Weidenstraße.
        Hast du noch den Schlauch, vom Lastwagen?
        Wozu brauchst du den im Dezember?
        Mein Junge schwimmt gut, aber Serbien ist ein breiter Fluss.
        ...Ich flicke ihn doppelt. Du hast mich nicht angerufen.
        @a_petrol
        Radu Stan, Weidenstraße. Block A4, das Flurtelefon.
        Hast du noch den Kanister für mich?
        Zwanzig Liter, dreihundert Lei. Mein Schwager zapft es aus dem Krankenwagen.
        Aus dem KRANKENWAGEN?
        Nur aus dem, der sonntags nicht fährt.
        @a_jeans
        Das Studentenheim. Die Zelle am Markt. Da wartet jemand.
        Sind die echt? Mit Etikett?
        Levi's, von einem Matrosen. Tausendzweihundert. Allein das Etikett ist fünfhundert wert.
        Und ohne Etikett?
        Dann sind es Hosen.
        @a_eggs
        Die Bäckerei. Bei Pană bitte.
        Herr Pană, ich brauche Eier für die offizielle Torte.
        Wie viele verlangt das Rezept?
        Dreißig.
        Und wie viele hat man dir gegeben?
        Ein Foto von der Torte.
        @a_coal
        Das Altersheim. Die Reparaturgenossenschaft.
        Der Ofen ist in Ordnung, die Kohle ist kaputt.
        Was ist mit der Kohle?
        Es sind Steine. Angemalt.
        Jemand hat Steine angemalt?
        Jemand hat den Plan erfüllt.
        @a_vet
        Telefonzelle, Markt. Die Poliklinik bitte. Es geht um Medizin.
        Ich hab ein Schwein, das hustet.
        Das ist ein Krankenhaus für Menschen, Onkel.
        Weiß ich. Was kostet Penicillin für Menschen?
        ...Einen Schinken. Nicht die Schulter. Den Schinken.
        @a_pig
        Block B2, Herr Costea. Block A4 bitte.
        Herr Nachbar, was ist das für ein Geräusch in Ihrer Badewanne?
        Welches Geräusch?
        Es grunzt.
        Das sind die Rohre. Bis Weihnachten ist Ruhe.
        @a_visa
        Das Heim. Das Rathaus, Passangelegenheiten.
        Ich habe einen Pass beantragt.
        In welchem Jahr?
        1983.
        Haben Sie Geduld. Man hat Sie nicht abgelehnt, man hat Sie nicht bemerkt.
        @a_glider
        Das Kesselhaus. Das Lyzeum bitte. Den Physikraum.
        Kann ein Mensch mit Bettlaken fliegen?
        Theoretisch?
        In westlicher Richtung.
        Er bräuchte vierzig Quadratmeter, und er müsste tot sein.
        Dreißig hab ich.
        @a_map
        Die Schneiderin. Das Studentenheim.
        Hat jemand von euch einen Mantel bei mir gelassen? Im Futter steckt ein Plan.
        Wovon?
        Von der U-Bahn.
        Wir haben keine U-Bahn.
        Genau das dachte ich auch.
        @a_stamp
        Das Altersheim. Das Rathaus.
        Wir haben eine Schreibmaschine anzumelden. Die von Herrn Aurel.
        Funktioniert sie?
        Nur der Buchstabe "U". Damit schreibt er seiner Frau.
        Bringen Sie eine Probe vom "U" mit.
        @a_carbon
        Das Studentenheim. Die Reparaturgenossenschaft bitte.
        Haben Sie Kohlepapier?
        Für wie viel Hausaufgaben?
        Zweihundert Abschriften von einer. Keiner unterschreibt. Wir lassen sie in den Straßenbahnen liegen.
        Straßenbahnen haben wir auch keine, Kind. Versuch's in der Brotschlange. Die haben Zeit zum Lesen.
        @a_quiet
        Pater Iustin. Das Altersheim, wenn Sie so gut sind.
        Fragt Herr Aurel noch nach mir?
        Jeden Abend. Er will beichten.
        Was kann er da drin schon angestellt haben?
        Er sagt, er hat gewählt. Jedes Mal.
        @a_aunt
        Telefonzelle. Ein Ferngespräch nach Orșova bitte. Meine Tante.
        Tantchen, ich hab reife Walnüsse. Zwei Säcke.
        Im Dezember?
        Zwei Säcke, Tantchen, vor dem Fünfzehnten.
        ...Ich lass das Tor offen.
        @a_walnut
        Die Bäckerei. Die Alimentara.
        Haben Sie Walnüsse, für den Weihn... für den Winterkuchen?
        Wir haben Walnussessenz.
        Was ist da drin?
        Essenz.
        @a_light
        Die Feuerwehr. Das Rathaus.
        Wenn ihr den Strom abstellt, geht die Sirene nicht.
        Dann macht kein Feuer, solange er weg ist.
        Können wir das schriftlich haben?
        Nicht, solange er weg ist.
        @a_sit
        Das Kesselhaus. Das Heim, jemanden mit lauter Stimme bitte.
        Studiert bei euch einer Jura?
        Einer schon. Er schläft.
        Weck ihn. Frag ihn, ab wie vielen Leuten an einem Ort es strafbar wird. Wir brauchen noch ein paar mehr.
        @a_candle
        Frau Olaru, Mühlenstraße. Die Apotheke, mein Lieber.
        Haben Sie Kerzen?
        Wie viele?
        Wie viele hast du denn?
        ...Was ist los, Frau Olaru?
        Winter, Mädchen.
        @a_order
        Das Kreiskomitee. Das Rathaus.
        Nehmt die Losung von der Brücke.
        "Die Zukunft ist hell"?
        Zwei Buchstaben sind abgefallen. Jetzt ist es eine Frage.
        @a_ham
        Das Carpați. Das Kreiskomitee bitte.
        Sie haben für das Bankett morgen vierzig Portionen bestellt.
        Ja?
        Für wie viele Leute, damit wir wissen, wie wir decken?
        ...Lassen Sie etwas Abstand zwischen ihnen.
        @a_tooth
        Block A4. Die Poliklinik bitte.
        Mein Mann hat im Brot auf etwas gebissen.
        Auf einen Stein?
        Auf einen Zettel.
        Was stand drauf?
        Nichts. Da stand "Freitag".
        @b_radio
        Die Reparaturgenossenschaft. Ingenieur Stan, Weidenstraße.
        Ihr Radio ist fertig. Ich hab eine Maus darin gefunden.
        Lebendig?
        Sie hatte ein Nest auf der Kurzwelle. Sie weiß mehr als wir beide.
        Lassen Sie sie drin.
        @b_school
        Das Lyzeum. Familie Ionescu bitte.
        Ihr Ältester hat geschrieben, die Kartoffel hat Augen, "damit sie sieht, wie weit wir es gebracht haben".
        Er hat Fantasie.
        Ich hab ihm eine Eins gegeben und das Heft verbrannt. Sagen Sie ihm, es war sehr gut.
        @b_wedcake
        Die Bäckerei. Fräulein Dinu, die Schneiderin.
        Wegen der Hochzeitstorte Ihrer Freundin. Ein Stockwerk schaffen wir.
        Und die anderen zwei?
        Pappe. Bemalt. Ab dem dritten Tisch merkt es keiner.
        Und die ersten zwei Tische?
        Da setzen Sie die Funktionäre hin. Die kennen das.
        @b_grave
        Das Rathaus, Personenstand. Das Altersheim.
        Nach unseren Unterlagen ist Herr Aurel 1978 verstorben.
        Er sitzt neben mir. Er isst Suppe.
        Das muss er persönlich erklären kommen.
        Dass er lebt?
        Mit zwei Zeugen.
        @b_hair
        Die Schneiderin. Frau Văcaru, zu Hause.
        Gnädige Frau, der Pelz ist um vier Zentimeter weiter gemacht.
        Er ist eingelaufen.
        Natürlich, gnädige Frau. In Ihrer Straße laufen alle Pelze ein.
        @b_piano
        Das Restaurant Carpați. Das Lyzeum, den Musikraum.
        Unser Pianist hat Lungenentzündung. Können Sie uns einen leihen?
        Einen Pianisten?
        Ein Kind genügt. Die Delegation kennt nur ein Lied, und da klatscht sie durch.
        @b_key
        Block A4. Die Feuerwehr. Es brennt nicht.
        Ich hab mich ausgesperrt.
        Von wo rufen Sie an?
        Vom Flur. In einem Handtuch.
        Ist es dringend?
        Es hat zwölf Grad minus, Genosse.
        Wir bringen die Leiter. Und ein zweites Handtuch.
        @b_boots
        Die Garnison, Versorgung. Die Alimentara.
        Wir haben sechshundert linke Stiefel.
        Ich hab neunhundert Dosen Bohnen.
        Und?
        Nichts. Ich wollte es auch mal jemandem erzählen.
        @b_clock
        Der Bahnhof. Die Reparaturgenossenschaft.
        Die große Uhr ist stehen geblieben.
        Wann?
        Zehn vor vier.
        Dann geht sie zweimal am Tag richtig. Das schaffen die Züge nicht.
        @b_sock
        Das Altersheim. Die Schneiderin bitte.
        Frau Aurora möchte ihr Hochzeitskleid enger machen lassen.
        Heiratet sie?
        Sie sagt, man weiß nie. Sie ist einundachtzig, sie hat Zeit.
        Sagen Sie ihr, Donnerstag. Ich nähe ihr Taschen ein.
        @b_bus
        Telefonzelle, der Markt. Das Rathaus, Verkehr.
        Die Vier ist seit Montag nicht gekommen.
        Die Vier wurde eingestellt.
        Warum steht dann eine Schlange an der Haltestelle?
        Da steht eine Schlange? Wonach?
        Weiß keiner. Sie wird länger.
        @b_zoo
        Das Lyzeum. Das Rathaus, Kulturabteilung.
        Wir möchten mit der Fünften in den Zoo.
        Der Zoo hat noch einen Wolf.
        Das reicht für die Fünfte.
        Bringen Sie ihm was mit. Kein Kind.
        @b_bell
        Pater Iustin. Die Reparaturgenossenschaft.
        Mein Glockenseil ist gerissen. Haben Sie elf Meter Seil?
        Wir dürfen Kirchen kein Seil verkaufen, Pater.
        Dann leihen Sie es einem Mann, der eine sehr lange Wäscheleine aufhängen muss.
        Für wie viele Hemden?
        Eins. Jeden Sonntag.
        @b_stats
        Das Rathaus, Statistik. Das Werk bitte, das Büro des Direktors.
        Ihre Produktionszahl für November ist dieselbe wie im Oktober.
        Wir sind beständig.
        Es ist dieselbe Seite. Mit einem Kaffeering drauf.
        Dann rechnen Sie den Kaffee dazu.
        @b_heat
        Block B2, Herr Costea. Das Rathaus, die Heizungsabteilung.
        In meinem Schlafzimmer sind es neun Grad.
        Die Vorschrift sieht vierzehn vor.
        Ich hab ihm die Vorschrift vorgelesen. Es sind immer noch neun.
        Unter uns, Onkel? Die Kohle ging ins Ausland, den Palast bezahlen. Setzen Sie noch eine Mütze auf.
        @b_flat
        Die Druckerei. Die Zelle am Markt. Da wartet mein Bruder.
        Hast du die Wohnung?
        Ich hab eine Nummer. Ich bin der Vierhundertelfte.
        Und wer ist der Erste?
        Der Hund vom Ersten Sekretär. Im Ernst. Sie läuft auf den Hund. So ist er, ihr Kommunismus: Der Hund kommt vor uns.
        @b_choir
        Das Lyzeum. Das Kino Patria.
        Wir brauchen euren Saal für die Huldigungsfeier. Vierhundert Kinder, elf Gedichte.
        Alle über dieselbe Person?
        Eins handelt von der Ernte. Er steht mittendrin.
        Sag den Kleinen, sie sollen nuscheln. Wenn man nuschelt, ist es fast ein Weihnachtslied, und Gott merkt nicht, für wen.
        @b_sugar
        Bei Pană. Die Bäckerei, das hintere Büro.
        Du wolltest Zucker.
        Ich will alles, Herr Pană. Ich backe mit Luft.
        Zehn Kilo. Auf dem Sack steht "Zement". Im Tausch gegen vierzig Brote die Woche, vor der Öffnung.
        Vierzig! ...Ist er wenigstens weiß?
        Weißer als der Zement.
        @b_tyre
        Radu Stan. Der Bahnhof, das Fundbüro.
        Ich habe vier Reifen verloren.
        Wann?
        Nächsten Dienstag.
        Dann werden sie am Mittwoch gefunden. Zweihundert Lei das Stück. Das Auto bringst du selber mit.
        @b_blood
        Die Poliklinik. Das Carpați, den Oberkellner.
        Sie sind Blutspender, Genosse. Dafür gibt es einen Gutschein für ein Steak.
        Ich weiß. Ich hab elf gegessen.
        Sie haben diesen Monat elfmal Blut gespendet?
        Meine Vettern. Ich kaufe die Gutscheine auf. Billiger als auf dem Markt, und schön blutig.
        @b_tooth
        Die Schneiderin. Die Poliklinik, den Zahnarzt.
        Ich hab Zahnschmerzen, Herr Doktor.
        Betäubung hab ich keine, Fräulein. Aber mir fehlt an jedem Kittel ein Knopf.
        Ich bringe Nadel und Faden mit.
        Und ich mache langsam.
        @b_perm
        Das Carpați, die Garderobe. Die Schneiderin.
        Jemand hat einen Mantel mit elf Löffeln drin hiergelassen.
        Wessen Löffel?
        Unsere.
        Und der Mantel?
        Sehr guter Mantel. Könnten Sie ihn um einen Mann enger machen?
        @b_moon
        Das Studentenheim. Das Lyzeum, die Sternwarte.
        Stimmt es, dass am Freitag eine Finsternis ist?
        Nein.
        In der Zeitung steht, sie sei abgesagt.
        Dann stimmt es, dass eine geplant war.
        @b_dance
        Das Kino. Das Studentenheim.
        Am Samstag, nach dem Film, lasse ich den Saal eine halbe Stunde offen. Aus Versehen.
        Gibt's Musik, aus Versehen?
        Im Gerät liegt ein Band. Ich weiß nicht, wie es da hingekommen ist. Draufsteht "Beatles".
        Wir bringen unsere eigenen Versehen mit.
        @b_bridge
        Das Kesselhaus. Das Rathaus, wegen der Grenzscheine.
        Ich hätte gern einen Angelschein für die Donau.
        Was angelt man im Dezember?
        Karpfen.
        Welches Ufer mag der Karpfen lieber?
        Das andere. Wie alle.
        @b_truck
        Die Bäckerei. Ein Ferngespräch nach Orșova bitte. Unser Mehlfahrer.
        Wie ist die Straße?
        Schnee und drei Sperren. Sie stechen mit Bajonetten in die Säcke.
        Dann setz ihn hinter die Hefe. In die Hefe sticht nie einer. Das Boot geht um vier.
        Sag ihm, er soll aufhören zu niesen.
        @b_ink
        Das Lyzeum. Die Druckerei bitte.
        Haben Sie eine Matrize für eine Mathearbeit?
        Wie viele Abzüge?
        Dreihundert. Es ist keine Mathematik. Es ist ein Satz. Er soll bis Freitag in jeder Manteltasche stecken.
        Was für ein Satz?
        "Ist Ihnen warm?"
        @b_type
        Die Zeitung. Die Reparaturgenossenschaft bitte.
        Ich muss neun Schreibmaschinen zur Miliz bringen, für die jährliche Schriftprobe.
        Auf dem Formular sehe ich nur acht, Fräulein Rusu.
        Die neunte ist schüchtern. Könnten Sie sie vielleicht für mich verlieren? So für einen Monat?
        Ich verliere ständig was.
        @b_wal
        Das Altersheim. Die Zelle am Markt. Da steht ein Junge.
        Bist du der Neffe von der Oberschwester? Hör zu, Kind.
        Ja.
        Die reifen Walnüsse sind auf dem Dachboden. Ein Sack. Er hat seit Sonntag nichts gegessen, bring ihm Suppe.
        Ist er schwer?
        Er ist neunzehn. Er weint nachts. Sei leise auf der Treppe.
        @b_jam
        Die Schneiderin. Pater Iustin bitte, im Pfarrhaus.
        Pater, meine Regale sind voll. Nehmen Sie mir Eingemachtes ab?
        Was haben Sie denn?
        Quittenmarmelade. Zwei Gläser. Eins hat Fieber.
        Im Glockenturm ist es trocken. Bringen Sie sie während der Messe, wenn alle auf den Boden schauen.
        @b_realjam
        Bei Ionescu. Die Alimentara bitte.
        Haben Sie Gläser?
        Leere?
        Leere. Ich koche Pflaumenmus, und Deckel hab ich auch keine.
        Neunhundert, mit Bohnen drin. Essen Sie die Bohnen.
        @b_dog2
        Die Feuerwehr. Den Milizposten.
        Wir haben den Schlauch verloren.
        Verloren?
        Er wurde beschlagnahmt. Von Männern in Ledermänteln. Unterschrieben haben sie mit "Der Schlauch".
        Was wollen die mit einem Feuerwehrschlauch?
        Sie sahen nicht so aus, als ob sie zu einem Feuer fahren.
        @b_queue2
        Der Markt, die Zelle. Block B2, Frau Popa.
        Komm runter, hier ist eine Schlange.
        Wonach?
        Hat keiner gefragt. Aber es ist still, und alle schauen sich an.
        Wie, sie schauen sich an?
        Ins Gesicht.
        @b_sing
        Das Studentenheim. Pater Iustin.
        Pater, kennen Sie den Text von den alten Weihnachtsliedern? Alle Strophen?
        Alle. Warum?
        Wir singen vor dem Kreiskomitee. Hundert Leute, oder mehr. Wenn sie ein Weihnachtslied verhaften wollen, bitte.
        Fangt in F an. F schafft jeder.
        @b_law
        Das Lyzeum, das Lehrerzimmer. Das Heim bitte.
        Heute war niemand in wissenschaftlichem Sozialismus.
        Die waren krank, Herr Professor.
        Alle neunzig?
        Dieselbe Krankheit, Herr Professor. Sie bricht am Donnerstag aus, auf dem Platz, um fünf.
        ...Ich spüre, wie es bei mir auch losgeht.
        @b_leather
        Das Carpați. Das Inspektorat bitte.
        Ihre Herren haben in der Garderobe elf Ledermäntel vergessen.
        Vergessen?
        Sie sind im Pullover heimgegangen. Sie haben gefragt, ob wir Baskenmützen haben.
        @b_flag
        Die Schneiderin. Die Zeitung bitte.
        Heute waren drei Leute da, alle mit derselben Änderung.
        Ein Kleid?
        Eine Fahne. Alle wollen die Mitte herausgeschnitten haben.
        ...Was verlangen Sie dafür?
        Nichts. Es ist ja nur ein Loch.
        @b_ant
        Die Reparaturgenossenschaft. Block A4, das Flurtelefon.
        Weißt du, wie viele Antennen ich heute gedreht hab?
        Wohin?
        Nach Belgrad. Die zeigen Timișoara. Von meiner Werkstatt aus sieht man die Panzer, in Farbe, und dabei hab ich gar kein Farbgerät.
        Ich komm rüber.
        #h1
        Ana hat dir das halbe Brot aufgehoben und tut so, als wäre es mehr als die Hälfte. Sie will etwas über die Stimmen hören.
        "Ist es wie im Radio?" fragt sie. "Ist es wie im Film?"
        Ihr vom Plakat über Aspirin erzählen | Sie lacht, bis sie sich setzen muss. Das Kleine protestiert.
        Sagen, dass du nicht darüber reden darfst | "Jetzt schon?" sagt sie. Sie faltet das Brotpapier sehr klein zusammen.
        #h2
        Frau Popa von nebenan kommt herein, ohne zu klopfen, das ist ihre Art zu klopfen. Sie hat ein gekochtes Ei, in ein Taschentuch gewickelt.
        "Für das Kleine. Meine Henne ist nicht gemeldet, also haben Sie nie ein Ei gesehen."
        Das Ei annehmen | Ana isst es mit geschlossenen Augen. Sie braucht zehn Minuten.
        Ihr 15 Lei dafür geben | Frau Popa nimmt das Geld, beleidigt, und kommt mit einem zweiten Ei zurück, wütend.
        #h3
        Gogu Pană, der Verkaufsleiter, wartet auf der Treppe mit einem Paket, das sich Mühe gibt, nicht wie ein Paket auszusehen.
        "Du hast gute Ohren, Nachbar", sagt er. "Gute Ohren muss man füttern." Er weiß es. Natürlich weiß er es.
        Das Fleisch nehmen | Schweinenacken. Der Geruch zieht durch den ganzen Block, und der ganze Block wird still.
        Es ehrlich kaufen, 35 Lei | "Ehrlich!" sagt Pană. Er schreibt sich das Wort auf, so gut gefällt es ihm.
        Ihn wegschicken | Du hörst ihn hinuntergehen, Stockwerk für Stockwerk, und nirgends klopft er.
        #h3b
        Die Alimentara hat einen neuen Leiter. Er hat das Plakat mit dem Schinken ins Schaufenster gehängt, sehr gut beleuchtet.
        Davor steht Frau Pană in Pantoffeln. Sie sieht dich an, sagt guten Abend und bleibt stehen.
        Guten Abend sagen | Ana hat es vom Fenster aus gesehen. Sie fragt nicht.
        Ihr 20 Lei in die Tasche stecken | Sie findet sie, bevor du an der Treppe bist. Sie dreht sich nicht um.
        #h4
        Ana kann nicht schlafen. Sie möchte dem Kind heute Nacht einen Namen geben, falls der Strom ausfällt und sie es im Kopf nicht mehr sehen kann.
        Sie hat zwei Listen. Alle, die im Fernsehen vorkommen, hat sie durchgestrichen.
        "Ilinca, wenn es ein Mädchen wird" | "Ilinca", sagt sie und wartet. "Es hat getreten. Das ist eine Unterschrift."
        "Matei, wenn es ein Junge wird" | "Matei", sagt sie und wartet. "Es hat getreten. Das ist eine Unterschrift."
        "Lieber nicht. Das bringt Unglück" | Sie faltet beide Listen zusammen und legt sie in die Schublade zu den Lebensmittelkarten.
        #h5
        Kein Licht. Auch kein Gas. Ihr sitzt in Mänteln in der Küche. Unter dem Bett steht ein Radio, und in München liest ein Mann die Nachrichten, als wären es Nachrichten.
        "Nur eine Minute", sagt Ana. "Mit der Decke drüber."
        Unter der Decke zuhören | Die Stimme kommt und geht wie ein Leuchtturm. Berlin, Prag, Sofia. Ana zählt sie an deinen Fingern ab.
        Es auslassen | Ihr liegt im Dunkeln und hört es trotzdem, durch die Wand, von Herrn Costea.
        #h6
        Ana ist auf der Treppe ohnmächtig geworden. Zwei Frauen haben sie hochgetragen. Eine von ihnen hat ein Glas auf dem Tisch gelassen und keinen Namen.
        Es ist Quittenmarmelade. Es ist tatsächlich Quittenmarmelade.
        Ana die Marmelade geben | Sie isst sie aus dem Glas, mit dem Finger. "Wer kocht denn so was im Dezember?" sagt sie.
        Sie in den Ausguss kippen | Ana schaut den Ausguss an und dann dich, ziemlich lange.
        #h7
        Stiefel vor der Tür für den Nikolaus, obwohl es verboten ist. Deine hat Ana geputzt.
        In einem steckt eine Orange. Im Restaurant kosten sie zwei Schachteln Kent das Stück. Ana schwört, sie war es nicht. Du schwörst, du warst es nicht.
        Sie mit Ana teilen | Die Schale legt sie auf die Heizung. Einen Abend lang riecht die Wohnung nach einem anderen Land.
        Sie dem kleinen Ionuț hinunterschicken | Seine Mutter kommt herauf und fragt, was das ist und ob man das Äußere mitisst.
        #h8
        Das Fieber ist gesunken, aber auf dem Zettel der Ärztin steht Ampicillin, und auf dem Zettel der Apotheke steht, dass es keins gibt.
        Ein Mann in der Schlange hat eine Schachtel. Er will 70 Lei oder 2 Schachteln Kent.
        70 Lei zahlen | Er zählt zweimal nach und legt eine Zitrone dazu, aus schlechtem Gewissen.
        Mit 2 Kent zahlen | Er riecht zuerst an den Schachteln, wie an Blumen.
        Ohne auskommen | Du sitzt mit einem nassen Handtuch da und zählst zwischen ihren Atemzügen.
        #h8b
        Ein ruhiger Sonntag. Anas Füße sind so kalt, dass sie ihnen etwas gestrickt hat, weder Socken noch Pullover.
        Ihr die Füße reiben und eine Geschichte vom Meer erfinden | In der Geschichte ist das Meer warm. Das ist die ganze Handlung.
        Schlafen. Du hast es dir verdient | Du träumst von Zeigern, und alle zittern.
        #h9
        Der Major schickt seinen Fahrer nach dir. Nicht in den Keller, in das Büro mit dem Teppich. Es gibt Kaffee. Echten Kaffee.
        "Ana sollte im Parteikrankenhaus entbinden", sagt er. "Dort gibt es warmes Wasser. Unterschreib hier. Eine Formalität. Du schreibst nur auf, was du im Treppenhaus hörst."
        Unterschreiben | Der Füller ist sehr gut. Du darfst ihn behalten.
        "Ich habe eine furchtbare Handschrift, Genosse Major" | Er lacht, richtig, lange. "Der Letzte auch", sagt er.
        #h10
        Schnee bis zu den Fenstern im Erdgeschoss. Auf der Treppe zwischen dem zweiten und dritten Stock schläft ein Fremder in Sommerschuhen. Er ist höchstens achtzehn und trägt ein Armeekoppel.
        Ihn hereinholen. Eine Nacht | Er isst im Stehen. Am Morgen ist er weg, und den Teller hat er gespült.
        Ihm eine Decke hinlegen | Am Morgen liegt die Decke gefaltet auf deiner Fußmatte.
        Den Milizposten anrufen | Sie führen ihn behutsam hinunter. Das ist das Schlimmste daran, wie behutsam.
        #h11
        Der ganze Block schläft, und unter jeder Tür ist ein Streifen Licht. Der Mann in München liest nicht mehr vor. Er spielt eine Aufnahme ab. Es ist eine Menschenmenge, und dann ist es keine Menschenmenge mehr.
        Ana hat die kleine Tasche auf den Knien.
        "Wir fahren zu deiner Mutter, aufs Land" | Du fragst nach dem Bus. Es gibt keinen Bus. Das Geld behalten sie.
        "Wir bleiben. Wir lassen die Tür zu" | Sie packt ein einziges Teil aus, das kleinste Mützchen, und lässt es nicht mehr los.
        Zu Herrn Costea hinuntergehen. Dort sind alle | Elf Leute um ein Radio. Keiner grüßt keinen. Jemand rückt für dich zur Seite.
        #h12
        Der Mann vom Major bringt dich nach Hause, ohne ein Wort, bis vor die Tür. Dort zieht er vor Ana den Hut.
        "So eine hab ich auch", sagt er und schaut auf ihren Bauch. "Sie ist vier." Er wirkt überrascht, dass er es gesagt hat.
        Fragen, wie sie heißt | "Ana", sagt er. Dann geht er, ziemlich schnell.
        Die Tür schließen | Du hörst ihn dort stehen. Dann hörst du ihn nicht mehr dort stehen.
        #h13
        Ana ist wach. In der ganzen Stadt schläft niemand. Sie sitzt am Fenster in deinem hässlichen Mantel.
        "Morgen, was sie dir dort auch sagen", sagt sie, "tu eine einzige Sache, von der du dem hier erzählen würdest."
        "Versprochen" | Sie hält dir den kleinen Finger hin. Du musst einschlagen.
        "Ich will nur, dass wir da durchkommen" | "Ich weiß", sagt sie. "Auch das kann man erzählen."
        #q1
        Ein Raum unter der Straße. Eine Lampe, ein Tisch, zwei Stühle, einer davon ist warm. Major Dobre liest deine Akte und blättert mit nassem Finger um.
        "Auf deinen Leitungen wurden Dinge gesagt, und ich musste sie von meinen eigenen Leuten erfahren. Bist du taub oder müde?"
        "Müde, Genosse Major. Meine Frau ist krank" | "Dann sorgen wir dafür, dass du weniger Sorgen hast. Geld zum Beispiel."
        "Ich habe den Witz nicht verstanden" | Er erklärt ihn dir. Sein Assistent hilft beim Erklären.
        "Ich habe eine wichtigere Leitung abgehört" | Er blickt auf. "So, so", sagt er und schreibt es langsam auf. Es könnte stimmen. Er kann es nicht sagen.
        #q2
        "Reden wir über das Husten", sagt der Major. "Meine Leute sagen, die Luft im Amt sei furchtbar."
        Er schenkt ein Glas Wasser ein und stellt es dorthin, wo du nicht hinkommst.
        "Das ist der Staub. Die Vorhänge sind noch aus der Königszeit" | "Vorsicht mit dem Wort", sagt er. Aber ein Mundwinkel zuckt.
        Nichts sagen | Es ist ein langes Schweigen. Bezahlen tust du dafür.
        Ihm deine Zigaretten anbieten | Er nimmt sie, alle, und das Feuerzeug nimmt er auch.
        #q3
        "Ich mach es dir leicht", sagt er. "Gib mir jemanden. Irgendwen. Die Akte braucht nur eine neue Seite."
        Er dreht die Lampe ein wenig, wie man ein Bild gerade rückt.
        "Der Lehrer. Harap. Er schreibt" | Er schreibt den Namen auf. Es dauert drei Sekunden. Du hattest nicht gewusst, dass es so kurz sein würde.
        "Der Verkaufsleiter. Pană" | "Alle geben mir Pană", seufzt er. "Es wird langsam peinlich."
        "Ich kenne nur Nummern, Genosse Major" | "Dann zähl", sagt er.
        #q4
        Diesmal ist es ein anderer Stuhl, ein niedrigerer. Der Major isst einen Apfel. Du schaust auf den Apfel.
        "Was sagt deine Frau über die Schlangen?"
        "Dass sie lang sind, und sehr diszipliniert" | Er schneidet ein Stück ab und hält es dir auf dem Messer hin. Du bist nicht sicher, ob du gewonnen hast.
        "Lassen Sie meine Frau aus dem Spiel" | Er legt den Apfel weg, um beide Hände frei zu haben.
        "Ich zahle für das, was ich überhört habe" | "Wie modern", sagt er. Er zieht eine Schublade auf, damit du weißt, wohin damit.
        #q5
        "Was meinst du", fragt der Major, "ist dein Schrank da eine Maschine, oder sind das Menschen?"
        Die Lampe summt. Es ist derselbe Ton wie in deinem Amt.
        "Eine Maschine, Genosse Major" | "Gut. Maschinen werden ihrer Arbeit nicht müde. Sie werden ersetzt."
        "Menschen" | "Nein", sagt er geduldig und zeigt dir den Unterschied.
        "Was immer Sie brauchen" | "Ich brauche es billiger", sagt er.
        #q6
        Er spielt ein Band ab. Es ist deine Stimme. Vermittlung, guten Abend. Vermittlung, guten Abend. Guten Abend.
        "Hör ihn dir an", sagt der Major. "Klingt er nicht wie einer, der was verbirgt?"
        "Er klingt erkältet" | Er spielt es noch einmal. Er nickt, gegen seinen Willen.
        "Er klingt wie einer, den Sie aufnehmen" | "Was für ein Ohr", sagt er. Er meint das, das er in der Hand hat.
        "Er wird sich bessern" | "Als Erstes", sagt der Major, "leistet er einen Beitrag zur Reparatur dieses Tonbandgeräts."
        #rooster
        Sechs Uhr morgens. Sie haben dich nicht heimgefahren, sie haben dich hierher gefahren, in den Raum unter der Straße. Der Major hält ein Flugblatt an einer Ecke, als wäre es ein Fisch.
        "Lila Tinte. 'Der Hhahn', mit zwei h. Wer es auch ist, er arbeitet nachts, und er hat eine Maschine, die druckt. Nun? Wer ist der Hahn?"
        "Harap, der Lehrer" | Sie holen ihn noch vor Mittag. Am Donnerstag gibt es trotzdem ein neues Flugblatt. Der Major bedankt sich nicht.
        "Lidia Rusu, von der Zeitung" | Sie finden schwarze Tinte und weniger schwarze Tinte. Sie behalten sie trotzdem zwei Tage, der Gründlichkeit halber.
        "Tudor, vom Kino. Die Karten" | "Elf Jahre Karten", sagt der Major leise. Er zählt hundert Lei auf den Tisch. Es ist der bestbezahlte Satz deines Lebens.
        "Ich habe niemanden erkannt, Genosse Major" | "Schade", sagt er. "Ich hatte solche Hoffnungen in deine Ohren gesetzt."
        #fuse
        Das schwarze Telefon. Es ist Dobre. Bei ihm brennt etwas, dem Geräusch nach Papier.
        "Vermittler. Hinter deinem Stuhl ist ein roter Hebel. Zieh ihn, und die ganze Stadt verstummt. Keiner ruft mehr keinen an. Tu das, und deine Akte kommt mit meiner ins Feuer. Nie erfährt einer, was du mir geschrieben hast."
        Den Hebel ziehen | Vierzig Lampen gehen aus, von links nach rechts. Es ist sehr still. Du hast diesen Raum noch nie ohne Stimmen gehört.
        Auflegen. Alle Leitungen auf einmal schalten | Du steckst alles ein, was du hast. Vierzig Leitungen, und alle reden gleichzeitig. Es klingt wie eine Straße.
        "Bringen Sie mir die Akte, Genosse Major. Ich will sie lesen" | Ein langes Schweigen. "Das sieht dir ähnlich", sagt er. Er legt sie auf die Stufen, mit einer Schnur zugebunden. Sie ist dicker, als du dachtest.
        #e_dead
        DIE KALTE WOHNUNG
        An einem Dienstag haben sie Ana ins Kreiskrankenhaus gebracht, in einem Brotwagen. Um vier darfst du anrufen.
        Um vier ist besetzt. Du weißt besser als jeder andere in dieser Stadt, was das heißt und was es nicht heißt.
        Sie lebt. Ihr beide werdet leben. Aber das Mützchen bleibt in der Schublade, und als die Revolution kommt, zieht sie singend unter eurem Fenster vorbei, und ihr hört ihr beide durch die Scheibe zu.
        #e_arrest
        DER KANAL
        Beim vierten Mal gibt es keinen Tisch und keine Lampe. Es gibt einen Lastwagen.
        Im neuen Jahr öffnet ein Wächter, der nicht mehr weiß, wessen Wächter er ist, ein Tor und sagt, ihr könnt alle nach Hause gehen. Du läufst zwei Tage.
        Ana macht auf, ein Kind auf dem Arm, das dich ansieht, wie man einen Fremden ansieht, höflich. Du sagst: Guten Abend. Vermittlung. Und das Kind lacht.
        #e_informer
        MITARBEITER DES MONATS
        Am 22. Dezember, gegen Mittag, hebt ein weißer Hubschrauber von einem Dach in Bukarest ab. Bis zum Abend hatte nie irgendwer irgendwen unterstützt.
        Den Füller hast du behalten. Im Frühjahr ruft Dobre an, aus einem Büro mit Pflanzen. Er macht jetzt Import-Export. Er hat dein Ohr immer bewundert.
        Das Kind ist gesund, die Wohnung ist warm. Im Treppenhaus sagen die Leute guten Abend und schweigen dann, bis du vorbei bist. Du hörst jedes Wort davon.
        #e_file
        DIE AKTE
        Am 22. Dezember, gegen Mittag, hebt ein weißer Hubschrauber von einem Dach in Bukarest ab. Das Kind kam vier Stunden vorher zur Welt, bei Kerzenlicht, und draußen sang die halbe Stadt.
        Du liest deine Akte am Küchentisch. Sie hat 214 Seiten. Herr Costea hat über dich geschrieben. Nelu hat über dich geschrieben. Auch Tanti Veta, elf Jahre lang: "Der Vermittler hört nichts. Dafür lege ich die Hand ins Feuer."
        Diese Seite liest du Ana vor, zweimal. Mit dem Rest machst du den Ofen an.
        #e_free
        FREIE LEITUNG
        Am 22. Dezember, gegen Mittag, hebt ein weißer Hubschrauber von einem Dach in Bukarest ab. In Valea Rece sieht es keiner, weil alle auf dem Platz sind, mit leeren Händen, und dann mit Suppe darin.
        Der Oberst sagt, der Befehl habe ihn nie erreicht. Mit der Leitung war etwas nicht in Ordnung.
        Ana kommt auf einem Schlitten nach Hause, mit einem Bündel in deinem hässlichen Mantel. Leute, die du nie gesehen hast, halten dich auf der Straße an, hören dich guten Morgen sagen, werden blass und umarmen dich dann. Sie kennen die Stimme.
        #e_blood
        DER BEFEHL GING DURCH
        Du hast ihn durchgestellt. Es dauerte anderthalb Sekunden, ein roter Stecker und ein weißer.
        Am 22. Dezember, gegen Mittag, hebt ein weißer Hubschrauber von einem Dach in Bukarest ab, und alles ist vorbei. Es war auch im Morgengrauen schon vorbei, als sie auf dem Platz schossen, nur hatte es Valea Rece niemand gesagt.
        Das Kind kommt an diesem Morgen zur Welt. Vor der Bäckerei stehen elf Kerzen. Ana fragt nie, wer in jener Nacht am Schrank saß. Sie sagt: "Du hast getan, was man dir gesagt hat." Sie sagt es freundlich.
        #e_dark
        NIEMAND HAT ETWAS GEHÖRT
        Du hast den Hebel gezogen. Die ganze Nacht war Valea Rece so still wie eine Fotografie, und jedes Fenster glaubte, es sei als einziges wach.
        Am 22. Dezember, gegen Mittag, hebt ein weißer Hubschrauber von einem Dach in Bukarest ab. Du erfährst es um fünf Uhr nachmittags von einem Mann, der die Nachricht für eine Zigarette verkauft.
        Ana und dem Kind geht es gut. Es gibt keine Akte. Es gibt überhaupt nichts, was besagt, dass du je dort warst. In manchen Nächten liegst du wach und wartest darauf, dass dich jemand deswegen anruft.
        #e_through
        DURCHGEKOMMEN
        Am 22. Dezember, gegen Mittag, hebt ein weißer Hubschrauber von einem Dach in Bukarest ab. Du schläfst auf dem Stuhl, die Kopfhörer noch auf.
        Ein Held warst du nicht, und das andere warst du auch nicht, oder nicht mehr als die meisten. Du hast das halbe Brot aufgehoben. Manchmal hast du gehustet.
        Am Abend ruft Ana aus der Entbindungsstation in der Vermittlung an. "Ich bin's", sagt sie. "Sag es noch mal. Sag, wie du es sagst." Zuerst kannst du nicht. Hinter ihr beschwert sich jemand sehr Kleines bei der Leitung.
        @c_lift
        Block A4. Die Reparaturgenossenschaft bitte. Es geht um den Aufzug.
        Der Aufzug steckt zwischen dem vierten und dem fünften Stock.
        Ist jemand drin?
        Herr Petrescu. Seit gestern.
        Und was sagt er?
        Dass es wärmer ist als in seiner Wohnung.
        @c_statue
        Das Rathaus. Die Reparaturgenossenschaft.
        Der Statue im Park ist eine Hand abgefallen.
        Welche?
        Die, die in die Zukunft zeigt.
        Bis Freitag mach ich Ihnen eine neue. Wohin soll sie zeigen?
        ...Machen Sie eine, die in der Tasche steckt.
        @c_cake
        Das Carpați, die Küche. Die Bäckerei.
        Ich brauche eine Torte für zweihundert Leute.
        Woraus?
        Aus Kerzen. Bis sie die alle ausgepustet haben, sieht keiner mehr, dass keine Torte da ist.
        @c_library
        Das Lyzeum, die Bibliothek. Die Druckerei bitte.
        Sie haben uns vierzigmal dasselbe Buch geschickt.
        Das ist Band einunddreißig.
        Die Schüler hätten gern etwas mit Handlung.
        Versuchen Sie es mit dem Register. Da passiert eine Menge.
        @c_twins
        Die Entbindungsstation. Das Rathaus, Personenstand.
        Wir haben Zwillinge. Der Vater will sie Plan und Kongress nennen.
        Zwei Jungen?
        Zwei Mädchen.
        Er soll eine Nacht drüber schlafen. Und die Mutter soll den Stift verstecken.
        @c_umbrella
        Das Altersheim. Der Bahnhof, das Fundbüro.
        Frau Aurora hat einen Schirm im Zug vergessen.
        Wann?
        1944.
        Wie sah er aus?
        Schwarz.
        Einen Moment... Hat er einen Entenkopf als Griff?
        @c_hen
        Block B2, Frau Popa. Die Miliz bitte. Es geht um ein Huhn, das mir nicht gehört.
        Auf meinem Balkon sitzt ein Huhn.
        Wem gehört es?
        Niemandem. Es ist zu Besuch.
        Legt es?
        Herr Sergeant, Gast ist Gast. Ich frag nicht, was er macht.
        @c_snow
        Das Kino Patria. Die Bäckerei bitte.
        Haben Sie Mehl? Ich brauche Schnee für die Bühne.
        Wenn ich Mehl hätte, Herr Tudor, würde ich Brot backen.
        Und was backen Sie?
        Schnee.
        @c_score
        Die Feuerwehr. Der Milizposten. Es geht um Fußball.
        Sonntag, wie letztes Jahr?
        Letztes Jahr habt ihr verloren.
        Der Schiedsrichter war euer Leutnant.
        Ist er immer noch.
        Dann schreib auf, dass wir verloren haben, und wir kommen nur zum Bier.
        @c_exam
        Das Studentenheim. Die Poliklinik. Ich brauche ein Attest.
        Ich hab morgen Prüfung. Was kann ich bis dahin kriegen?
        In welchem Fach?
        Wissenschaftlicher Atheismus.
        Dann helfe Ihnen Gott. Ich schreibe Bronchitis.
        @c_shoes
        Alimentara Nummer fünf. Die Garnison, Versorgung.
        Genosse, wegen Ihrer sechshundert linken Stiefel.
        Ja?
        Ein Lastwagen hat hier gerade sechshundert rechte abgeladen.
        Rühren Sie sich nicht. Sagen Sie es keinem. Ich komme.
        @c_mushroom
        Familie Ionescu. Die Poliklinik, und schnell.
        Mein Mann hat einen Pilz gegessen.
        Aus dem Wald?
        Von der Wand. Im Bad.
        Und wie fühlt er sich?
        Er fragt, ob noch einer da ist.
        @c_census
        Das Rathaus, die Volkszählung. Block B2, das Flurtelefon.
        Wie viele Personen wohnen in Wohnung elf?
        Offiziell?
        Offiziell.
        Drei.
        Und zu den Mahlzeiten?
        Niemand. Es gibt keine Mahlzeiten.
        @c_talks
        Block A4. Die Werkstatt. Es geht um mein Radio.
        Nachts redet es ganz von allein.
        Und was sagt es?
        Dass er ein Genie ist. Ich hab den Stecker gezogen, und es sagt es immer noch. Der alte Trottel sitzt in den Leitungen.
        Das ist das Radio vom Nachbarn, Onkel.
        Das mein ich ja. Er ist bei jedem.
        @c_slice
        Das Kesselhaus. Die Bäckerei bitte. Ich hab Pause.
        Habt ihr noch Brot für die Nachtschicht?
        Ich hab Porträts. Vierzig Stück haben sie geschickt, fürs Schaufenster.
        Und Brot?
        Wenn man ihn in Scheiben schneiden könnte, Genosse, wär die ganze Stadt längst fett.
        Heb mir eins auf. Ein Brot, mein ich.
        @c_string
        Telefonzelle, Markt. Das Studentenheim. Mein Sohn wohnt im zweiten Stock.
        Ist das Paket angekommen?
        Angekommen, Vater. Offen, aber angekommen.
        Und die Wurst?
        Die Schnur haben sie mir gelassen. Diese Diebe mit Parteibuch klauen noch den Geruch, und dann wollen sie Applaus dafür.
        Koch die Schnur aus. Ich hab sie mit Knoblauch eingerieben.
        @c_teeth
        Das Altersheim. Herrn Pană, zu Hause, bitte.
        Herr Pană, unsere Bewohner haben zusammengelegt.
        Wie viel?
        Elf Goldzähne. Dafür wollen wir ein richtiges Essen für dreißig Leute. Suppe, und etwas, das eine Mutter hatte.
        ...Behalten Sie die Zähne, Schwester. Ich schicke einen Karren. Und Sie haben mich nie angerufen.
        @c_oranges
        Der Bahnhof. Das Carpați, die Küchentür.
        Waggon neun hat ein Loch.
        Und was fällt heraus?
        Orangen. Für den Export. Bis Mitternacht könnten zwei Kisten herausfallen, für eine Stange Kent.
        Lass sie sanft fallen.
        @c_nobody
        Die Reparaturgenossenschaft. Die Zelle am Markt. Er wird sagen, er heißt Niemand.
        Sind Sie Niemand?
        Wer denn sonst?
        Vier Bildröhren, für Farbfernseher. Zweitausend für alle, oder ein Getriebe.
        Was für ein Getriebe?
        Eins mit Gängen.
        @c_pump
        Die Reparaturgenossenschaft. Das Studentenheim bitte. Den Jungen mit der Brille.
        Deine Pumpe ist fertig.
        Hält sie die Luft?
        Eine Stunde. Für die Donau braucht man vierzig Minuten, wenn man nicht in der Mitte anhält, um nachzudenken.
        Nachgedacht hab ich schon.
        @c_moon
        Telefonzelle. Ein Ferngespräch nach Orșova bitte. Die Frau vom Schleusenwärter.
        Hat Ihr Mann am Sonntag Dienst?
        Bis sechs.
        Meine Schwester und der Kleine sind um fünf im Schilf. Er muss nur auf den Mond schauen.
        Den Mond hat er schon immer gemocht.
        @c_plate
        Das Lyzeum, der Zeichensaal. Das Kino Patria.
        Haben Sie noch die Walze für die Plakate?
        Was hängen Sie denn auf?
        Nichts, was ich unterschreiben könnte. Fünfzig Blatt, nachts, an jede Tür in der Mühlenstraße. Ein Bild: ein leerer Teller.
        Soll ich Platz für einen Titel lassen?
        Es braucht keinen.
        @c_mild
        Die Nachtapotheke. Die Zeitung bitte. Fräulein Rusu.
        In Ihrem Wetterbericht ist ein Fehler.
        Wo?
        Da steht "mild".
        Ich weiß, meine Liebe. Ich hab es in zwei Mänteln geschrieben.
        @c_sack
        Die Bäckerei. Pater Iustin bitte.
        Pater, ich hab einen Sack übrig.
        Mehl?
        Reife Walnüsse. Seit Dienstag sitzt er hinterm Ofen, und jetzt singt er auch noch.
        Dann geht es ihm besser. Bringen Sie ihn in der Dämmerung. Und bringen Sie ihm das Summen bei.
        @c_quinces
        Familie Ionescu. Frau Olaru bitte.
        Tanti Veta, wie lange kocht man Quitten?
        Was für Quitten, Kind?
        Quitten. Das Obst. Meine Schwiegermutter hat vier gefunden.
        Ach! ...Ach, SOLCHE. Eine Stunde, Kind. Du lieber Himmel. Eine Stunde.
        @c_chairs
        Das Kesselhaus. Pater Iustin.
        Pater, würden Sie einen Stuhl segnen?
        Was für einen Stuhl?
        Zweihundert Stück. Am Donnerstagmorgen stellen wir sie vors Komitee und setzen uns hin.
        Ich segne die Leute. Die Stühle kommen zurecht.
        @c_dignity
        Das Heim. Das Lyzeum, das Lehrerzimmer.
        Herr Lehrer, wie schreibt man "Menschenwürde"?
        Wofür denn?
        Für ein Bettlaken. Sechs, aneinandergenäht. Am Freitag tragen wir es die Mühlenstraße hinunter, das ganze Heim.
        ...Fangt weit links an. Es ist länger, als man denkt.
        @c_platform
        Der Bahnhof. Block A4 bitte, meine Frau. Ich darf dieses Telefon nicht benutzen.
        Schläft der Junge?
        Ja. Wo bist du?
        Auf dem Bahnsteig. Der Zug aus Timișoara ist leer angekommen. Auf einer Seite ist kein Glas mehr drin, und der Lokführer sitzt auf dem Trittbrett und redet nicht.
        Komm nach Hause. Komm einfach nach Hause.
        @c_loaves
        Die Bäckerei. Die Poliklinik bitte.
        Wir sollen viertausend Brote für die Garnison backen.
        Bis wann?
        Bis morgen. Die Garnison hat zweihundert Mann.
        ...Wer kommt denn dann noch?
        Das wollte ich Sie fragen.
        @c_hat
        Das Altersheim. Ein Ferngespräch nach Cluj, für Frau Aurora. Sie wird schreien. Bei Cluj schreit sie immer.
        Ilie? Sprich lauter, ich hab einen Finger im anderen Ohr!
        Hier sind sie auch auf dem Platz, Großmutter! Wegen Timișoara! Studenten, Arbeiter, alle!
        Hast du eine Mütze auf?
        Großmutter!
        Wenn du das schon machst, dann mit Mütze.
        @c_red
        Das Rathaus. Das Kreiskomitee.
        Uns ist der rote Stoff ausgegangen.
        Nehmen Sie die Reserve.
        Die Reserve ist zerschnitten. Meterweise.
        Was wollen die Leute denn mit so viel rotem Stoff?
        Gelb fehlt auch. Und Blau.
        @c_bill
        Das Carpați. Familie Văcaru bitte.
        Gnädige Frau, Ihre Rechnung steht bei elftausend Lei.
        Schicken Sie sie ans Werk.
        Das Werk hat sie zurückgeschickt.
        Dann schicken Sie sie an den Kreis.
        Der Kreis fragt, ob Sie heute Abend zahlen könnten, gnädige Frau. In bar. Er fragt alle.
        @c_eternal
        Die Zeitung. Das Lyzeum bitte. Eine Grammatikfrage.
        Wie lautet die Vergangenheit von "ewig"?
        Es gibt keine.
        Es wird eine geben müssen.
        @c_frozen
        Die Feuerwehr. Die Poliklinik.
        Wir sollen den Löschwagen füllen und auf den Platz richten.
        Brennt es auf dem Platz?
        Nicht, dass ich wüsste. Da stehen Leute.
        Und was machen Sie?
        Ich hab gemeldet, dass die Pumpe eingefroren ist. Ich sitze neben ihr und halte ihr die Hand.
        @c_gate
        Die Garnison, die Küche. Die Bäckerei.
        Könnten Sie das Brot ab jetzt ans hintere Tor liefern?
        Warum?
        Die Jungs vorne dürfen mit keinem reden. Sie schauen Ihr Mädchen an wie ein Fenster.
        Dann schicke ich sie zweimal am Tag.
        @c_bandages
        Telefonzelle, Markt. Die Nachtapotheke.
        Haben Sie Verbandszeug?
        Wie viel?
        Alles. Für Donnerstag.
        Woher wissen Sie, dass Sie sich am Donnerstag verletzen?
        Wissen wir nicht. Wir sorgen nur gern vor.
        @c_prague
        Die Zeitung. Eine Auslandsleitung, Prag, die Bruderzeitung. Schein K-204.
        Genossen! Ein paar Zeilen über eure Erfolge in diesem Monat?
        Die Regierung ist zurückgetreten.
        ...Habt ihr etwas über die Landwirtschaft?
        Die ist auch zurückgetreten.
        @c_collar
        Frau Văcaru. Ausland, Wien, den Kürschner. Einen Schein? Klinge ich wie eine Frau mit einem Schein?
        Ist mein Kragen fertig?
        Ja, gnädige Frau. Sollen wir ihn schicken?
        Um Gottes willen, nein. Behalten Sie ihn da. Ich hole ihn persönlich ab.
        @c_wolf
        Das Rathaus, Abteilung Kultur. Das Carpați.
        Was machen Sie mit den Knochen?
        Suppe.
        Und nach der Suppe?
        Noch eine Suppe. Warum?
        Der Zoo hat angerufen. Der Wolf fragt.
        @c_beard
        Das Lyzeum. Block B2, Herrn Costea bitte.
        Herr Costea, Sie haben einen weißen Bart. Wir brauchen ein Väterchen Frost für die Schulfeier.
        Was müsste ich denn tun?
        Die Geschenke verteilen.
        Welche Geschenke?
        Dafür ist der Bart da. Die Kinder schauen auf den Bart.
        @c_control
        Bukarest, die Zugüberwachung. Bahnhof Valea Rece.
        Wo ist Ihr 23:10?
        Abgefahren um 23:10.
        An welchem Tag?
        Das haben Sie mich noch nie gefragt.
        @c_yard
        Block B2. Block A4, das Flurtelefon.
        Habt ihr drüben Heizung?
        Zehn Minuten, um sieben.
        Wir um sechs. Wenn wir alle über den Hof rennen würden, hätte jeder zwanzig.
        @d_sandu1
        Block A4. Nein, verbinden Sie mich mit niemandem. Ich bin Sandus Mutter.
        Er ist vierundzwanzig. Er hat am Telefon einen Witz erzählt. Achtzehn Monate, haben sie gesagt.
        Irgendwer muss ihn gehört haben. Ich überlege dauernd, wer da in der Leitung war.
        Er mochte euch von der Vermittlung. Er sagte, ihr klingt müde.
        Tja. Guten Abend.
        @d_sandu2
        Hier Sandu, Block A4. Meinen Cousin, im Heim. Ich benehm mich.
        Ich hab einen neuen.
        Nein.
        Er handelt von einem Telefonisten.
        Sandu!
        Er hört einen Witz, und am nächsten Tag hat er ihn immer noch keinem erzählt. Das war's. Das ist der Witz.
        @d_lili1
        Block B2, zweiter Stock. Das Rathaus bitte. Ich heiße Lili. Die wissen Bescheid.
        Mein Mann ist am Kanal. Wem geb ich seine Stiefel?
        Ist er ohne Stiefel los?
        Er ist ohne alles los. Er stand in einer Telefonzelle.
        Geben Sie sie am Schalter ab. Schreiben Sie innen seinen Namen rein.
        Meinen hab ich auch reingeschrieben. Damit er weiß, von wem sie sind.
        @d_lili2
        Telefonzelle, Markt. Block B2, meine Frau. Ich bin nüchtern. Riechen Sie ruhig am Hörer.
        Lili, ich hab ein Huhn.
        Was für ein Huhn?
        Ein ganzes. Mit Kopf.
        ...Komm heim. Die Tür ist offen.
        Siehst du? Für das Huhn ist sie offen.
        @d_pana1
        Bei Pană. Hier ist seine Frau. Ich brauche keine Nummer.
        Sie haben den Keller versiegelt. Sie haben die Gläser gezählt, und dann haben sie eins gegessen.
        Ich will um nichts bitten. Um diese Zeit hat er immer aus dem Laden angerufen. Ich hab aus Gewohnheit abgehoben.
        Darf ich noch ein bisschen dranbleiben? Sie müssen nichts sagen. Sie sagen ja nie was.
        @d_pana2
        Pană, von der Alimentara. Block B2, der Flur. Es ist für Ihre Frau, nicht für Sie.
        Frau Ana? Sagen Sie Ihrem Mann, es ist ein Knochen gekommen. Mit etwas dran.
        Herr Pană, er hört Sie. Er hat uns doch verbunden.
        Dann auch ihm einen guten Abend! Sehen Sie, wie viel Zeit wir sparen?
        @d_pharm
        Telefonzelle, Markt. Die Nachtapotheke.
        Fräulein, meine Herztropfen. Wie immer.
        Die Dame, die Sie sonst bedient hat, ist nicht mehr hier.
        Wann kommt sie wieder?
        An der Tür hängt eine Personalliste. Da steht sie nicht mehr drauf.
        @d_ducks1
        Ferngespräch aus Orșova. Eine alte Frau. Die 41, die Schneiderin.
        Mihaela? Der Hund hat nicht gebellt.
        Hier ist ihre Mutter. Mihaela ist nicht da.
        Ist sie losgefahren?
        Sie ist bis zum Bahnsteig gekommen.
        ...Dann lass ich den Hund herein.
        @d_ducks2
        Mihaela Dinu, aus der Weidenstraße. Heute keine Nummer. Nur Sie.
        Sie haben neulich nachts gehustet. Ich hab von Enten gesprochen.
        Ich hab viel darüber nachgedacht. So hustet man nur für jemanden.
        Am Mantel Ihrer Frau ist das Futter gerissen. Das ganze Treppenhaus hat es gesehen. Sie soll ihn am Donnerstag bringen. Es kostet sie nichts.
        @d_ducks3
        Ausland. Hier Wien, für die 41. Für einen Anruf von draußen braucht man doch keinen Schein, oder?
        Frau Dinu? Ich soll ausrichten, die Hose ist angekommen.
        Beide Beine?
        Beide. Sie trocknet auf der Heizung. Hier ist es den ganzen Tag warm. Sie gehen dauernd hin und fassen sie an.
        @d_ducks4
        Ausland, Triest. Die 38, Ingenieur Stan. Das Fräulein sagt, sie hat nicht viele Münzen.
        Radu? Ich bin's. Hier gibt es auch einen Fluss.
        In der Nacht hat das Telefon geklingelt und dann aufgehört. Ich dachte, falsch verbunden.
        Das war ich.
        ...Ist dir warm?
        Ich hab deine Hose an. Sie ist mir zu groß.
        @d_prof1
        Das Lyzeum. Hier ist Ilie, der Hausmeister. Ich will keine Nummer.
        Die Tasche vom Professor ist noch da. Die braune, mit einer Schnalle.
        Ich hab sie aufgemacht. Einunddreißig Aufsätze, alle korrigiert. Er hat jedem die beste Note gegeben.
        Am Montag teile ich sie aus. Ich wollte nur, dass es jemand weiß.
        @d_prof2
        Das Studentenheim. Das Altersheim bitte.
        Wir haben gehört, Herr Aurel kann das Gedicht vom Professor auswendig. Das vom Schnee.
        Er kann die Hälfte.
        Wir haben die andere Hälfte. Holen Sie ihn uns ans Telefon?
        ...Einen Moment. Er will dazu aufstehen.
        @d_prof3
        Harap. Nein, heute sonst niemanden. Ich möchte Ihnen etwas widmen.
        Es ist ein sehr kurzes Gedicht. Es heißt "Der Husten".
        "Mitten in der Nacht hat sich ein Fremder erkältet, und darum bin ich noch da." Das ist alles.
        Es reimt sich nicht. Ich hoffe, Sie verzeihen mir. Sie haben sich auch nicht gereimt.
        @d_prof4
        Die Reparaturgenossenschaft. Professor Harap.
        Ihr Kuchen ist fertig.
        Rutscht das "e" noch?
        Ich hab es angehoben. Jetzt steht es ein wenig über den anderen.
        Lassen Sie es dort. Es hat viel mitgemacht.
        @d_veta1
        Die Reparaturgenossenschaft. Die 36 bitte. Ja, ich weiß. Lassen Sie es klingeln.
        Guten Abend. Ist da die Küche von Frau Olaru?
        Die Wohnung ist versiegelt. Wer spricht da?
        Niemand. Es geht um die Kohlrouladen.
        Was ist mit den Kohlrouladen?
        Wenn Sie sie schon essen, lassen Sie sie bis Donnerstag ziehen.
        @d_veta2
        Pater Iustin. Die Reparaturgenossenschaft bitte.
        Jemand stellt Gläser vor Frau Olarus Tür. Leere, ausgewaschene.
        Wie viele?
        Neunzehn, Stand heute früh.
        Wer bringt sie denn, Pater?
        Ich glaube, das, was drin war.
        @d_veta3
        Hier Veta, mein Lieber. Heute hab ich keine Nummer für dich.
        Du solltest was gegen den Husten tun. Ich hab deiner Frau ein Glas hingestellt. Honig. Es ist wirklich Honig.
        Bedank dich nicht. Auf dem Ohr bin ich taub.
        @d_nurse1
        Die Entbindungsstation. Die Poliklinik, das Personalbüro.
        Uns fehlt eine Schwester.
        Wir haben Ihnen Ersatz geschickt.
        Die ist von der Geflügelfarm.
        Das war ein Austausch.
        Jeden Abend zählt sie die Babys und fragt mich, welche legen. Gebt uns Ilinca zurück.
        @d_nurse2
        Die Poliklinik. Hier ist Schwester Ilinca. Ich will zu Ihnen, nur eine Sekunde.
        Ist Ihre Frau die mit dem hässlichen Mantel? Sie hat heute vier Stunden hier gewartet und zweimal jemanden vorgelassen.
        Ich hab sie im Buch ganz nach vorn gesetzt. Mit Tinte. Wenn einer fragt, sie stand schon immer da.
        @d_provo
        Das Inspektorat. Die Telefonzelle am Bahnhof. Ja, die kaputte.
        Wir haben einen Zettel über dich bekommen.
        Über mich? Ich gehör doch zu euch!
        Ich weiß. Da steht, du hast "Tod dem Tyrannen" gerufen. Sehr gut geschrieben.
        Das sollte ich doch rufen!
        Das steht nicht auf dem Zettel.
        @d_boy1
        Telefonzelle, Markt. Block B2 bitte. Den Namen weiß ich nicht. Die Wohnung, wo ich den Teller gespült hab.
        Ist da die Frau mit dem hässlichen Mantel?
        Wer ist da?
        Ich hab in Ihrer Küche im Stehen gegessen. Ich hab Winterschuhe gefunden.
        Ist dir warm?
        Ich stehe mitten in einer Schlange. Wärmer ist es nirgends.
        @d_boy2
        Der Milizposten. Die Garnison, den Offizier vom Dienst.
        Der Junge, den wir euch geschickt haben. Er hat sein Koppel hier vergessen.
        Das wird er nicht brauchen.
        Hat er Urlaub?
        ...Behalten Sie das Koppel, Sergeant.
        @d_orange1
        Hallo? Hier ist Ionuț. Ich will mit DIR reden.
        Ich hab die Orange gegessen. Zwei Tage hab ich gebraucht.
        Die Kerne hab ich in den Topf mit der Zwiebel gesteckt. Mama sagt, da kommt nichts.
        Wenn doch was kommt, gehört die Hälfte dir. Ich hab deinen Namen auf die Seite geschrieben.
        Ich weiß nicht, wie du heißt. Ich hab "Vermittlung" geschrieben.
        @d_orange2
        Das Altersheim. Die Alimentara bitte.
        Herr Aurel möchte wissen, was eine Orange kostet.
        Es gibt keine.
        Das weiß er. Er hat einem Kind eine versprochen, am Telefon. Er ist dieses Jahr Väterchen Frost.
        ...Sagen Sie Väterchen Frost, ich hab eine Zitrone. Wir könnten sie anmalen.
        @d_valve1
        Das Kesselhaus. Das Rathaus, Personenstand.
        Ich hab zwei Namen für Sie. Moga, Vasile. Lupu, Ion.
        Beförderung oder Todesfall?
        In der Zeitung steht Beförderung.
        Und was sagen Sie?
        Ich hab sie gewaschen. Schreiben Sie das andere.
        @d_valve2
        Die Poliklinik, Station für Verbrennungen. Das Kesselhaus bitte.
        Ihre beiden Männer sind wach.
        Gott sei Dank. Was sagen sie?
        Einer will wissen, ob ihm die Schicht abgezogen wird.
        Sagen Sie ihm, ich hab ihn selbst ausgestempelt. Um sechs, wie alle.
        @d_iustin1
        Das Altersheim. Das Pfarrhaus. Ja, ich weiß. Aber Herr Aurel besteht darauf.
        Pater?
        Der Pater ist fort. Hier ist der Abrisstrupp.
        Herr Aurel möchte beichten.
        Gute Frau, ich fahre einen Bulldozer.
        Er sagt, dann fangen Sie an. Er hört zu.
        @d_iustin2
        Das Rathaus. Pater Iustin bitte.
        Pater, der Bulldozerfahrer weigert sich.
        Hat er gesagt, warum?
        Er sagt, da drin sind vierzig alte Frauen, und eine davon ist seine Mutter.
        Sie hat ihm die Handschuhe mitgebracht. Sagen Sie ihm, sie liegen auf dem Altar.
        @d_stefan1
        Das Kesselhaus. Ich will keine Nummer. Telefoniert hat immer Munteanu.
        Sie haben ihn direkt vom Ventil geholt. Er bat sie zu warten, bis er es zuhat. Sie haben nicht gewartet.
        Sonst weiß keiner, wie man es zudreht. Seit Freitag stehen wir drum herum.
        Wenn du weißt, wer ihnen seinen Namen gegeben hat, sag ihm, es steht auf neun Bar.
        @d_stefan2
        Das Kesselhaus. Die Bäckerei bitte.
        Wir sind hier vierzig Mann und sitzen auf dem Boden. Habt ihr was?
        Von gestern.
        Von gestern ist gut. Was schulden wir euch?
        Bleibt sitzen.
        @d_tudor
        Das Lyzeum. Das Kino Patria. Die Kinder fragen wegen Samstag.
        Läuft ein Film?
        Es ist keiner da, der ihn zeigt. Der Vorführer ist weg.
        Und wer sind Sie?
        Ich putze die Sitze. Unter Reihe vier, Platz neun, lag eine Karte. Da steht: "Der Hahn ist nicht nur einer."
        ...Werfen Sie sie nicht weg.
        @d_rooster
        Das Patria. Ich brauche keine Leitung. Sind Sie allein?
        Ich hab Ihnen zwei Karten zurückgelegt. Reihe vier, Plätze neun und zehn.
        Es steht kein Datum drauf. Der Film ist noch nicht fertig.
        Er soll gut sein. Am Ende steht der ganze Saal auf.
        @d_lidia
        Die Zeitung. Hier ist Lidia Rusu. Ja. Ich bin wieder da. Die Druckerei.
        Vasile, ich hab vergessen, wo wir waren.
        Seite eins. Geht es dir gut?
        Zwei Tage lang haben sie gefragt, welche Farbe Tinte hat. Ich hab gesagt, schwarz. Ich hab gesagt, weniger schwarz.
        Ich hab dir einen Stuhl mit Lehne besorgt.
        @d_pen1
        Dobre. Bleib dran, Kollege. Kollege! Das klingt jetzt anders, nicht wahr?
        Dein erster Bericht war sehr ordentlich. "Frau Popa hält ein Huhn." Ich hab eine volle Minute gelacht.
        Schreib mir nächstes Mal über Menschen. Von den Hühnern weiß ich schon.
        @d_pen2
        Block B2, Frau Popa. Block A4... Hm. Ich mach's kurz.
        Meine Liebe, wegen der Sache, über die wir geredet haben.
        Welche Sache?
        DIE Sache. Auf dieser Leitung kann ich nicht.
        Warum nicht? Da ist doch nur der Telefonist.
        Eben.
        @d_marcu1
        Die Entbindungsstation. Die Wohnung von Doktor Marcu bitte. Ich weiß, dass sie nicht da ist.
        Ist jemand zu Hause?
        Die Nachbarin. Ich füttere die Katze.
        Wir haben heute Nacht eine Geburt und keinen, der sie macht. Sie hatte ein Heft, in der Küchenschublade.
        Da ist es. Auf der ersten Seite steht "Hab keine Angst".
        Lesen Sie mir die zweite vor.
        @d_marcu2
        Das Inspektorat. Die Miliz bitte. Es geht um einen Mann von uns.
        Unser Mann unter Doktor Marcus Fenster hat sich seit gestern nicht gemeldet.
        Er steht nicht mehr unterm Fenster, Genosse Major.
        Wo ist er dann?
        Im zweiten Stock. Sie hat ihm Tee gemacht. Er sagt, von dort sieht er sie viel besser.
        @d_minister
        Bukarest, das Ministerium. Das Werk, Direktor Văcaru. Hier ist der neue Minister.
        Văcaru, haben Sie in der Sturmnacht mit meinem Vorgänger gesprochen?
        Mit welchem Vorgänger?
        Sehr gut. Sie werden es weit bringen.
        Wie weit genau, Genosse Minister?
        @d_radio
        Block B2, Herr Costea. Die Reparaturgenossenschaft.
        Um mein Radio sitzen elf Leute.
        Ist es nicht laut genug?
        Es ist zu klein. Können Sie es größer machen?
        Stellen Sie es in einen Topf. Einen leeren. So einen haben Sie bestimmt.
        @d_egg
        Frau Popa, aus Block B2. Es geht um das Ei, das Sie nie gesehen haben.
        Das Huhn legt nicht mehr. Die Kälte. Ich hab es in den Schrank gesetzt.
        Ihre Frau war da und hat ihm was vorgesungen. Ich sag nicht, dass es geholfen hat.
        Ich sag nur, dass auf Ihrer Fußmatte etwas liegt.
        @d_socks
        Ferngespräch aus Cluj. Die Garnison bitte. Ich bin die Mutter von Soldat Dumitru.
        Er schreibt nicht mehr.
        Soldat wer, gute Frau?
        Dumitru. Größe dreiundvierzig. Ich hab ihm Socken gestrickt.
        Hier gibt es niemanden mit diesem Namen.
        Dann geben Sie sie einem mit kalten Füßen. Sie sind ja schon gestrickt.
        @d_sky
        Die Garnison. Soldat Dumitru. Meine Mutter, in Cluj. Ich hab mein Brot für den Anruf getauscht.
        Mama, ich hab es den anderen gesagt. Das mit dem Himmel.
        Und was haben sie gesagt?
        Nichts. Aber heute auf dem Schießplatz hat keiner was getroffen. Der Sergeant sagt, so schlechte Soldaten hat er noch nie gesehen.
        Ich bin so stolz auf euch alle.
        @d_florica
        Block A4. Hier ist Florica. Sie haben mich mit meiner Schwester verbunden.
        Sie durften das nicht. Das weiß ich.
        Sie lebt. Sie sitzt mit den Nachbarn unter einem Tisch. Sie haben ein Radio und einen halben Kuchen.
        Ich wollte, dass Sie das auch wissen.
        @d_veal
        Das Kreiskomitee. Das Carpați.
        Es geht um das Kalbfleisch.
        Welches Kalbfleisch?
        Richtig. Und um den Geburtstag.
        Wessen Geburtstag?
        Richtig. Sie sind eine Zierde der Gastronomie.
        """#
}
