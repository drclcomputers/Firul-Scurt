// Copyright (c) 2026 @drclcomputers. All rights reserved.
//
// This work is licensed under the terms of the MIT license.
// For a copy, see <https://opensource.org/licenses/MIT>.

/// Romanian. Sections, in any order: &ui (interface, same order as Loc.english), &dir (name|TAG for each line),
/// %1-%14 (newspaper and briefing of each night), @call (what the caller asks, then each line, then newspaper reports),
/// #event (title if it has one, each paragraph, then "choice | result"). One text per line. Straight quotes are converted.
enum LangRO {
    static let text = #"""
        &ui
        Tură nouă
        Continuă
        Ieșire
        Operator de noapte la centrală. Valea Rece, România, 1989.
        Înapoi la lucru
        Sunet: pornit
        Sunet: oprit
        Linii de ecran: da
        Linii de ecran: nu
        Părăsește tura
        LINIE ÎN AȘTEPTARE
        Progresul se salvează la începutul fiecărei nopți.
        Oameni ai muncii din județ, uniți-vă!  50 bani
        (Pagina e albă. În toate cele patru mii de exemplare.)
        Brutarul a pus-o în vitrină.
        MAREA ADUNARE DIN BUCUREȘTI DOVEDEȘTE UNITATEA; ENTUZIASMUL ÎNTRERUPE TRANSMISIA
        În piață s-a auzit un zgomot. Conducătorul a ridicat mâna. Zgomotul n-a înțeles mâna. A urmat muzică patriotică.
        VREMEA|Neobișnuit de blând pentru decembrie. Cetățenii ar putea dori să iasă din casă.
        LA TELEVIZOR ASTĂ-SEARĂ
        20:00  Telejurnal.  20:20  Vești bune.
        Cântece și dansuri despre oțel.
        Conducătorul vizitează o fermă de găini.
        Ferma de găini îi mulțumește Conducătorului.
        Film artistic. Lipsește sfârșitul.
        Mira, la lumina lumânării.
        22:00  Încheierea programului. Stingeți becul.
        click
        UNITATE
        UNITATE?
        FOTOGRAFIE
        INDISPONIBILĂ
        MAIORUL DOBRE
        Telefonul negru.
        ÎN NOAPTEA ASTA
        DIRECTIVA Nr. %@
        APROBAT
        click pentru a continua
        click pentru a începe tura
        RAPORT DE TURĂ
        Dosarul tău: %@
        Portofel: %@ lei, %@ Kent
        Mai departe
        subțire
        câteva pagini
        gros
        la Maior
        bine
        obosită
        slăbită
        în pericol
        "E a patra discuție a noastră", zice Maiorul și închide dosarul. De acum trebuie legat cu sfoară. "Nu-mi place să mă repet. Luați-i șireturile."
        Te aduc acasă în zori. Un ochi ți s-a închis. Mâinile nu se opresc din tremurat, și mâine vor trebui să bage fișe în găuri. Ana te spală pe față și nu întreabă nimic, foarte tare.
        S-a făcut o contribuție de %@ lei la fondul pentru ordinea publică. Chitanță n-ai primit.
        La patru dimineața se plictisește de tine. "Du-te acasă, operatorule", zice. "Vorbești bine. O să te ajungă din urmă."
        La ușă îți spune: "Altă discuție n-o să mai fie. Doar încă una."
        Dosarul se întoarce în sertar. Sertarul rămâne puțin deschis.
        ACASĂ
        noaptea %@ din 14
        Portofel
        %@ pachete
        Ana e %@
        Mâncare
        Căldură
        Doctorii pentru Ana
        Chirie, bloc B2
        Rămân
        Vinde 1 pachet de Kent (+25)
        Culcă-te
        Chiria neplătită intră la dosar.
        Ana are nevoie de medicamente.
        Ana va răbda de foame.
        La noapte va fi frig.
        Pe scări, lumea tace când treci tu. Nimeni nu-i mai ține Anei rând la coadă.
        Iar a lăsat cineva cartofi la ușă. Fără bilet.
        Totul e plătit. N-a bătut nimeni la ușă.
        Ana îți ține o lingură rece pe ochi. "Măcar te-au lăsat să stai jos?" zice.
        Ana nu s-a dat jos din pat azi. Zice că tavanul e destul de interesant, după ce-l cunoști mai bine.
        Anei îi sunt mâinile reci și le ascunde, ca să nu observi.
        Ana zice bună seara cum o spui tu la serviciu, și râde singură.
        Ana a adormit pe scaun, cu cartela drept semn de carte.
        Ana îți pune mâna pe burta ei. "Așteaptă", zice. Așteptați amândoi.
        Ana i-a cântat iar caloriferului.
        Ana întreabă dacă a sunat cineva simpatic în noaptea asta.
        Ana a învățat să tricoteze de la doamna Popa. Încă nu e limpede ce va fi.
        Ana zice că are sughiț cel mic. Asculți. Așa e.
        Ana a mutat pătuțul lângă sobă, apoi mai departe, apoi la loc.
        Ai trimis %@ bilete pe țeava aia. Pentru tine erau numere. La coada la pâine, acum că este pâine, le înveți numele.
        CE S-A ALES DE EI
        Emil Harap s-a întors în ianuarie, fără ochelari. A întrebat de cele treizeci și una de compuneri.
        Emil Harap a publicat poezia despre zăpadă. Criticii au găsit-o foarte ascultătoare.
        Mihaela și Radu au fost eliberați în luni diferite, din orașe diferite. Niciunul n-are telefon.
        Mihaela a deschis o croitorie la Linz. În vitrină e o pereche de pantaloni care nu e de vânzare.
        Mihaela și Radu locuiesc la Linz. Au un băiat care n-are voie să înoate.
        Gogu Pană n-a mai vândut carne niciodată. Vinde telefoane.
        Gogu Pană a deschis prima măcelărie particulară din județ. Îți dă ceafă și nu trece niciodată pe caiet.
        Numele doctoriței Marcu era pe al doisprezecelea certificat. Scria pneumonie.
        Doctorița Marcu merge tot cu bicicleta la spital. Fata din patul nouă îi e asistentă.
        Tanti Veta nu s-a mai întors. Nouăsprezece familii au pe raft un borcan cu dulceață de gutui, nedesfăcut.
        Tanti Veta n-are nicio soră. De ziua ei au fost nouăsprezece musafiri, și nimeni n-a explicat de ce.
        Mama soldatului Dumitru pune și acum două perechi de șosete pe calorifer.
        Soldatul Dumitru și-a primit casca înapoi, spălată.
        Cinematograful Patria s-a redeschis în primăvară. Nimeni n-a știut să umble la aparat.
        Bulevardul n-a fost terminat niciodată. Se oprește în locul unde era biserica.
        Ionuț lucrează la telefoane. Zice că din cauza unui bătrân cu voce groasă și a unei portocale.
        Copilul a primit numele %@ și vorbește tot timpul.
        %@ legături făcute.  %@ bilete trimise.  %@ degeaba.  %@ tușituri.
        Opt finaluri. Ăsta a fost unul. Click pentru a reveni la titlu.
        Linia %@ s-a săturat de așteptat.
        Ai refuzat linia %@.
        Ai întrerupt linia %@.
        S-a luat curentul. Becurile merg pe baterii.
        S-a terminat și ultima convorbire. Ora șase.
        Linie greșită: %@.
        %@, %@: "Ați greșit numărul, colega."
        Refuzat: %@.
        Pe linia %@ nu sună nimeni.
        Întâi fișa roșie. Ea răspunde la apel.
        Bilet trimis: %@.
        Bilet trimis. Speri că era replica bună.
        (nu ascultai)
        (refuzat)
        (linia amuțește)
        (Tușești.)
        ...Mă rog. E târziu. Noapte bună.
        ...Cum ziceam, o iarnă frumoasă. Noapte bună.
        ...Dă ciorba în foc. Noapte bună.
        Parola? De când avem parolă?
        Parola e... PIETRIȘ? Era o piatră.
        Și parola, da, o știam. GRANAT.
        N-am voie să spun parola, nu?
        Parola e GRANIT.
        GRANIT. E bine așa?
        Mi-au spus să zic GRANIT.
        fără parolă
        fără autorizație valabilă
        linia 52 e închisă
        restricție de noapte
        Defăimare
        Speculă
        Fugă
        Tipărituri
        Cuvinte cod
        Adunare
        Zvonuri
        Ordin
        UNUL MAI PUȚIN | Un abonat de pe linia %@ a fost chemat să discute despre felul său de a vorbi. Linia e liberă pentru un nou abonat.
        EFICIENȚĂ REGRETABILĂ | O persoană de la numărul %@ a fost întrebată două zile despre nimic anume, apoi i s-a mulțumit pentru răbdare.
        Tarif de noapte
        Convorbiri legate: %@
        Refuzate după regulament: %@
        Numere greșite: %@
        Pierdute, tăiate sau refuzate: %@
        Denunțuri acceptate: %@. Județul vă mulțumește
        Denunțuri fără nicio vină în ele: %@
        Legătură împotriva ordinului. Linia %@ cu %@: %@
        Linia %@: %@. Noi am auzit. Biletul tău n-a mai venit
        Normă: 1. Predate: %@
        Tarif de noapte. N-a semnat nimeni
        Bilete trimise: 0. Nu mai e cine să le primească
        De plată
        Trimite bilet (R)
        Tușește (C)
        Semnează raportul
        06:00. S-a terminat tura.
        Spațiu: mai repede    Esc: pauză
        RAPID >>
        Dosar: %@
        STRICAT
        CU CINE?
        SUNĂ
        GREȘIT
        VORBESC
        GATA
        LIBER
        ASCULTĂ
        tasta %@
        DENUNȚAT
        Pune-ți căștile.
        ABONAȚI
        DIRECTIVE
        Centrala
        AUTORIZAȚII PT. 55:
        CUVINTE COD:  dulceață de gutui,  nuci coapte
        ÎNCĂ ÎN VIGOARE, DE RAPORTAT:
        insulte la adresa Partidului sau a Conducătorului
        vânzare sau troc pe sub mână
        planuri de trecere a frontierei
        mașini de scris, manifeste
        cuvintele cod de mai sus
        greve, adunări
        rostirea numelui Timișoara
        Vor un număr. Trage fișa ALBĂ a perechii %@ până la mufa aceea.
        Becul verde: au închis. Apasă pe o fișă de pe panou ca să eliberezi perechea.
        S-a aprins un bec. Ia o fișă ROȘIE și pune-o în mufa aceea ca să răspunzi.
        Ăsta vrea să vorbească doar cu tine. Lasă-l.
        S-a făcut legătura. Dacă se aprinde alt bec, folosește altă pereche. Numărul e rândul și coloana: 25 e rândul 2, mufa 5.
        Ai auzit o insultă? Apasă pe cuvinte în transcriere, apoi "Trimite bilet". Sau nu. Apasă ASCULTĂ sub o pereche ca să schimbi convorbirea.
        Ca să refuzi un apel, scoate fișa roșie și dă-i drumul. Lista de autorizații e la DIRECTIVE.
        Acele sunt deasupra comutatoarelor ASCULTĂ. În roșu: mai e cineva pe fir.
        Maiorul vrea un bilet până dimineață. Merge orice linie. Nu verifică până mâine.
        Miezul nopții. De acum, liniile 30 și 40 ajung doar la 11-18 și la 58.
        Cine e Cocoșul? Caută cerneală mov, greșeli de scriere, muncă de noapte.
        OFICIAL
        SERVICIU
        PARTICUL.
        ORAȘ
        INTERURB.
        A doua zi
        Două zile mai târziu
        Trei zile mai târziu
        Patru zile mai târziu
        Continuă - %@% parcurs
        Finaluri: %@/%@
        FINALURI
        Încă nedescoperit
        Click oriunde ca să te întorci.
        Cineva te așteaptă acasă, la frig. Uită de ea.
        Maiorul nu se supără la nesfârșit. Vezi ce face a patra oară.
        Un stilou bun, primit cadou, se plătește mai târziu.
        În ultima noapte, cere ceva de citit.
        Puține note, mulți prieteni. Iar un anumit ordin nu ajunge niciodată.
        În zori, fă exact ce ți se spune.
        Lângă scaunul tău e o manetă. Te-ai întrebat la ce folosește?
        Nu ieși în față. Nici în bine, nici în rău. Doar rezistă.
        Voci: complet
        Voci: câteva silabe
        Voci: deloc
        S-au ars becurile de pe rândul %@. Urmărește plăcuța care tremură.
        A schimbat cineva becurile de pe rândul %@.
        S-au încurcat liniile. O vreme auzi și frânturi din celelalte convorbiri.
        S-a oprit căldura și panoul a prins gheață. Șterge-l cu mouse-ul.
        &dir
        Comitetul Județean|COMITET
        Primăria|PRIMĂRIA
        Postul de Miliție|MILIȚIA
        Inspectoratul|INSPECT.
        Policlinica|POLICLIN.
        Maternitatea|MATERNIT.
        Pompierii|POMPIERI
        Gara|GARA
        Combinat: Director|DIRECTOR
        Combinat: Cazane|CAZANE
        Tipografia|TIPOGRAF.
        Ziarul|ZIARUL
        Liceul nr. 2|LICEUL
        Brutăria|BRUTĂRIA
        Alimentara nr. 5|ALIMENT.
        Rest. Carpați|CARPAȚI
        Harap, Emil|HARAP
        Marcu, Stela, dr.|DR.MARCU
        Văcaru, reședință|VĂCARU
        Pană, acasă|PANĂ
        Pr. Iustin|PR.IUSTIN
        Olaru, Veta|VETA
        Fam. Ionescu|IONESCU
        Stan, Radu, ing.|R. STAN
        Dinu, croitoreasă|CROITOR.
        Bloc A4, hol|BLOC A4
        Bloc B2, hol|BLOC B2
        Căminul studențesc|CĂMIN
        Azilul de bătrâni|AZILUL
        Coop. Reparații|REPARAȚII
        Cinema Patria|CINEMA
        Garnizoana|GARNIZ.
        București|BUCUREȘTI
        Timișoara|TIMIȘOARA
        Cluj|CLUJ
        Orșova|ORȘOVA
        INTERNAȚIONAL|INTERNAȚ.
        Public, gară|PUB.GARĂ
        Public, piață|PUB.PIAȚĂ
        Farmacia de noapte|FARMACIA
        %1
        Luni, 20 noiembrie 1989
        CONGRESUL S-A DESCHIS ÎNTR-O ATMOSFERĂ DE VIBRANT ENTUZIASM
        Delegații au aplaudat patruzeci și unu de minute. Aplauzele au fost apoi suspendate ca să poată fi rostit cuvântul de deschidere, care a fost aplaudat.
        ANGAJĂM OPERATOR DE NOAPTE|Centrala Telefonică nr. 3, Valea Rece. Dicție clară, mână sigură, dosar sănătos. Încăpere încălzită.
        Tu ești noul operator de noapte. Eu sunt maiorul Dobre. Din cauza mea e clădirea încălzită.
        În noaptea asta doar faci legături. Răspunzi, asculți pe cine vor, îi legi. Poate și un copil. Ultimul a avut unsprezece ani să învețe, și uită-te la el.
        Nu poți să-i asculți pe toți deodată. Nimeni nu poate. Alege apelurile care contează. Iar dacă vrei vreodată să raportezi ceva, trimite-mi o mică înștiințare. Ai buton pentru asta: Trimite bilet.
        Mâine sau poimâine o să te rog ceva mărunt. Noapte bună.
        Leagă fiecare abonat cu linia cerută. Politicos. Fără conversație.
        %2
        Miercuri, 22 noiembrie 1989
        RECOLTA DOBOARĂ TOATE RECORDURILE, INCLUSIV RECORDUL DOBORÂT ANUL TRECUT
        S-au strâns șaizeci de milioane de tone de cereale. Cetățenilor care n-au observat pâinea li se amintește că pâinea e o formă de nerăbdare.
        DESPRE UMOR|Există un umor sănătos, care unește, și un umor dușmănos, care se spune la telefon. Al doilea are un public la care nu se așteaptă.
        Dobre. Te-ai descurcat bine. Nimeni nu s-a plâns, sau n-a fost lăsat nimeni să sune ca să se plângă.
        Uite și lucrul mărunt. Apeși pe comutatorul de sub fir și asculți. Dacă cineva insultă Partidul sau pe Conducător, bifezi cuvintele și-mi trimiți biletul.
        Bifează cuvintele care trebuie. Nu-mi place să stric benzina.
        DEFĂIMARE: insultele la adresa Partidului, a conducerii sau a realizărilor sale se raportează.
        %3
        Vineri, 24 noiembrie 1989
        CONDUCĂTORUL, REALES ÎN UNANIMITATE. RENUMĂRAREA CONFIRMĂ: MAI MULT DECÂT ÎN UNANIMITATE
        Sala s-a ridicat în picioare de șaizeci și șapte de ori. Doi delegați se refac după genunchi.
        ALIMENTAȚIA RAȚIONALĂ|Oamenii de știință confirmă că adultul are nevoie de mai puține calorii decât își închipuie. Foamea e adesea sete. Setea e adesea obișnuință.
        Dispare carnea din magazine. Carnea nu merge singură. O scoate cineva prin spate.
        Oricine vinde ce nu e al lui, pe lei, pe Kent sau pe un serviciu: îi vreau vocea.
        Ai nevastă însărcinată, nu? Ei i s-ar cuveni carnea aia, dacă stai să te gândești.
        SPECULĂ: vânzarea sau trocul de mărfuri în afara magazinelor se raportează.
        %4
        Marți, 28 noiembrie 1989
        ȚĂRILE VECINE SE CONFRUNTĂ CU VREMEA
        Unele evenimente de la Berlin și Praga au caracter sezonier. Clima noastră e stabilă și așa va rămâne.
        AUTORIZAȚII|Convorbirile internaționale necesită autorizație. Autorizațiile se eliberează la biroul de autorizații, posesorilor de autorizație de intrare în biroul de autorizații.
        Liniile externe. De azi nimeni nu mai primește 55 fără o autorizație de pe lista ta. Dacă numărul nu e pe listă, scoți fișa.
        Și Dunărea. În fiecare iarnă, niște idioți cred că e mai îngustă decât este. Dacă auzi pe cineva că vrea să treacă, vreau să aud și eu.
        Oamenii mei vor mai intra pe fir cu tine, să-ți țină de urât. N-o să-ți dai seama.
        LINIA EXTERNĂ (55): doar cu autorizație de pe lista de azi.  FUGĂ: planurile de trecere a frontierei se raportează.
        %5
        Vineri, 1 decembrie 1989
        ECONOMII RECORD LA ENERGIE ELECTRICĂ, GRAȚIE ÎNTUNERICULUI
        Pentru confortul populației, în această seară vor avea loc întreruperi programate. Becurile de peste 40 de wați se predau.
        ANUNȚ C.F.R.|Telefonul public din gară (56) este defect până la 15 decembrie și nu poate fi folosit de nimeni.
        Cineva bate la mașină porcării și le lasă la coada la pâine. Orice mașină de scris din județ e înregistrată la noi. Avem mostre. Avem un sertar plin cu litera "e".
        Deci: mașini de scris nedeclarate, manifeste, indigo. Trimite-mi cuvintele.
        Diseară se ia lumina. Se ia la toată lumea. Tu lucrezi mai departe. Becurile de apel merg pe baterii.
        TIPĂRITURI: mașinile de scris nedeclarate și manifestele se raportează.
        %6
        Luni, 4 decembrie 1989
        OAMENII MUNCII S-AU OFERIT SPONTAN SĂ LUCREZE DUMINICA
        Oferta a fost acceptată înainte de a fi făcută. Pe pod va fi dezvelită o lozincă nouă: VIITORUL ESTE LUMINOS.
        REȚETA SĂPTĂMÂNII|Tort festiv fără ouă, unt, zahăr și făină. Se ia o farfurie curată.
        Am prins un băiat lângă Orșova. A treia zi era foarte vorbăreț. Folosesc cuvinte de bucătărie.
        "Dulceață de gutui", la borcan. "Nuci coapte", la sac. Fiecare e un dezertor sau un fugar, dat din cămară în cămară.
        Dacă auzi cuvintele astea, nu e vorba de desert.
        CUVINTE COD: "dulceață de gutui" și "nuci coapte" înseamnă fugari. Raportează-l pe cel care le rostește.
        %7
        Miercuri, 6 decembrie 1989
        MOȘ GERILĂ, CONFIRMAT PENTRU 30 DECEMBRIE
        Zvonurile despre un personaj mai timpuriu, cu barbă, legat de data de 6 decembrie sunt neîntemeiate. Ghetele lăsate la ușă vor fi ridicate.
        MAI PUȚINI DUȘMANI CA ORICÂND|Județul a rugat fiecare instituție să ajute la păstrarea ritmului în care scade numărul lor.
        A venit contabilitatea la mine. Centrala e în urmă. Alte centrale găsesc doi, trei pe săptămână.
        Așa că azi avem normă. Un nume până dimineață. Cel puțin unul.
        Dacă nimeni nu zice nimic rău, înseamnă că cineva a zis ceva ce n-ai înțeles tu. Gândește-te.
        NORMA DE AZI: trebuie trimis cel puțin 1 bilet.
        %8
        Sâmbătă, 9 decembrie 1989
        CETĂȚENILOR LI SE MULȚUMEȘTE CĂ SE CULCĂ DEVREME
        Un popor odihnit e un popor liniștit. S-a dovedit că discuțiile particulare după miezul nopții provoacă oboseală.
        TELEFOANE|Telefonul public din gară rămâne defect. Persoanele care susțin că sună de acolo se înșală.
        Restricție pe fire. După miezul nopții, liniile particulare, treizecile și patruzecile, ajung la liniile oficiale și la farmacie. La nimeni altcineva.
        Fără excepții pentru dragoste, șah sau insomnie. Te uiți la ceas înainte să bagi vreo fișă.
        Ce face Ana? Șapte luni? Opt? A mea a născut ușor. E drept că pe atunci era căldură.
        RESTRICȚIE: după 00:00, liniile 31-48 se leagă doar cu 11-18 sau cu farmacia (58).
        %9
        Marți, 12 decembrie 1989
        ORĂTĂNII OSTILE
        În mai multe case ale scării s-au găsit manifeste cu un cocoș desenat copilărește. Populația le-a predat cu dezgust, unii chiar de două ori.
        COMBINATUL SE DEPĂȘEȘTE PE SINE|Combinatul Chimic anunță 116%. Cazanul numărul doi a fost eliberat pentru alte sarcini.
        I se spune Cocoșul. Probabil te-a sunat și pe tine. Pe tine te sună toți.
        Până dimineață vreau un nume. Asculți pe toată lumea. Cerneală mov, scris prost, ce găsești. Îmi spui la sfârșitul turei.
        Și se vorbește la Combinat despre un stat jos. Adunări de orice fel: le vreau.
        ADUNARE: grevele și adunările se raportează.  Află cine este COCOȘUL.
        %10
        Joi, 14 decembrie 1989
        NINGE CONFORM PLANULUI
        Patru trenuri se odihnesc între stații. Călătorii relatează despre o atmosferă caldă.
        CONTROL LA CENTRALĂ|La panoul Centralei nr. 3 s-au găsit însemnări neautorizate cu creionul, care au fost curățate cu mare grijă.
        Zăpada trage firele la pământ. O să auzi jumătate. Raportează jumătatea pe care o auzi.
        Inspectorul meu zice că ai scris nume pe panou. Cu creionul. Ți le-am șters noi. Orașul tău ar trebui să-l știi pe de rost.
        Eu îl știu.
        FURTUNĂ: liniile sunt proaste și se pierd cuvinte. Asta nu e o scuză.
        %11
        Duminică, 17 decembrie 1989
        LA TIMIȘOARA NU S-A ÎNTÂMPLAT NIMIC
        Cetățenii care au întrebat ce nu s-a întâmplat acolo sunt informați că nu se întâmplă pentru a doua zi la rând.
        SPORT|Toate meciurile din vestul țării se amână din motive tehnice. Se amână și liniile de tramvai.
        Pe scurt. Linia 52. Nu iese nimeni, nu intră nimeni. Dacă sună Timișoara, scoți fișa, și ai auzit vântul.
        Cine zice cuvântul cu voce tare ajunge pe bilet. Nu-mi pasă că e profesor de geografie.
        Nu mă întreba nimic în noaptea asta.
        LINIA 52 E ÎNCHISĂ: refuză orice apel dinspre sau către Timișoara. Raportează pe oricine rostește numele orașului.
        %12
        Marți, 19 decembrie 1989
        HULIGANI
        O mână de huligani plătiți în valută a fost condamnată de întregul popor, căruia i se va spune la o dată ulterioară de către cine.
        POMI DE IARNĂ|Brazii pentru Anul Nou nu pot fi transportați în grupuri mai mari de trei persoane.
        În noaptea asta o să stea un om pe scaunul de lângă tine. Nu se va prezenta.
        E acolo pentru protecția ta. Dacă ai făcut cumva tuse, vezi să-ți treacă până vine.
        Linia 52 rămâne închisă. Restul rămâne interzis.
        UN INSPECTOR STĂ LÂNGĂ TINE. În noaptea asta nu poți tuși. O fișă tot poți scoate.
        %13
        Miercuri, 20 decembrie 1989
        STAREA DE NECESITATE, PRIMITĂ CU BUCURIE
        Grupurile mai mari de cinci persoane se dizolvă. Familiile de șase sunt rugate să judece singure.
        DIN PARTEA REDACȚIEI|Ziarul nostru nu are nimic de adăugat. Ziarul nostru ar dori să se observe că nu are nimic de adăugat.
        Parola de azi e GRANIT. Dacă n-au parola, n-au telefon. Nu mă interesează cine arde.
        Douăzeci și cinci de ani am... nu. Lasă.
        Ai observat că pe mine nu m-a sunat nimeni de la București azi? Pe tine te-au sunat?
        PAROLĂ: legi doar pe cine spune GRANIT. Pe toți ceilalți îi refuzi.
        %14
        Joi, 21 decembrie 1989
        -
        -
        -|-
        Ai auzit adunarea. Au auzit-o toți. Transmisia a mers cu patru secunde mai mult decât trebuia.
        Bilete nu mai sunt în noaptea asta. Băieții de la celălalt capăt al țevii s-au dus acasă să se schimbe.
        Tu leagă pe cine-ți spun eu, operatorule. În noaptea asta, ce trece prin panoul ăla e singurul lucru adevărat.
        Nu mai sunt directive.
        @n1_docs
        Bună seara, Centrala. Policlinica aici. Numărul 58, vă rog.
        Farmacia de noapte? Suntem de la Policlinică. Aveți aspirină?
        Avem un afiș despre aspirină.
        Și aspirina?
        Pe afiș scrie că se găsește din belșug.
        ...Trimit pe cineva să se uite la afiș.
        @n1_nelu
        Hei, voce nouă! Nelu, din tura de zi. Nu, nu mă lega cu nimeni. Pe tine te sun.
        Verific doar să nu te fi băgat singur în priză. Cum e scaunul? Eu l-am încălzit unsprezece ani.
        Ascultă. Fișa roșie răspunde, fișa albă leagă. Când se aprinde becul verde, le scoți.
        Și a treia chestie: pe panoul ăsta nu e nimeni plicticos. Nu după zece seara.
        Pup-o pe Ana din partea mea. Decembrie, nu? Să pui bani deoparte. Noapte bună, colega.
        @n1_veta
        Alo, maică? Tanti Veta sunt, din strada Morii. O vreau pe soră-mea, la 46.
        Lenuțo, tu ești?
        Aici e cooperativa de reparații, doamnă. Reparăm radiouri.
        Ți s-a îngroșat glasul. Mănânci?
        Doamnă, aici e numărul patruzeci și șase.
        Atunci zic repede. La sarmale: orez două sute, și le lași să stea până joi.
        ...Până joi. Mulțumesc, doamnă.
        @n1_vac
        Directorul Văcaru, de la Combinat. Acasă la mine. 33, dacă nu ți-a spus nimeni cine sunt.
        Scoate vinul. Delegației i-au plăcut cifrele.
        Care cifre?
        Alea pe care le-am dat eu. O sută doisprezece la sută.
        Din ce, dragă?
        Din plan! Nimeni nu întreabă din ce. Avem șuncă?
        Șuncă avem mereu, Costică. Asta mă îngrijorează.
        @n1_prof
        Emil Harap, profesor la liceu. Îmi dați, vă rog, 25? Ar trebui să mai fie îngrijitorul acolo.
        Nea Ilie, mi-am uitat servieta în cancelarie. Maro, cu o cataramă.
        E aici, dom' profesor. Grea cât o gâscă. Ce țineți în ea?
        Teme. Treizeci și una de compuneri: "De ce îmi iubesc fabrica".
        Vreuna bună?
        O fată a scris că o iubește pentru că din ea se întoarce tatăl ei acasă. I-am pus zece.
        @n1_ana
        Eu sunt. Nu te supăra, sunt pe hol, la telefonul blocului.
        Voiam doar să aud cum spui. "Centrala, bună seara." Mai zi o dată.
        Parcă ești un om cu birou cald. A dat din picioare când am format numărul.
        Caloriferele-s iar reci. Mi-am pus paltonul tău, ăla urât. E cel mai cald lucru pe care-l ai.
        Să vii acasă întreg. Îți păstrez jumătate din pâine.
        @n2_mil
        Postul de Miliție. Sergent Bâcu. Dă-mi restaurantul, Carpațiul.
        E liberă masa de lângă sobă?
        Pentru dumneavoastră, tov sergent, e liberă și soba.
        Și șnițelul?
        Șnițelul e o chestiune de definiție.
        E din carne?
        A stat pe lângă carne, tovarășe sergent.
        @n2_joke
        Alo, Sandu, din blocul A4. Dă-mi căminul studențesc, am un văr acolo.
        O știi pe-aia nouă? Intră unu' în magazin. "N-aveți carne?"
        "Nu, noi n-avem pește. Magazinul care n-are carne e vizavi."
        O știai!
        O știe toată lumea. Mie mi-a spus-o vânzătorul.
        Atunci uite una pe care n-o știu. De ce nu merge Conducătorul la mare? Că vine marea și nu se ridică în picioare pentru el.
        Sandule, pentru Dumnezeu, ăsta e telefon.
        CORECTAT VĂRUL STUDENTULUI | Alexandru S., 24 de ani, din blocul A4, a fost invitat să reflecteze la diferența dintre umor și ostilitate. Va reflecta optsprezece luni.
        @n2_prof
        Bună seara, Harap. Cinematograful Patria, vă rog, cabina de proiecție.
        Tudor! Ce dai vineri?
        Ce-am dat și vinerea trecută. Ăla cu tractorul.
        Tot se mărită fata cu tractoristul?
        Am tăiat rola aia. Acum doar se uită la el unsprezece minute. Lumea plânge.
        Ești ultimul artist din orașul ăsta. Același șah, aceeași seară?
        Adu-ți becul tău.
        @n2_boiler
        Ștefan Munteanu, secția cazane, de la Combinat. Îl vreau pe Director. La birou, nu acasă, acolo se ascunde.
        Tovarășe Director, supapa șase se ține cu sârmă. Am scris de trei ori.
        Atunci nu mai scrie, Munteanule. Și hârtia e resursă planificată.
        Dacă pleacă, pleacă cu nouă oameni lângă ea.
        Nu pleacă până nu se termină Congresul. E dispoziție.
        Pentru mine sau pentru supapă?
        Noapte bună, Munteanule.
        @n2_drunk
        Telefon public, din piață. Dă-mi și mie... blocul B2. Telefonul de pe hol. Nevastă-mea stă la doi.
        Lili? Lili, să-mi deschizi când vin. Stau la coadă de la prânz.
        Stai la cârciumă de la prânz.
        Cârciuma ERA coada! De cinșpe ani muncesc pentru bandiții ăștia, și cizmarul ăla nu-i în stare să-mi dea un pui!
        Închide telefonul. Închide acum.
        Un cizmar, Lili! Ne conduc un cizmar și nevastă-sa, chimista care nu știe să scrie apă!
        CHIULANGIU DEMASCAT | Un locatar din blocul B2, care a defăimat conducerea de la un telefon public, va contribui de acum la Canalul Dunăre. Se spune că vecinii sunt ușurați. Așa li s-a spus și lor.
        @n2_veta
        Veta, maică, din strada Morii. Pe soră-mea, te rog. Aia cu glasul gros. De la reparații.
        Lenuțo? Am încercat cu orez două sute.
        Și cum a fost, doamnă?
        Prea sărat. Două sarmale s-au desfăcut în oală.
        Îmi pare rău să aud. Celelalte?
        Celelalte au ținut. Să le spui la ai noștri.
        @n3_pana
        Alimentara cinci, Pană la telefon. Carpațiul, te rog. Bucătăria.
        Zi-i lu' șefu' că a venit marfa. Copite și ciocuri.
        Numai copite și ciocuri?
        Pe bon, numai copite și ciocuri.
        Și pe lângă bon?
        Pe lângă bon, două pulpe de porc și-o ceafă. Patruzeci kilu', sau Kent. Prin spate, până-n cinci.
        Ești un patriot, Gogule.
        AFARĂ CU SPECULANȚII DIN MAGAZINELE NOASTRE! | Gh. Pană, gestionar, a ascuns de oamenii muncii două pulpe de porc și o ceafă. Magazinul se redeschide sub conducere cinstită de îndată ce va avea ce vinde.
        @n3_coffee
        Farmacia de noapte. Domnul Pană, vă rog, acasă. Nu, nu la magazin. Acasă.
        Domnu' Pană, doamna aia cu inima întreabă dacă ați găsit cafea adevărată.
        Cafea adevărată? Domnișoară, în țara asta e doar nechezol, și-i mulțumim.
        Ar plăti cu picăturile de inimă. Alea elvețiene.
        ...Două sute de grame. Înfășoară picăturile în ziar. În prima pagină, ca să nu se uite nimeni.
        SCANDALUL "INIMII" DE LA FARMACIE | Picături elvețiene au fost date la schimb pe cafea. Farmacista a fost eliberată din funcție. Cafeaua a fost confiscată și se cercetează, ceașcă cu ceașcă.
        @n3_lidia
        Ziarul, redacția de noapte. Lidia Rusu. Tipografia, repede, vă rog, avem o problemă pe prima pagină.
        Oprește mașina! Rândul trei. Scrie: "Conducătorul a fost reales cu unanimitate de VOTURI".
        Păi și nu-i bine? Unanimitate.
        Tu ai cules "VAIETURI".
        Maica Domnului. Câte s-au tras?
        Spune-mi că știi să numeri până la zero, Vasile.
        Zero. Chiar acum ard zero din ele.
        @n3_marcu
        Doctorița Marcu, de acasă. Maternitatea, vă rog, cât mai repede.
        Fata din patul nouă. Mai stă milițianul la ușă?
        Doarme, doamna doctor.
        Atunci scrie că a căzut pe scări. Scrie acum. Cu cerneală.
        Are nouăsprezece ani, doamna doctor. Întruna întreabă dacă o duc la închisoare.
        A căzut pe scări, soră. Eram acolo. Semnez eu că eram acolo.
        @n3_kid
        Alo? Aici e telefonul? Eu sunt Ionuț, am șase ani. Îl vreau pe tataie. Stă la azilul de bătrâni.
        Tataie, ai avut dinți azi?
        Azi i-am avut, da. A fost supă.
        Mama zice că nu poți să vii de Crăciun, că s-a anulat.
        Nu s-a anulat, puiule. Doar că... îi zice altfel.
        Cum îi zice?
        Marți.
        @n3_love
        Radu Stan. Sunt inginer la Combinat. Croitoreasa, vă rog, Mihaela Dinu. E vorba de, ă, pantaloni.
        E vorba de pantaloni.
        Radule, toată lumea știe că nu e vorba de pantaloni.
        Atunci mărită-te cu mine și nu mai comand. Am nouă perechi.
        Și unde stăm? La maică-ta, după perdea?
        Undeva lângă o apă.
        ...Nu spune din astea. Vino duminică. Adu pantalonii.
        @n4_perm1
        Ziarul, redacția de noapte. O linie internațională, la Sofia, la ziarul-frate. Autorizația K-219.
        Tovarășă din Sofia! Felicitări pentru recoltă!
        Felicitări pentru recolta VOASTRĂ!
        Cum a fost recolta voastră?
        Speram să ne spuneți voi.
        @n4_perm2
        Radu Stan, de la Combinat. Internațional, Viena. Autorizația... K-291. Mi-au zis că e aprobată.
        Alo, Viena? Herr Doktor Lang? E vorba de postul despre care v-am scris...
        Da, da, Herr Stan! Când puteți veni?
        Asta e partea grea.
        @n4_mih
        Mihaela Dinu, din strada Sălciei. O interurbană, vă rog. Orșova. Mătușa mea.
        Mătușă, e mare Dunărea?
        Mare și neagră, fată. De ce întrebi? În decembrie întreabă doar proștii și rațele.
        S-ar putea să vină doi oameni, mătușă. După zece. Înoată bine.
        ...Patrula trece la două. Pe urmă nimic până la trei și zece. Zic și eu, că latră câinele.
        Mulțumesc, mătușă. Pentru câine.
        ÎNCĂLCARE A FRONTIEREI, PREVENITĂ | Doi tineri din orașul nostru, pentru a căror școală statul a cheltuit ani, voiau să-l răsplătească plecând înot. I-au întâmpinat pe peron organe vigilente.
        @n4_cous
        Internațional, vă rog. Vărul meu din München. Autorizație? Sigur că am autorizație. E K-ceva. E în celălalt palton.
        Vere! Ai trimis pachetul?
        În octombrie! Cu cafea, săpun, ciorapi!
        Am primit sfoara.
        @n4_nelu
        Nelu. Pst. Uită-te la acele alea mici, deasupra firelor.
        Când tremură un ac, sunteți trei pe fir. Tu, ei și cineva de la etajul maiorului Dobre.
        Dacă se zice ceva urât pe o linie d-asta și tu nu trimiți biletul... ei știu că ai auzit.
        Poți să tușești. Omul aude o tuse și-și aduce aminte unde trăiește. Dar te aud și ei tușind.
        Eu nu ți-am zis nimic. Am sunat pentru scaun.
        @n4_prof
        Harap. Doamna Veta Olaru, vă rog, din strada Morii.
        Stimată doamnă, voiați o poezie de ziua numelui.
        Voiam, maestre. Una scurtă. Ochii, de.
        E despre iarnă. Zice că zăpada e foarte ascultătoare, și foarte adâncă, și că n-a întrebat-o nimeni.
        Ce frumos. Despre zăpadă e?
        Exclusiv despre zăpadă.
        Atunci o învăț pe de rost. E mai în siguranță acolo.
        @n5_vac
        Directorul Văcaru. Primăria. Mă așteaptă primarul.
        Auzi, pentru vizita danezilor îmi trebuie patru sute de metri de verde.
        Verde ce?
        Iarbă! Vopsea, gazon, nu mă interesează. Și vaci. Din alea arătoase.
        Vacile de la vizita trecută sunt încă în județul vecin.
        Atunci să fie aduse noaptea. Sunt profesioniste.
        @n5_station
        Salut, frate. Sunt în gară, la telefonul public. Leagă-mă cu profesorul ăla, Harap. Îi sunt prieten.
        Domnule profesor! Nu mă cunoașteți. Am citit ce scrieți. Suntem mulți.
        Eu scriu corecturi la teme. Cine sunteți?
        Unul care-l urăște pe tiranul ăla bătrân la fel ca dumneavoastră! Ziceți un cuvânt și-i venim de hac!
        Domnule, e târziu, și habar n-am despre ce vorbiți.
        Hai, ziceți! Moarte tiranului! Ziceți cu mine!
        @n5_type
        Bună seara, Harap. Cooperativa de reparații, vă rog.
        Reparați și mașini de scris, nu? Litera "e" îmi cade sub rând.
        E mașină înregistrată, domnule profesor?
        E... o mașină care n-a avut plăcerea să fie prezentată Miliției.
        Aduceți-o ambalată ca un tort. Miercuri.
        UN PROFESOR ASCUNDEA O MAȘINĂ DE SCRIS NEDECLARATĂ | Emil H., profesor de literatură, ținea sub pat o mașină de scris neînregistrată. Elevii vor primi alt profesor și altă literatură.
        @n5_steaua
        Pompierii! Repede! Blocul B2, iese fum pe scări!
        Blocul B2, etajul trei! Domnul Costea își încălzește casa cu cuptorul și cu o cărămidă!
        Se vede flacără?
        Se vede domnul Costea, nu vrea să plece de lângă cuptor! Zice că e prima dată când i-e cald din octombrie!
        Deschideți geamurile, toate. Venim. Spuneți-i că poate să ia și cărămida.
        @n5_marcu
        Doctorița Marcu. Farmacia de noapte.
        Îmi trebuie fiole. Ergometrină. Șase.
        Doamna doctor, trebuie să scriu câte un nume la fiecare.
        Scrie-l pe al meu.
        De șase ori?
        Sunt o femeie bolnavă.
        ...Scriu că s-a spart cutia la transport. Veniți prin spate.
        @n5_radu
        Radu Stan. Croitoreasa. Da, pantaloni. Da, iar.
        Am fost la bazin, la înot. O oră în fiecare zi.
        Bazinul nu e încălzit.
        De-aia mă duc.
        Mătușa zice că pleacă rațele. Zice că după zece o să fie liniște.
        Atunci îmi trebuie pantalonii ăia groși.
        @n5_veta
        Veta, din strada Morii. Magazinul ăla cu radiouri, maică, unde lucrează soră-mea.
        Lenuțo, fac dulceață acum. De gutui.
        Așa târziu?
        Alea mai bune stau în pom până dă gerul. Am patru borcane. Trebuie să ajungă la țară.
        Luni pleacă duba cu pâine.
        Nu lângă pâine. Transpiră.
        @n6_quince
        Veta, maică. Pe soră-mea, la reparații. N-am timp azi, am oala pe foc.
        Patru borcane de dulceață de gutui au plecat luni. Au ajuns?
        Trei au ajuns întregi. Unul era crăpat, dar se prinde la loc.
        Să-l prindeți bine. Ăla are nevastă la Brăila.
        Dulceața, doamnă?
        Mănâncă și tu ceva. Parcă ești slabă la glas.
        "BUNICUȚA" CONDUCEA O REȚEA DE FUGARI | O pensionară de 74 de ani ascundea în cămară dezertori și dușmani ai ordinii, numindu-i "borcane". Întrebată de complici, le-a oferit ofițerilor noștri ciorbă.
        @n6_kent
        Pană. De-acasă, da. Postul de Miliție, sergentul Bâcu. E un telefon de curtoazie.
        Tov sergent, a căzut un cartuș dintr-un camion, în fața magazinului.
        Ce scria pe el?
        "Kent". Dedesubt e numele dumneavoastră, cu creionul.
        Atunci e obiect pierdut. Îl iau în păstrare.
        GESTIONAR A ÎNCERCAT SĂ MITUIASCĂ MILIȚIA | Sergentul Bâcu a acceptat eroic țigările, pentru a le păstra ca probă. Proba s-a fumat între timp.
        @n6_boiler
        Ștefan Munteanu, de la cazane! Îmi trebuie doctorița Marcu, acasă, repede!
        Doamna doctor, supapa. A plecat. Doi oameni, abur, pe brațe și pe față.
        Apă rece, nu gheață. Cearșafuri curate. Nu le trageți cămășile. Vine salvarea?
        Directorul zice că fără salvare până nu se termină schimbul. Să nu fie accident în acte.
        Atunci vin eu cu bicicleta. Ține-i de vorbă.
        DEPĂȘIRE DE PLAN LA COMBINATUL CHIMIC | Doi muncitori au fost avansați post-mortem.
        @n6_vac
        Directorul Văcaru. Comitetul Județean, cabinetul Primului Secretar. Și ieși de pe fir, operatoraș.
        Tovarășe Prim-Secretar! O săptămână excelentă. O sută paisprezece la sută.
        Am auzit ceva de un abur.
        Entuziasm, tovarășe. Oamenii degajă entuziasm.
        Și producția de amoniac?
        Pe hârtie e splendidă.
        Bine. Trimite hârtia.
        @n6_lidia
        Lidia, de la ziar. Cinematograful, vă rog. Operatorul, dacă e treaz.
        Tudor, ne-a băgat cineva un manifest pe sub ușă. E semnat cu un desen. Un cocoș.
        E bun desenul?
        E foarte... țanțoș. Scrie: "Cine doarme acum se va trezi mai târziu."
        Asta nici măcar nu e dușmănos. E reclamă la saltele.
        Ar trebui să-l predau. Mă uit la sobă, Tudor.
        E o noapte rece.
        @n6_ana
        Ana sunt. Doar un minut, doamna Popa ține ușa.
        La patru m-am dus la coadă. Ouă, ziceau. La nouă ziceau: "Ce ouă?"
        Stăteam după o femeie cu un copil mic. M-a lăsat să-l țin eu, ca să intru în față. A fost ideea ei. Ouă n-am luat, dar l-am ținut în brațe.
        Are greutatea rației noastre de pâine. Am socotit.
        Sunt bine. Sunt puțin amețită, dar sunt bine.
        @n7_moș
        Ionuț sunt! Am fost cuminte și-l vreau pe Moș Gerilă. E foarte bătrân, are barbă și nu doarme noaptea.
        Tu ești Moș Gerilă?
        Cine e... a. Ho! Ho, ho. Cine ți-a dat numărul meu?
        Nenea de la telefoane. Mama zice că poți să aduci numai ce e în magazine.
        Și ce e în magazine?
        Muștar.
        Atunci caut în celălalt sac, ăla de dinainte. O portocală vrei?
        Ce-i aia portocală?
        @n7_hos
        Policlinica. Maternitatea, vă rog.
        La voi sus e căldură?
        La incubatoare, când e curent. Îi punem câte doi în pătuț pe ăștia mici.
        Câte doi în pătuț, și ieri la Congres au făcut un palat din zahăr. Din ZAHĂR, Marie. Să le stea în gât.
        Soră Ilinca, nu mai plânge. Adu buiotele.
        O ASISTENTĂ A CONFUNDAT ZAHĂRUL CU POLITICA | Policlinica îi mulțumește tovarășei asistente pentru anii de muncă și îi dorește succes în sectorul avicol.
        @n7_soldier
        Garnizoana. Soldat Dumitru... am voie un telefon. Pe mama, la Cluj. Interurban, vă rog.
        Mamă, am primit șosetele.
        Vă dau să mâncați?
        Ne dau cartușe de război. Pentru exerciții. Până acum nu ne-au dat niciodată cartușe de război.
        Mănâncă, Dumitre. Orice altceva v-ar da, tu mănâncă.
        @n7_waiter
        Restaurantul Carpați. Alimentara, Pană. E vorba de o aniversare.
        Comitetul Județean are aniversare. Vor vițel.
        Nu e vițel în tot județul. Ultimul a avut funeralii naționale.
        Plătesc în bonuri de benzină. Patruzeci de litri.
        Pentru patruzeci de litri găsesc eu un vițel cu scutire medicală.
        VIȚELUL ERA "PENTRU CONSUM PROPRIU" | Ziarul nostru nu poate spune a cui era aniversarea. Ziarul nostru își cere scuze că a întrebat.
        @n7_tudor
        Cinematograful Patria. Pe Harap, vă rog. Profesorul.
        Emile, sunt până la coate în cerneală. Aparatul, știi. Curge.
        De când le curge cerneală aparatelor de proiecție?
        Ăstuia îi curge. După miezul nopții, când dorm găinile.
        Ar trebui să dormi și tu.
        Cine doarme acum...
        Da. Mulțumesc. Noapte BUNĂ, Tudor.
        @n7_wrongman
        Alo, blocul A4. Vreau să fac o sesizare. Da. Despre vecinul meu. Dați-mi Primăria.
        Vreau să-l reclam pe vecinul meu. Are banane.
        De unde știți că are banane?
        A pus o coajă în găleata MEA. Intenționat. Ca s-o văd.
        Era proaspătă?
        De unde să știu? Am patruzeci și patru de ani. N-am văzut niciodată.
        @n8_marcu
        Doctorița Marcu. Maternitatea. Nu e de serviciu. Ba da, e. Mereu e de serviciu.
        Câte în noaptea asta?
        Patru, doamna doctor. Una cu copilul în șezut.
        Fierbeți totul de două ori. Vin cu ultimul tramvai.
        Ultimul tramvai a fost în 1987, doamna doctor.
        Atunci vin cu primul.
        @n8_station
        Prietene! Sunt în gară, la telefonul public. Blocul A4, te rog. Am un pachet pentru tovarășii de acolo.
        Alo! Cine e? Nu contează. Am manifeste. Cine vrea manifeste?
        Ce manifeste? Suntem în pijama.
        Împotriva regimului! Vi le las pe scări! Spuneți-mi cum vă cheamă, să știu cui să-i mulțumesc!
        Nu ne cheamă nicicum.
        @n8_priest
        Părintele Iustin, de la biserica de lemn. Primăria, vă rog. Dacă mai e cineva treaz.
        Mi-ați scris că biserica mea stă în calea unui bulevard.
        Bulevardul e în plan, părinte.
        Biserica stă de două sute unsprezece ani. Unde duce bulevardul?
        Până la capătul lui.
        Și ce e acolo?
        Nimic. De-aia ne trebuie bulevard.
        @n8_lov
        Mihaela Dinu. Radu Stan, vă rog. Știu cât e ceasul, dar am nevoie de el acum.
        Radule, am cusut buzunarele, să nu se umple.
        Și actele?
        În mușama. Radule, nu pot să mă opresc din tremurat.
        E de la frig.
        Aici nu e frig.
        @n8_fire
        Blocul B2! Vă rog, sunt doamna Popa, vecina. Farmacia de noapte, pentru Ana. Ana DUMITALE. Are febră.
        Arde toată. Ce se dă unei femei însărcinate?
        Comprese reci și paracetamol. Aspirină nu. Aveți paracetamol?
        Avem oțet și pe doamna Popa.
        Trimiteți pe cineva. Țin o cutie sub tejghea.
        @n8_vac
        Reședința Văcaru. La telefon doamna Văcaru. Carpațiul, și nu-mi spune mie de reguli, băiete. Regulile mănâncă la mine la masă.
        Trimiteți ce-a rămas de la masa de protocol. Pentru câine.
        Ce-i place câinelui, doamnă?
        Caviarul îl lasă rece. Rața o adoră.
        @n8_hostel
        Căminul studențesc. Profesorul Harap, vă rog. Știu că e trecut de miezul nopții. E vorba de un examen.
        Domnule profesor, au umblat prin camere. I-au luat lui Vlad caietul.
        Ce era în el?
        Poezia dumneavoastră. Despre zăpadă.
        Atunci vor trebui să aresteze vremea. Culcă-te, copile. Și de la mine n-ai învățat-o.
        @n9_lidia
        Ziarul, Lidia Rusu. Tipografia, vă rog.
        Vasile, iar a fost Cocoșul pe sub ușă. Aceeași hârtie, aceeași cerneală mov.
        Mov? Nu-i de la noi. Noi avem doar negru și mai puțin negru.
        Cine să aibă cerneală mov?
        Cineva care ștampilează bilete.
        @n9_tudor
        Cinematograful Patria. Farmacia, vă rog. Iar mâinile mele.
        Aveți ceva care scoate petele? Mov.
        Tot de mână tipăriți biletele, domnu' Tudor?
        Pe toate. "Rândul patru, locul nouă." Unsprezece ani de literatură.
        Încercați cu lămâie.
        Și a doua variantă?
        @n9_priest
        Părintele Iustin. Doamna Olaru, vă rog, din strada Morii.
        Utilajul ăla pentru biserică vine joi.
        Atunci joi suntem în biserică.
        Spune-le femeilor. Lumânări, haine groase, și nu pleacă nimeni acasă când ni se spune.
        Le aduc și pe alea care nu pot merge. Greu îi muți pe oamenii care nu pot merge.
        BISERICA DE LEMN: UN OBSTACOL ÎNLĂTURAT | Preotul paroh se odihnește la o adresă cunoscută de autorități. Bulevardul înaintează cu unsprezece metri.
        @n9_strike
        Secția cazane, Munteanu. Blocul A4, telefonul de pe hol. Îl caut pe cumnatu-meu.
        După ce s-a întâmplat cu supapa, băieții nu mai aprind cazanul doi.
        Nu vor sau nu pot?
        Nu vor. Tot schimbul de noapte. Vineri, la șase, ne așezăm pe jos și jos rămânem. Spune-le și șoferilor.
        O să vină cu câinii, Ștefane.
        Și câinilor le e foame.
        LINIȘTE LA COMBINAT | Zvonurile despre o oprire a lucrului sunt false. Agitatorul a fost mutat într-o altă climă. Producția se menține la o sută șaisprezece la sută.
        @n9_rooster
        Harap. Aș vrea ziarul, redacția de noapte.
        Domnișoară Rusu, o chestiune de limbă. "Cocoșul" cu literă mare sau mică?
        Domnule profesor, e un cuvânt foarte ghinionist săptămâna asta.
        M-a întrebat un fost elev. Scria prost de mic. Punea doi "s", dacă-l lăsai.
        Și ce face acum elevul ăsta care scrie prost?
        Stă pe întuneric și le arată altora lumina. Noapte bună, domnișoară.
        @n9_major
        Inspectoratul, maiorul Dobre. Garnizoana. Iar tu, colega, faci o mică pauză de auz.
        Domnule colonel, câți oameni ai care nu sunt de pe aici?
        Vreo două sute. De ce?
        Omul trage mai bine în cei cu care n-a mâncat ciorbă.
        În care oameni, domnule maior?
        E o ciorbă teoretică.
        @n9_nurse
        Maternitatea. Ne trebuie doctorița Marcu, acasă, imediat.
        Doamna doctor, patul doi e galbenă la față și nu e glucoză.
        Este glucoză la policlinica Partidului.
        Nu ne-o dau nouă.
        O dau dacă le spun că e pentru nepoata Primului Secretar. În care pat e nepoata?
        ...În patul doi, doamna doctor.
        @n10_storm
        Gara! Primăria! E cineva acolo? Mă auziți? Aici e numai zăpadă!
        Trenul de 11:40 s-a înțepenit în tăietură, după pod! Șaizeci de oameni!
        E căldură în vagoane?
        Sunt șaizeci de oameni, aia e căldura!
        Trezesc plugul de zăpadă. Are motorină plugul?
        Pe MINE mă întrebați?
        @n10_couple
        Interurban din Orșova. O femeie bătrână. Pentru 41, croitoreasa. Repede, operatorule. Vântul mănâncă firul.
        Mama fetei e? Sunteți vecina? Atunci ascultați.
        Eu ud florile. Cine sunteți?
        Spuneți-i mamei că rațele au trecut amândouă. Am văzut un felinar de pe malul celălalt. Două scurte, una lungă.
        ...O să ud florile. Of, Doamne. O să le ud pe toate.
        IDENTIFICAȚI COMPLICII FUGARILOR | O mătușă, o mamă și o vecină care udă florile dau o mână de ajutor la cercetări. Florile au fost sigilate.
        @n10_couple2
        Interurban din Orșova. O femeie. Numărul 41, vă rog. E vorba de fată. Radu al ei n-a mai venit la tren.
        A așteptat pe peron până la ultimul. Pe urmă a plecat singură.
        Singură? În apa aia?
        Am văzut un felinar de pe malul celălalt. Două scurte, una lungă. Era un singur om.
        Și băiatul?
        Spuneți-i că a ținut pantalonii lui pe ea. De căldură.
        @n10_marcu
        Doctorița Marcu, de acasă. Vreau Miliția. Nu, nu s-a întâmplat nimic. Tocmai asta e.
        Domnule sergent, aveți un om sub geamul meu de două zile. O să înghețe.
        Ce om, doamna doctor?
        Cel care mănâncă țurțurii vecinului. Spuneți-i să urce la un ceai.
        Nu pot să-i spun, doamna doctor. Nu e acolo.
        Atunci nici ceaiul nu e acolo. Etajul doi. E deschis.
        @n10_vac
        Văcaru, de la Combinat. București, Ministerul. Repede, până nu cad firele.
        Tovarășe ministru, raportăm o sută douăzeci la sută pe an.
        Văcarule, am aici o fotografie cu cazanul tău numărul doi. E în parcare.
        Se aerisește, tovarășe ministru.
        Auzi, Costică. Între noi fie vorba, acolo sus nu mai știe nimeni să socotească. Bătrânul semnează tot ce are poza lui pe ea.
        N-am auzit asta. De la furtună.
        BULETIN METEO | Între orașul nostru și vreun Minister nu a avut loc nicio convorbire în noaptea furtunii. Cine a notat-o e rugat s-o dezscrie.
        @n10_kid
        Ionuț sunt. S-a stins lampa și mama nu s-a întors de la coadă. Îmi dați pompierii? Vreau unul care știe să vorbească.
        Ești pompier?
        Sunt. Arde ceva?
        Nu. E întuneric.
        A. Asta e cealaltă treabă a noastră. Ce vezi pe geam?
        Zăpadă.
        Atunci numără-mi-o. Eu aștept aici.
        @n10_ana
        Ana sunt. E întuneric pe hol, mă țin de perete. Am avut o durere. Pe urmă a trecut.
        Doctorița zice că sunt de probă. Zice că și corpul face repetiții.
        Am pus mâna pe țeavă și era caldă. De-asta am sunat, să-ți spun. A fost caldă cam un minut.
        I-am cântat. Am zis că poate rămâne.
        @n11_tim1
        Aici Timișoara! Centrala, vă rog, blocul A4 din Valea Rece! Sora mea e acolo! Vă rog, poate nu mai prind altă linie!
        Florico! Trag! În fața catedralei, în oameni cu lumânări!
        Cine trage?
        Ai noștri! Sunt ai noștri! Spune-le la toți! Spune cui poți!
        @n11_mil
        Miliția, Bâcu. Maiorul Dobre, la Inspectorat, vă rog.
        Tovarășe maior, mă întreabă lumea de, știți dumneavoastră. De dincolo.
        De dincolo de unde, sergent?
        Din vest. Știți. Locul ăla cu tramvaie.
        Nu am cunoștință de niciun vest, sergent.
        Am înțeles. Le spun că nu există.
        @n11_prof
        Harap. Patria, vă rog. Cabina de proiecție.
        Tudor, dă drumul la aparatul din bucătărie. Postul din München.
        Îl am deschis de la patru.
        Au spus numele orașului cu voce tare, Tudor. La radio. Timișoara. Au ieșit pe străzi și nu se duc acasă.
        Atunci am de tipărit multe bilete la noapte.
        DOI COLPORTORI DE ZVONURI, REDUȘI LA TĂCERE | Cinematograful Patria e închis din motive tehnice. Motivul tehnic este interogat.
        @n11_soldier
        Garnizoana, soldatul Dumitru. Cluj, vă rog, mama. Ofițerul mă crede la latrină.
        Mamă, ne-au urcat în camioane, ne-au dat jos și iar ne-au urcat.
        Unde vă trimit?
        Nu spune nimeni. Șoferul zice că la Timișoara. I-au zis să ia furtun, pentru platforme. Mamă, de ce ne-ar trebui furtun?
        Ascultă-mă. Tu să tragi în cer, Dumitre. Cerul nu l-a numărat nimeni niciodată.
        OSTAȘ EVIDENȚIAT | Soldatul D. a fost mutat din garnizoană. Mama lui din Cluj nu e nevoie să mai scrie.
        @n11_vac
        Doamna Văcaru. Gara. Mă grăbesc și sunt în blană, așa că-ți închipui.
        Două paturi la vagonul de dormit, clasa întâi. Spre vest.
        Nu avem trenuri spre vest azi, doamnă. E ordin.
        Atunci spre est.
        Doamnă, dumneavoastră SUNTEȚI estul.
        @n11_pharm
        Farmacia de noapte. Policlinica, vă rog.
        Am primit ordin de la București. Toată plasma se trimite la gară.
        Toată? Pentru cine?
        Nu scrie pentru cine. Scrie: pentru "sportivi".
        Pentru câți sportivi?
        Toată, scrie.
        @n11_ana
        Ana sunt. Vorbesc în șoaptă. Domnul Costea stă cu urechea pe perete și doamna Popa cu urechea pe domnul Costea.
        Se întâmplă ceva, nu? Tot blocul tace. Genul de liniște în care lumea nu se mai preface că doarme.
        Nu trebuie să spui. Doar respiră. Îmi dau seama din respirație.
        ...Bine. Îmi fac bagajul ăla mic în noaptea asta.
        @n12_tim
        Operatoarea de la București. Colega, dă-mi Timișoara. Fratele meu e vatman acolo. Nu te rog ca operatoare.
        Sună?
        ...
        Sună. O, slavă Domnului, sună. Nu răspunde nimeni, dar sună.
        @n12_marcu
        Doctorița Marcu. Farmacia, vă rog.
        Mi-au spus să semnez unsprezece certificate de deces. Toate "pneumonie".
        Umblă, să știți.
        Certificatele au venit de la Timișoara, iar pneumonia nu face găuri. Nu semnez.
        Doamna doctor, vă rog. O să facă al doisprezecelea.
        DOCTORIȚĂ "INDISPUSĂ" | Dr. S. Marcu nu va mai primi pacienți. Viitoarelor mame li se recomandă să aștepte cu mai multă grijă.
        @n12_veta
        Veta sunt. Pe soră-mea, maică, aia cu glas gros.
        Lenuțo, joi se închide brutăria. Spune la toată familia să vină după pâine.
        La toți?
        La toți. În piață, când se crapă de ziuă. Și zi-le băieților de la brutărie să tragă clopotul, dacă mai are părintele frânghie.
        Să aducă ceva, doamnă?
        Nimic. Să vină cu mâinile goale. Vreau să vadă toată lumea că-s goale.
        O PENSIONARĂ PUNEA LA CALE DEZORDINI | Are șaptezeci și patru de ani. Ofițerii noștri sfătuiesc populația să nu se lase păcălită de papuci.
        @n12_wife
        Sergentul Bâcu. Reședința Văcaru. E chestiune particulară. Particulară, dar publică.
        Doamnă, e un camion în fața vilei cu un pian pe el.
        Îl ducem la acordat.
        La patru dimineața, doamnă? În direcția Iugoslavia?
        E un acordor foarte specializat.
        @n12_colonel
        Garnizoana. Colonel Neagu. Cabinetul Primului Secretar.
        Cer ordinul în scris.
        Care ordin, domnule colonel?
        Cel pe care tocmai mi l-ați dat la telefon.
        Ajunge telefonul.
        Atunci mă iertați. Se aude foarte prost.
        @n12_major
        Dobre. Nu mă lega. Pe TINE te sun, colega. Omul meu mai stă pe scaunul de lângă tine?
        Bun. Nu-i place muzica și nu-i place tusea.
        Unsprezece ani am ascultat orașul ăsta. Știi ce-am învățat? Toți cred că vorbesc în șoaptă.
        Nevastă-ta își făcea aseară un bagaj. Mic. Femeie cu cap. Decembrie e atât de imprevizibil.
        Termină-ți tura.
        @n12_strike
        Cazane. Biroul Directorului, vă rog. Nu, aștept. Acum avem cu toții timp.
        Tovarășe Director, aici schimbul de noapte. Stăm pe jos.
        Cine e la telefon?
        Toți. Ne dăm receptorul pe rând.
        Vă înlocuiesc pe toți până dimineață!
        Cu cine, tovarășe Director? I-ați vândut la canal.
        @n13_a
        Comitetul Județean. Garnizoana. Parola e GRANIT.
        Domnule colonel, mâine dimineață piața trebuie să fie goală.
        Goală e și acum.
        Trebuie menținută goală.
        Cu ce?
        Aveți două sute de oameni. Folosiți-vă imaginația.
        Tocmai imaginația mă îngrijorează, tovarășe.
        @n13_doc
        Sunt doamna Popa! Blocul B2! Ana, are dureri! Maternitatea! Ce parolă? N-am nicio parolă, am o femeie gravidă!
        Are dureri la douăzeci de minute, e curând?
        Poate fi la noapte, poate fi vineri. S-o țineți culcată, pe stânga. S-o țineți la cald.
        Cu ce?
        Cu voi. Cu toții. Băgați-vă în pat lângă ea.
        @n13_station
        Prietene! Eu sunt, din gară! Profesorul Harap! Parola? E, ăă... MARMURĂ. Ceva tare.
        Domnule profesor! Mâine avem nevoie de dumneavoastră în primul rând! Aduceți lista cu nume!
        Sunteți domnul de la telefonul defect.
        ...Care telefon defect?
        @n13_tudor
        Patria. Ziarul, vă rog, domnișoara Rusu. Parola e GRANIT. Nu mă întreba de unde o am. Rândul patru, locul nouă.
        Lidia, poți să ții prima pagină?
        De ce? E cu "Oamenii muncii salută starea de necesitate".
        Las-o goală. Fără nimic. Doar data, și alb. Patru mii de exemplare de alb.
        O să mă împuște pentru o pagină goală?
        Va trebui să explice ce scrie pe ea.
        NUMĂRUL 14 211 | Ziarul de față apare astăzi cu toate cuvintele.
        @n13_bacu
        Miliția. Bâcu. Blocul B2, telefonul de pe hol. Parola, parola... GRANIT. E personal, bine? Mama stă acolo.
        Mamă, să nu ieși mâine.
        Mâine iese toată lumea. Mergem după pâine.
        Nu e pâine, mamă. Nu e vorba de pâine.
        Mihăiță, de zece ani merg după pâine. Știu și eu când nu e pâine.
        O să stau acolo în uniformă, mamă.
        Atunci îți aduc fularul.
        @n13_wait
        Piața, telefonul public. Îmi trebuie Policlinica, a căzut cineva pe gheață. Parola e, ăă, ninge? Vă rog?
        E întins pe jos. E un bătrân. A alunecat.
        Respiră?
        Înjură.
        Atunci respiră. Puneți o haină pe el.
        @n13_major
        Inspectoratul, Dobre. București, direcția mea. Parola e GRANIT, după cum bine știi, că eu ți-am dat-o.
        Am nevoie de instrucțiuni pentru mâine. În scris.
        Nu merge telexul, domnule maior.
        Atunci spune-mi cu cine vorbesc.
        ...
        Alo? Cine dă ordinele acolo în noaptea asta?
        Sunt femeia de serviciu, maică. S-au dus toți acasă.
        @n13_nelu
        Nelu. Știu, știu. Parola e GRANIT, pe naiba. Ascultă.
        Mi-au cerut să-ți iau eu tura mâine. Să fie cineva "mai așezat", ziceau.
        Le-am zis că am gripă. Prima oară în unsprezece ani când zic nu la ceva. Mi-e rău, deci nici măcar n-am mințit.
        Așa că mâine ești tu. Orice-ar veni pe panoul ăla. Eu mi-aș lua o haină groasă.
        @f_ana
        Eu sunt. A început. Nu e de probă. Dă-mi maternitatea, dragostea mea. Și să nu îndrăznești să te ridici de pe scaun până nu vine cineva în locul tău.
        Durerile vin la cinci minute. Sunt în blocul B2, etajul doi.
        Nu avem salvare. Ne-au luat-o. Puteți merge?
        Pot să țip.
        Atunci țipați, și vă găsim o sanie.
        @f_order
        Dobre. Garnizoana. Imediat. E un ordin pentru colonel, tu îl legi, și în dosar o să scrie că l-ai legat.
        Domnule colonel, vin trei sute de oameni pe strada Morii. Când se luminează îi vreau plecați.
        Plecați acasă?
        Plecați.
        Atunci spuneți mai rar, domnule maior. Pe linia asta e un operator.
        ...Foc. Am zis-o. Goliți piața și trageți.
        @f_stefan
        Ăștia ai lui Munteanu, de la cazane. Patruzeci. Dă-ne telefonul din piață. Vrem să știm dacă suntem singurii proști.
        Alo? Cine e acolo?
        Toți suntem aici! E o bătrână cu o oală de ciorbă, și e un preot!
        Trag?
        Încă nu. E foarte ciudat. Stau acolo și par înghețați.
        Atunci venim. Zi-i ciorbei.
        @f_vac
        Văcaru. Directorul. Fostul. Gara, te rog. Îți dau ceasul. E adevărat.
        E vreun tren? Orice. Merg și la vagonul poștal.
        Tovarășe Director, mecanicii întreabă iar cine erați.
        Nu sunt nimeni! Spune-le că nu sunt nimeni!
        Atunci așa scriem pe bilet.
        @f_dumitru
        Dumitru sunt. Soldatul Dumitru. Vă rog. Cluj. Cred că acum e.
        Mamă, suntem în piață. Vorbesc de la telefonul public. O doamnă ne dă ciorbă.
        Îndreaptă ceva spre tine?
        Un polonic.
        Atunci știi ce ai de făcut, Dumitre.
        I-am dat casca mea. A pus ciorbă în ea.
        @f_tim
        Aici Timișoara! Orașul e liber, auzi? LIBER! Pe cine ai cu glas tare? Ai pe cineva cu glas tare?
        Valea Rece? Cu cine vorbesc?
        Cinematograful. Am două difuzoare și patru sute de locuri.
        Atunci scoate-le pe geam și ține receptorul sus. Uite. Ascultă. Asta e Piața Operei.
        ...Ăia-s oameni.
        Ăia-s o sută de mii de oameni. Dă mai tare.
        @f_tim2
        Aici Timișoara! Orașul e liber, auzi? LIBER! Aveți ziar, colega? Trezește-i!
        Ziarul e? Scrieți! Timișoara e liberă!
        N-am mai scris nimic adevărat din 1974. Spuneți mai rar, vă rog.
        @f_major
        Operator. Sunt... n-are importanță cine. O reședință. Aia cu pianul. Văcaru.
        Mai e loc în camion?
        Cine întreabă?
        Am dosarele. Pe toate. Tot orașul, unsprezece ani. Fac și ele cât un loc.
        Camionul a plecat, domnule maior. Pianul a fost mai greu decât dumneavoastră.
        @f_veta
        Veta, maică. Nu, nu pe soră-mea. N-am avut niciodată soră. Pe tine te vreau.
        De patru săptămâni sun, și nu m-ai întrebat niciodată de ce-i trebuie rețete unei cooperative care repară radiouri.
        Nouăsprezece borcane, băiatul meu. Toate au ajuns. Pe unele le-ai auzit. Tare bun fel de surzenie ai.
        Nevastă-ta e pe sania mea. Suntem la poalele dealului. Înjură de mai mare dragul.
        Hai, dă-i înainte. Mai vine un telefon, și numai tu poți să-l iei.
        @f_doc
        Maternitatea. Sunteți soțul?
        E aici. A ajuns. Merge cum merge treaba asta. Avem lumânări, o lampă, și afară se cântă, nu știu cine.
        Zice să vă spun că aveți un birou cald.
        Zice să stați acolo până se termină.
        @a_bread
        Brutăria. Alimentara, te rog.
        Câte pâini vrei pe mâine?
        Câte sunt?
        Șaizeci.
        Și coada?
        Patru sute.
        Atunci șaizeci.
        @a_chess
        Cooperativa de reparații. Pompierii, dacă nu ard de treabă.
        Calul la f3.
        Mereu muți calul la f3.
        Și tu mereu ai pierdut până joi.
        Stai așa. E un incendiu. Nu te atinge de tablă.
        @a_tele
        Blocul A4. Atelierul de reparații, ăla cu televizoare.
        Televizorul meu arată un singur om.
        Nu e stricat, doamnă. Ăsta e programul.
        Pe amândouă canalele?
        E un singur canal, doamnă. Aveți un aparat foarte cinstit.
        @a_goose
        Pană, de acasă. Azilul de bătrâni. Mama.
        Mamă, a ajuns gâsca?
        Care gâscă?
        Bine. Să nu spui nimic de gâscă.
        Nu spun nimic. E delicioasă.
        @a_hostel
        Căminul studențesc. Restaurantul Carpați. Suntem o delegație.
        Bună seara, aveți o masă de nouă persoane, o porție de cartofi prăjiți?
        Cu ce?
        Cu nouă furculițe.
        @a_lost
        Gara. Miliția, vă rog.
        A uitat cineva o valiză pe peronul doi.
        Ce e în ea?
        Altă valiză.
        Și în aia?
        Nu sunt plătit destul pentru a treia valiză.
        @a_wed
        Croitoreasa. Primăria, starea civilă.
        Mireasa de sâmbătă s-a îngrășat. Pe la mijloc.
        Felicitări planului de natalitate.
        Ar putea fotograful să stea mai în stânga?
        În stânga cui?
        A viitorului.
        @a_cinema
        Liceul numărul doi. Cinematograful.
        Venim cu clasa a șaptea la film. E educativ?
        Are un tractor.
        E cineva dezbrăcat?
        Tractorul are capota ridicată.
        @a_train
        Telefon public. Gara, vă rog. Voiam să întreb de trenul de 6:15.
        Vine cel de 6:15 la 6:15?
        Vine, doamnă.
        La cât?
        Asta e deja filozofie.
        @a_cheese
        Alimentara numărul cinci. Primăria, serviciul economic.
        Am primit nouă sute de conserve de fasole și un cașcaval.
        Un sortiment?
        Un cașcaval.
        Pune-l în vitrină. Vineri e control.
        @a_snore
        Ionescu. Blocul B2, vă rog. Doamna Popa. Știe ea de ce.
        Sforăie bărbatul tău. Se aude din strada Sălciei.
        Nu e bărbatu-meu, e țeava de apă.
        Și cu cine e măritată țeava?
        În unele nopți, cu mine.
        @a_ice
        Azilul de bătrâni. Policlinica.
        A înghețat termometrul lui nea Aurel.
        Cât arată?
        Nu arată. A înghețat.
        Atunci n-are febră. Următorul.
        @a_boast
        Tipografia. Blocul A4, vă rog. Nevastă-mea.
        Îi tipăresc operele alese, volumul treizeci și unu. Îmi cade mâna.
        Are vreo poveste?
        Are aplauze. În paranteză. La fiecare patru rânduri.
        Adu un exemplar acasă. Sobei îi e foame, și volumul treizeci a ars minunat.
        @a_curse
        Telefon public, piața. Croitoreasa, vă rog.
        Domnișoară, nu mi se mai încheie pantalonii.
        V-ați îngrășat?
        Din CE?
        Din cuvântări, nene. Sunt singurele pe care le dau fără cartelă.
        @a_name
        Căminul. Liceul, îngrijitorul.
        Nea Ilie, cum îi mai zici papagalului?
        Tot așa. "Tovarășu'".
        Vorbește?
        Toată ziua. Nu zice nimic, repetă, și vrea să fie aplaudat. De-aia îl cheamă Tovarășu'.
        @a_tax
        Cooperativa. Brutăria, te rog.
        Radioul tău e gata. Prinde numai Bucureștiul.
        Înainte prindea tot.
        L-am reparat.
        Mulțumesc. Ai putea... să-l strici la loc?
        Vino după închidere. Adu făină. Nu, n-aduce nimic. Vino.
        @a_photo
        Ziarul. Primăria, protocolul.
        În fotografie, Conducătorul are o ureche.
        E din profil.
        Instrucțiunile zic două urechi.
        Atunci dați-i urechea din poza de 1 Mai.
        Aia e mai mare.
        Dați-i-o. El ascultă poporul.
        @a_for1
        Liceul. O linie internațională, la Leipzig, la școala înfrățită. Autorizația K-377.
        Dragi prieteni, ce face corul?
        Corul e pe străzi, dragi prieteni! Tot! Cu lumânări!
        A... Și sopranele?
        Tare de tot!
        @a_for2
        Căminul studențesc. Internațional, Paris. Autorizația K-337. Sigur e pe listă.
        Allo? Sorbona?
        Oui?
        Primiți oameni?
        @a_for3
        Combinatul, biroul Directorului. Internațional. Hamburg, piese de schimb. Autorizația L-118.
        Ne trebuie o garnitură pentru un cazan din 1961.
        Domnule, cazanul acela e la noi la muzeu.
        Atunci n-ați putea s-o deșurubați?
        @a_for4
        Carpațiul. Internațional, vă rog. Autorizația, ăă, K-291? A lăsat-o un client pe un șervețel.
        Alo? Aici e lumea liberă?
        Aici e o spălătorie din Trieste.
        Merge și așa.
        @a_wake
        Azilul de bătrâni. Profesorul Harap, vă rog. Nea Aurel nu poate să doarmă.
        Vrea să știe cum se termină romanul. Ăla pe care i-l citeați.
        Au scos ultimul capitol. Tipografia zice că din economie de hârtie.
        Și ce-i spun?
        Spuneți-i că se urcă în tren.
        @a_dog
        Blocul A4. Miliția, vă rog. E vorba de un câine.
        E un câine pe scara noastră, cu cravată.
        Al cui e?
        E de la control. Stă acolo de marți. Am început cu toții să-i dăm bună ziua.
        @a_swim
        Blocul A4. Inginerul Radu Stan, din strada Sălciei.
        Mai ai camera aia, de la camion?
        La ce-ți trebuie în decembrie?
        Băiatul meu înoată bine, dar Serbia e un râu lat.
        ...O peticesc de două ori. Nu m-ai sunat.
        @a_petrol
        Radu Stan, din strada Sălciei. Blocul A4, telefonul de pe hol.
        Mai ai canistra aia pentru mine?
        Douăzeci de litri, trei sute de lei. Cumnatu-meu o scoate din salvare.
        Din SALVARE?
        Din aia cu care nu ies duminica.
        @a_jeans
        Căminul studențesc. Telefonul public din piață. Așteaptă cineva acolo.
        Sunt adevărați? Cu etichetă?
        Levi's, de la un marinar. O mie două sute. Numai eticheta face cinci sute.
        Și fără etichetă?
        Atunci sunt pantaloni.
        @a_eggs
        Brutăria. Pană, acasă, vă rog.
        Domnu' Pană, îmi trebuie ouă pentru tortul oficial.
        Câte scrie în rețetă?
        Treizeci.
        Și câte ți-au dat?
        O fotografie cu tortul.
        @a_coal
        Azilul de bătrâni. Cooperativa de reparații.
        Soba e bună, cărbunele e stricat.
        Ce are cărbunele?
        E din pietre. Vopsite.
        A vopsit cineva pietre?
        A îndeplinit cineva planul.
        @a_vet
        Telefon public, piața. Policlinica, vă rog. E vorba de doctorii.
        Am un porc care tușește.
        Aici e spital de oameni, nene.
        Știu. Cât e penicilina de oameni?
        ...O șuncă. Nu spată. Șunca.
        @a_pig
        Blocul B2, domnul Costea. Blocul A4, vă rog.
        Vecine, ce se aude în cada dumitale?
        Ce se aude?
        Guiță.
        E de la instalație. Până la Crăciun se liniștește.
        @a_visa
        Căminul. Primăria, pașapoartele.
        Am depus o cerere de pașaport.
        În ce an?
        1983.
        Aveți răbdare. N-ați fost refuzat, n-ați fost observat.
        @a_glider
        Cazane. Liceul, vă rog. Laboratorul de fizică.
        Poate zbura omul cu cearșafuri?
        Teoretic?
        În direcția vest.
        I-ar trebui patruzeci de metri pătrați și să fie mort.
        Treizeci am.
        @a_map
        Croitoreasa. Căminul studențesc.
        A lăsat cineva de la voi un palton la mine? Are o hartă în căptușeală.
        A ce?
        A metroului.
        Noi n-avem metrou.
        Exact asta mi-am zis și eu.
        @a_stamp
        Azilul de bătrâni. Primăria.
        Avem de declarat o mașină de scris. A lui nea Aurel.
        Merge?
        Numai litera "U". Cu ea îi scrie nevestei.
        Aduceți o mostră de "U".
        @a_carbon
        Căminul studențesc. Cooperativa de reparații, vă rog.
        Aveți indigo?
        Pentru câte teme?
        Două sute de exemplare dintr-o temă. Nu semnează nimeni. O lăsăm prin tramvaie.
        Nici tramvaie n-avem, copile. Încearcă la coada la pâine. Acolo au timp de citit.
        @a_quiet
        Părintele Iustin. Azilul de bătrâni, dacă sunteți buni.
        Mai întreabă nea Aurel de mine?
        În fiecare seară. Vrea să se spovedească.
        Ce-a putut face acolo?
        Zice că a votat. De fiecare dată.
        @a_aunt
        Telefon public. O interurbană la Orșova, vă rog. Mătușa mea.
        Mătușă, nuci coapte avem. Doi saci.
        În decembrie?
        Doi saci, mătușă, până pe 15.
        ...Las poarta descuiată.
        @a_walnut
        Brutăria. Alimentara.
        Aveți nuci, pentru cozonacul de Cră... pentru cozonacul de iarnă?
        Avem esență de nucă.
        Ce are în ea?
        Esență.
        @a_light
        Pompierii. Primăria.
        Când luați curentul, nu merge sirena.
        Atunci nu faceți incendii cât timp e luat.
        Ne dați asta în scris?
        Nu cât timp e luat.
        @a_sit
        Cazane. Căminul, cineva cu voce tare, vă rog.
        Studiază careva dreptul pe-acolo?
        Unul a studiat. Doarme.
        Trezește-l. Întreabă-l de la câți oameni la un loc e infracțiune. O să ne mai trebuiască vreo câțiva.
        @a_candle
        Doamna Olaru, din strada Morii. Farmacia, maică.
        Lumânări aveți?
        Câte?
        Câte ai?
        ...Ce se întâmplă, doamna Olaru?
        Iarnă, fată.
        @a_order
        Comitetul Județean. Primăria.
        Dați jos lozinca de pe pod.
        "Viitorul este luminos"?
        Au căzut două litere. Acum e o întrebare.
        @a_ham
        Carpațiul. Comitetul Județean, vă rog.
        Ați comandat patruzeci de porții la banchetul de mâine.
        Da?
        Pentru câți oameni, ca să știm cum punem masa?
        ...Lăsați ceva loc între ei.
        @a_tooth
        Blocul A4. Policlinica, vă rog.
        Bărbatul meu a mușcat ceva din pâine.
        O piatră?
        Un bilet.
        Ce scria?
        Nimic. Scria "vineri".
        @b_radio
        Cooperativa de reparații. Inginerul Stan, din strada Sălciei.
        E gata radioul. Am găsit un șoarece în el.
        Viu?
        Își făcuse cuib pe unde scurte. E mai informată decât noi doi.
        Las-o acolo.
        @b_school
        Liceul. Familia Ionescu, vă rog.
        Băiatul mai mare a scris că are cartoful ochi "ca să vadă unde am ajuns".
        Are imaginație.
        I-am pus zece și am ars caietul. Spuneți-i că a fost foarte bine.
        @b_wedcake
        Brutăria. Domnișoara Dinu, croitoreasa.
        În legătură cu tortul de nuntă al prietenei. Putem face un etaj.
        Și celelalte două?
        Carton. Pictat. De la a treia masă încolo nu se vede.
        Și la primele două mese?
        Acolo pui oficialii. Ei sunt obișnuiți.
        @b_grave
        Primăria, starea civilă. Azilul de bătrâni.
        Conform actelor noastre, domnul Aurel a decedat în 1978.
        Stă lângă mine. Mănâncă ciorbă.
        Va trebui să vină să declare asta personal.
        Că trăiește?
        Cu doi martori.
        @b_hair
        Croitoreasa. Doamna Văcaru, acasă.
        Doamnă, blana a fost lărgită cu patru centimetri.
        A intrat la apă.
        Sigur, doamnă. Toate blănurile intră la apă pe strada dumneavoastră.
        @b_piano
        Restaurantul Carpați. Liceul, sala de muzică.
        Pianistul nostru are pneumonie. Ne împrumutați unul?
        Un pianist?
        Merge și un copil. Delegația știe un singur cântec, și bate din palme tot timpul.
        @b_key
        Blocul A4. Pompierii. Nu arde nimic.
        Mi s-a închis ușa cu cheia înăuntru.
        De unde sunați?
        De pe hol. În prosop.
        E urgent?
        Sunt minus douăsprezece grade, tovarășe.
        Aducem scara. Și încă un prosop.
        @b_boots
        Garnizoana, intendența. Alimentara.
        Avem șase sute de cizme stângi.
        Eu am nouă sute de conserve de fasole.
        Și?
        Nimic. Voiam și eu să-i spun cuiva.
        @b_clock
        Gara. Cooperativa de reparații.
        S-a oprit ceasul mare.
        La cât?
        Patru fără zece.
        Deci arată bine de două ori pe zi. Mai des ca trenurile.
        @b_sock
        Azilul de bătrâni. Croitoreasa, vă rog.
        Doamna Aurora vrea să-i strâmtați rochia de mireasă.
        Se mărită?
        Zice că nu se știe niciodată. Are optzeci și unu de ani, are timp.
        Spuneți-i că joi. Îi pun și buzunare.
        @b_bus
        Telefon public, piața. Primăria, transporturile.
        Patrul n-a mai venit de luni.
        Patrul s-a desființat.
        Atunci de ce e coadă în stație?
        E coadă? La ce?
        Nu știe nimeni. Se tot lungește.
        @b_zoo
        Liceul. Primăria, cultura.
        Am vrea să mergem la grădina zoologică cu clasa a cincea.
        Mai are un singur lup.
        Ajunge pentru clasa a cincea.
        Duceți-i ceva. Nu un copil.
        @b_bell
        Părintele Iustin. Cooperativa de reparații.
        Mi s-a rupt frânghia de la clopot. Aveți unsprezece metri de frânghie?
        N-avem voie să vindem frânghie la biserici, părinte.
        Atunci împrumutați-o unui om care are de întins o sfoară de rufe foarte lungă.
        Pentru câte cămăși?
        Una. În fiecare duminică.
        @b_stats
        Primăria, statistica. Combinatul, vă rog, biroul Directorului.
        Cifra de producție pe noiembrie e aceeași ca pe octombrie.
        Suntem constanți.
        E aceeași pagină. Are o urmă de cafea pe ea.
        Atunci adăugați și cafeaua la cifră.
        @b_heat
        Blocul B2, domnul Costea. Primăria, termoficarea.
        Am nouă grade în dormitor.
        Regulamentul prevede paisprezece.
        I-am citit regulamentul. Tot nouă are.
        Între noi fie vorba, nea? Cărbunele s-a dus afară, să plătească palatul. Pune-ți încă o căciulă.
        @b_flat
        Tipografia. Telefonul public din piață. Mă așteaptă frate-meu acolo.
        Ai luat apartamentul?
        Am luat un număr. Sunt al patru sute unsprezecelea.
        Și primul cine e?
        Câinele Primului Secretar. Pe bune. E pe numele câinelui. Asta-i comunismul lor: câinele e înaintea noastră.
        @b_choir
        Liceul. Cinematograful Patria.
        Ne trebuie sala pentru spectacolul omagial. Patru sute de copii, unsprezece poezii.
        Toate despre aceeași persoană?
        Una e despre recoltă. El stă în mijlocul ei.
        Zi-le celor mici să mormăie. Dacă mormăi, seamănă a colind, și Dumnezeu nu-și dă seama pentru cine e.
        @b_sugar
        Pană, de acasă. Brutăria, biroul din spate.
        Voiai zahăr.
        Vreau orice, domnu' Pană. Coc cu aer.
        Zece kile. Pe sac scrie "ciment". La schimb cu patruzeci de pâini pe săptămână, înainte de deschidere.
        Patruzeci! ...Măcar e alb?
        Mai alb ca cimentul.
        @b_tyre
        Radu Stan. Gara, obiecte pierdute.
        Am pierdut patru cauciucuri.
        Când?
        Marțea viitoare.
        Atunci se găsesc miercuri. Două sute de lei bucata. Mașina o aduci tu.
        @b_blood
        Policlinica. Carpațiul, șeful de sală.
        Sunteți donator, tovarășe. Vi se dă bon de friptură pentru asta.
        Știu. Am mâncat unsprezece.
        Ați donat sânge de unsprezece ori luna asta?
        Verișorii mei au donat. Eu cumpăr bonurile. E mai ieftin ca la piață, și e în sânge.
        @b_tooth
        Croitoreasa. Policlinica, cabinetul stomatologic.
        Mă doare o măsea, domnule doctor.
        N-am anestezic, domnișoară. Dar îmi lipsește un nasture la fiecare halat.
        Vin cu ac și ață.
        Și eu merg încetișor.
        @b_perm
        Carpațiul, garderoba. Croitoreasa.
        A lăsat cineva un palton cu unsprezece linguri în el.
        Ale cui linguri?
        Ale noastre.
        Și paltonul?
        Foarte bun. Îl puteți strâmta cu un om?
        @b_moon
        Căminul studențesc. Liceul, observatorul.
        E adevărat că vineri e eclipsă?
        Nu.
        Ziarul zice că s-a anulat.
        Atunci e adevărat că urma să fie.
        @b_dance
        Cinematograful. Căminul studențesc.
        Sâmbătă, după film, las sala deschisă o jumătate de oră. Din greșeală.
        O să fie și muzică, din greșeală?
        E o bandă în aparat. Nu știu cum a ajuns acolo. Scrie "Beatles" pe ea.
        Venim și noi cu greșelile noastre.
        @b_bridge
        Cazane. Primăria, permisele de frontieră.
        Vreau un permis de pescuit la Dunăre.
        Ce prinzi în decembrie?
        Crap.
        Și pe care mal îi place crapului?
        Pe celălalt. Ca la toată lumea.
        @b_truck
        Brutăria. O interurbană la Orșova, vă rog. Șoferul nostru cu făina.
        Cum e drumul?
        Zăpadă și trei controale. Bagă baioneta în saci.
        Atunci pune-l după drojdie. Drojdia n-o înjunghie nimeni. Barca e la patru.
        Zi-i să nu mai strănute.
        @b_ink
        Liceul. Tipografia, vă rog.
        Aveți o matriță pentru un test la matematică?
        Câte exemplare?
        Trei sute. Nu e matematică. E o singură propoziție. Aș vrea să fie în buzunarul fiecărui palton până vineri.
        Care e propoziția?
        "Vă e cald?"
        @b_type
        Ziarul. Cooperativa de reparații, vă rog.
        Am nouă mașini de scris de dus la Miliție, pentru mostra anuală.
        Pe formular văd numai opt, domnișoară Rusu.
        A noua e timidă. Ai putea s-o pierzi tu? Cam o lună?
        Eu mereu pierd câte ceva.
        @b_wal
        Azilul de bătrâni. Telefonul public din piață. Trebuie să fie un băiat acolo.
        Tu ești nepotul sorei-șefe? Ascultă, copile.
        Da.
        Nucile coapte sunt în pod. Un sac. N-a mâncat de duminică, du-i ciorbă.
        E greu?
        Are nouăsprezece ani. Noaptea plânge. Să mergi încet pe scări.
        @b_jam
        Croitoreasa. Părintele Iustin, vă rog, la casa parohială.
        Părinte, nu mai am loc pe rafturi. Primiți niște borcane?
        Ce-i în ele?
        Dulceață de gutui. Două borcane. Unul are febră.
        În clopotniță e uscat. Adu-le în timpul slujbei, când se uită toată lumea în pământ.
        @b_realjam
        Ionescu. Alimentara, vă rog.
        Aveți borcane?
        Goale?
        Goale. Fac magiun de prune, și nici capace n-am.
        Am nouă sute, cu fasole în ele. Mâncați fasolea.
        @b_dog2
        Pompierii. Postul de Miliție.
        Am pierdut furtunul.
        L-ați pierdut?
        A fost rechiziționat. De niște oameni în haine de piele. Au semnat "Furtunul".
        Ce le trebuie furtun de pompieri?
        Nu păreau să se ducă la un incendiu.
        @b_queue2
        Piața, telefonul public. Blocul B2, doamna Popa.
        Coboară, e coadă.
        La ce?
        N-a întrebat nimeni. Dar e liniște, și toți se uită unii la alții.
        Cum adică se uită?
        În ochi.
        @b_sing
        Căminul studențesc. Părintele Iustin.
        Părinte, știți versurile de la colindele vechi? Toate strofele?
        Pe toate. De ce?
        Vrem să cântăm sub Comitetul Județean. O sută de inși, sau mai mulți. Dacă vor să aresteze un colind, n-au decât.
        Începeți în fa. În fa poate oricine.
        @b_law
        Liceul, cancelaria. Căminul, vă rog.
        La socialism științific n-a venit nimeni azi.
        Au fost bolnavi, dom' profesor.
        Toți nouăzeci?
        Aceeași boală, dom' profesor. Izbucnește joi, în piață, la cinci.
        ...Simt că mă ia și pe mine.
        @b_leather
        Carpațiul. Inspectoratul, vă rog.
        Domnii dumneavoastră și-au uitat la garderobă unsprezece haine de piele.
        Uitat?
        Au plecat acasă în pulovere. Au întrebat dacă n-avem căciuli.
        @b_flag
        Croitoreasa. Ziarul, vă rog.
        Mi-au venit azi trei oameni cu aceeași modificare.
        O rochie?
        Un steag. Toți vor să le tai mijlocul.
        ...Cât iei pentru asta?
        Nimic. E doar o gaură.
        @b_ant
        Cooperativa de reparații. Blocul A4, telefonul de pe hol.
        Știi câte antene am întors azi?
        Încotro?
        Spre Belgrad. Arată Timișoara. Se văd tancurile din atelier, color, și eu n-am televizor color.
        Vin și eu.
        #h1
        Ana ți-a păstrat jumătate din pâine și se preface că e mai mult de jumătate. Vrea să-i povestești despre voci.
        "E ca la radio?" întreabă. "E ca în filme?"
        Povestește-i de afișul cu aspirina | Râde până trebuie să se așeze. Copilul protestează.
        Spune-i că n-ai voie să vorbești | "De pe acum?" zice. Împăturește hârtia de la pâine până se face foarte mică.
        #h2
        Doamna Popa, de alături, intră fără să bată, adică așa bate ea. Are un ou fiert, învelit într-o batistă.
        "Pentru ăl mic. Găina mea nu e declarată, așa că n-ai văzut niciun ou."
        Primește oul | Ana îl mănâncă cu ochii închiși. Îi ia zece minute.
        Dă-i 15 lei pe el | Doamna Popa ia banii, jignită, și se întoarce cu al doilea ou, furioasă.
        #h3
        Gogu Pană, de la alimentară, te așteaptă pe scări cu un pachet care se străduiește să nu arate a pachet.
        "Ai urechi bune, vecine", zice. "Urechile bune trebuie hrănite." Știe. Sigur că știe.
        Ia carnea | Ceafă de porc. Mirosul trece prin tot blocul, și tot blocul amuțește.
        Cumpăr-o cinstit, 35 de lei | "Cinstit!" zice Pană. Își notează cuvântul, atât îi place.
        Trimite-l la plimbare | Îl auzi coborând, etaj cu etaj, fără să bată nicăieri.
        #h3b
        Alimentara are gestionar nou. A pus în vitrină afișul cu șunca, foarte bine luminat.
        Doamna Pană stă în fața lui, în papuci. Se uită la tine, zice bună seara și rămâne acolo.
        Zi și tu bună seara | Ana a văzut de la geam. Nu întreabă nimic.
        Strecoară-i 20 de lei în buzunar | Îi găsește înainte să ajungi la scări. Nu se întoarce.
        #h4
        Ana nu poate să doarmă. Vrea să-i pună copilului un nume în noaptea asta, să nu se ia curentul și să nu-l mai vadă în minte.
        Are două liste. I-a tăiat pe toți cei care apar la televizor.
        "Ilinca, dacă e fată" | "Ilinca", zice, și așteaptă. "A dat din picior. Asta e semnătură."
        "Matei, dacă e băiat" | "Matei", zice, și așteaptă. "A dat din picior. Asta e semnătură."
        "Mai bine nu. Poartă ghinion" | Împăturește amândouă listele și le pune în sertar, lângă cartele.
        #h5
        Nu e lumină. Nu e nici gaz. Stați în bucătărie, în paltoane. Sub pat e un radio, și în el un om din München care citește știrile ca și cum ar fi știri.
        "Doar un minut", zice Ana. "Cu pătura deasupra."
        Ascultă, sub pătură | Vocea vine și pleacă, ca un far. Berlin, Praga, Sofia. Ana le numără pe degetele tale.
        Lasă-l închis | Stați pe întuneric și-l auziți oricum, prin perete, de la domnul Costea.
        #h6
        Ana a leșinat pe scări. Au adus-o sus două femei. Una din ele a lăsat un borcan pe masă, și niciun nume.
        E dulceață de gutui. Chiar e dulceață de gutui.
        Dă-i Anei dulceața | O mănâncă din borcan, cu degetul. "Cine face așa ceva în decembrie?" zice.
        Vars-o în chiuvetă | Ana se uită la chiuvetă, apoi la tine, destul de mult timp.
        #h7
        Ghete la ușă de Moș Nicolae, deși nu e voie. Ana ți le-a lustruit pe ale tale.
        Într-una e o portocală. La restaurant se vinde cu două pachete de Kent bucata. Ana jură că nu e de la ea. Tu juri că nu e de la tine.
        Împarte-o cu Ana | Pune coaja pe calorifer. Pentru o seară, casa miroase a altă țară.
        Trimite-o jos, lui Ionuț | Mama lui urcă să întrebe ce e și dacă se mănâncă pe dinafară.
        #h8
        Febra a scăzut, dar pe hârtia doctorului scrie ampicilină, iar pe hârtia farmaciei scrie că nu este.
        Un om de la coadă are o cutie. Vrea 70 de lei sau 2 pachete de Kent.
        Dă-i 70 de lei | Îi numără de două ori și adaugă o lămâie, din remușcare.
        Plătește cu 2 Kent | Întâi miroase pachetele, ca pe niște flori.
        Descurcă-te fără | Stai treaz cu un prosop ud și numeri între respirațiile ei.
        #h8b
        Duminică liniștită. Anei îi sunt atât de reci picioarele, încât a tricotat pentru ele ceva ce nu e nici șosete, nici pulover.
        Freacă-i picioarele și inventează o poveste cu marea | În poveste, marea e caldă. Asta e toată acțiunea.
        Dormi. Ai meritat | Visezi ace, și toate tremură.
        #h9
        Maiorul își trimite șoferul după tine. Nu la subsol, la biroul cu covor. Este și cafea. Cafea adevărată.
        "Ana ar trebui să nască la spitalul de partid", zice. "Acolo e apă caldă. Semnează aici. E o formalitate. Ai scrie doar ce auzi pe scara blocului."
        Semnează | Stiloul e foarte bun. Te lasă să-l păstrezi.
        "Scriu îngrozitor de urât, tovarășe maior" | Râde, pe bune, mult timp. "Așa scria și ultimul", zice.
        #h10
        Zăpadă până la geamurile de la parter. Între etajul doi și trei doarme pe scări un necunoscut, în pantofi de vară. Are cel mult optsprezece ani și o centură de armată.
        Ia-l înăuntru. O noapte | Mănâncă în picioare. Dimineața nu mai e, și a spălat farfuria.
        Lasă-i o pătură | Dimineața, pătura e împăturită pe preșul tău.
        Sună la Miliție | Îl duc jos cu blândețe. Asta e partea cea mai rea, cu câtă blândețe.
        #h11
        Tot blocul doarme, și sub fiecare ușă e o dungă de lumină. Omul din München nu mai citește. Dă o înregistrare. E o mulțime, și apoi nu mai e o mulțime.
        Ana ține geanta cea mică pe genunchi.
        "Mergem la maică-ta, la țară" | Întrebi de autobuz. Nu e niciun autobuz. Banii îi păstrează.
        "Rămânem. Ținem ușa închisă" | Scoate un singur lucru, căciulița cea mai mică, și nu-i mai dă drumul.
        Coboară la domnul Costea. Sunt toți acolo | Unsprezece oameni în jurul unui radio. Nu salută nimeni pe nimeni. Cineva îți face loc.
        #h12
        Omul Maiorului te conduce acasă, fără o vorbă, până la ușă. Acolo își scoate pălăria în fața Anei.
        "Am și eu una", zice, uitându-se la burta ei. "Are patru ani." Pare mirat că a spus-o.
        Întreabă cum o cheamă | "Ana", zice. Apoi pleacă, destul de repede.
        Închide ușa | Îl auzi cum stă acolo. Apoi îl auzi cum nu mai stă.
        #h13
        Ana e trează. Nu doarme nimeni în tot orașul. Stă la geam, în paltonul tău urât.
        "Mâine, orice ți-ar spune ăia să faci acolo", zice, "fă un singur lucru pe care să i-l poți povesti ăstuia."
        "Îți promit" | Îți întinde degetul mic. Trebuie să dați mâna pe el.
        "Vreau doar să trecem cu bine" | "Știu", zice. "Și asta e ceva de povestit."
        #q1
        O încăpere sub nivelul străzii. O lampă, o masă, două scaune, dintre care unul e cald. Maiorul Dobre îți citește dosarul și dă paginile cu degetul ud.
        "S-au spus lucruri pe liniile tale, și a trebuit să le aflu de la oamenii mei. Ești surd sau obosit?"
        "Obosit, tovarășe maior. Mi-e nevasta bolnavă" | "Atunci avem grijă să ai mai puține pe cap. Bani, de exemplu."
        "N-am înțeles bancul" | Ți-l explică. Asistentul îl ajută la explicat.
        "Ascultam o linie mai importantă" | Ridică ochii. "Zău?", zice, și notează, încet. S-ar putea să fie adevărat. Nu-și dă seama.
        #q2
        "Hai să vorbim despre tuse", zice Maiorul. "Oamenii mei spun că la Centrală e un aer îngrozitor."
        Toarnă un pahar cu apă și-l pune unde nu ajungi.
        "E praful. Perdelele sunt de pe vremea regelui" | "Ai grijă cu cuvântul ăsta", zice. Dar i se mișcă un colț al gurii.
        Nu spune nimic | E o tăcere lungă. O plătești tu.
        Oferă-i țigările tale | Le ia, pe toate, și ia și bricheta.
        #q3
        "Ți-o fac ușoară", zice. "Dă-mi pe cineva. Pe oricine. Dosarul are nevoie doar de o pagină nouă."
        Întoarce puțin lampa, cum ai îndrepta un tablou.
        "Profesorul. Harap. Scrie" | Notează numele. Durează trei secunde. Nu știai că o să fie atât de scurt.
        "Gestionarul. Pană" | "Toți mi-l dau pe Pană", oftează. "Devine jenant."
        "Eu nu știu decât numere, tovarășe maior" | "Atunci numără", zice.
        #q4
        De data asta e alt scaun, mai scund. Maiorul mănâncă un măr. Te uiți la măr.
        "Ce zice nevastă-ta despre cozi?"
        "Că sunt lungi și foarte disciplinate" | Taie o felie și ți-o întinde pe cuțit. Nu ești sigur dacă ai câștigat.
        "Pe nevastă-mea s-o lăsați în pace" | Pune mărul jos, ca să aibă amândouă mâinile libere.
        "Plătesc eu ce mi-a scăpat" | "Ce modern", zice. Deschide un sertar, să știi unde să-i pui.
        #q5
        "După părerea ta", întreabă Maiorul, "panoul ăla al tău e o mașină sau e oameni?"
        Lampa bâzâie. E aceeași notă ca la centrală.
        "O mașină, tovarășe maior" | "Bun. Mașinile nu se satură de treabă. Se înlocuiesc."
        "Oameni" | "Nu", zice, răbdător, și-ți arată care e diferența.
        "E ce aveți dumneavoastră nevoie să fie" | "Am nevoie să fie mai ieftin", zice.
        #q6
        Pune o bandă. E vocea ta. Bună seara, Centrala. Bună seara, Centrala. Bună seara.
        "Ascultă-l", zice Maiorul. "Nu ți se pare că ascunde ceva?"
        "Mi se pare că e răcit" | O mai pune o dată. Dă din cap, fără să vrea.
        "Mi se pare că îl înregistrați" | "Ce ureche", zice. Vorbește de cea pe care o ține în mână.
        "O să se îndrepte" | "O să înceapă", zice Maiorul, "prin a contribui la repararea acestui magnetofon."
        #rooster
        Șase dimineața. Nu te-au dus acasă, te-au adus aici, în încăperea de sub stradă. Maiorul ține un manifest de un colț, de parcă ar fi un pește.
        "Cerneală mov. 'Cocossul', cu doi s. Oricine o fi, lucrează noaptea și are o mașină care tipărește. Ei? Cine e Cocoșul?"
        "Harap, profesorul" | Îl ridică înainte de prânz. Joi apare totuși un manifest nou. Maiorul nu-ți mulțumește.
        "Lidia Rusu, de la ziar" | Găsesc cerneală neagră și cerneală mai puțin neagră. O țin oricum două zile, să fie temeinici.
        "Tudor, de la cinematograf. Biletele" | "Unsprezece ani de bilete", zice Maiorul, încet. Numără o sută de lei pe masă. E cea mai bine plătită propoziție din viața ta.
        "N-am recunoscut pe nimeni, tovarășe maior" | "Păcat", zice. "Îmi pusesem atâtea speranțe în urechile tale."
        #fuse
        Telefonul negru. E Dobre. La el arde ceva, după sunet e hârtie.
        "Operatorule. E o manetă roșie în spatele scaunului. O tragi, și tot orașul amuțește. Nimeni nu mai sună pe nimeni. Fă asta, și dosarul tău intră în foc cu al meu. N-o să știe nimeni niciodată ce mi-ai scris."
        Trage maneta | Patruzeci de becuri se sting, de la stânga la dreapta. E foarte liniște. N-ai mai auzit niciodată camera asta fără voci.
        Închide. Aprinde toate liniile deodată | Bagi în priză tot ce ai. Patruzeci de linii, și toate vorbesc în același timp. Sună ca o stradă.
        "Aduceți-mi dosarul, tovarășe maior. Vreau să-l citesc" | O tăcere lungă. "Tu da, nu-i așa?" zice. Îl lasă pe trepte, legat cu sfoară. E mai gros decât credeai.
        #e_dead
        APARTAMENTUL RECE
        Au dus-o pe Ana la spitalul județean într-o marți, cu duba de pâine. Ai voie să suni la patru.
        La patru sună ocupat. Știi mai bine decât oricine din oraș ce înseamnă asta și ce nu înseamnă.
        Trăiește. O să trăiți amândoi. Dar căciulița rămâne în sertar, iar revoluția, când vine, trece cântând pe sub geamul vostru, și voi o ascultați amândoi prin sticlă.
        #e_arrest
        CANALUL
        A patra oară nu mai e nici masă, nici lampă. E un camion.
        După Anul Nou, un paznic care nu mai știe al cui paznic e deschide o poartă și zice că puteți pleca toți acasă. Mergi pe jos două zile.
        Îți deschide Ana, cu un copil în brațe care se uită la tine cum te uiți la un străin, politicos. Tu zici: Bună seara. Centrala. Și copilul râde.
        #e_informer
        ANGAJATUL LUNII
        Pe 22 decembrie, pe la prânz, un elicopter alb se ridică de pe un acoperiș din București. Până seara, nimeni nu mai susținuse niciodată pe nimeni.
        Ai păstrat stiloul. În primăvară te sună Dobre, dintr-un birou cu plante. E la import-export acum. Ți-a admirat mereu urechea.
        Copilul e sănătos, casa e caldă. Pe scara blocului lumea zice bună seara și apoi tace până treci. Auzi fiecare cuvânt.
        #e_file
        DOSARUL
        Pe 22 decembrie, pe la prânz, un elicopter alb se ridică de pe un acoperiș din București. Copilul s-a născut cu patru ore mai devreme, la lumina lumânărilor, cu jumătate de oraș cântând afară.
        Îți citești dosarul la masa din bucătărie. Are 214 pagini. A scris despre tine domnul Costea. A scris Nelu. A scris și Tanti Veta, unsprezece ani: "Operatorul nu aude nimic. Pun mâna în foc."
        Pagina aia i-o citești Anei, de două ori. Cu restul aprinzi soba.
        #e_free
        LINIE LIBERĂ
        Pe 22 decembrie, pe la prânz, un elicopter alb se ridică de pe un acoperiș din București. În Valea Rece nu vede nimeni, pentru că toți sunt în piață, cu mâinile goale, și apoi cu ciorbă în ele.
        Colonelul zice că ordinul n-a ajuns la el. Era ceva în neregulă cu linia.
        Ana vine acasă pe sanie, cu o boccea în paltonul tău urât. Oameni pe care nu i-ai văzut niciodată te opresc pe stradă, te aud zicând bună dimineața, se fac albi la față și apoi te iau în brațe. Știu vocea.
        #e_blood
        ORDINUL A TRECUT
        L-ai legat. A durat o secundă și jumătate, o fișă roșie și una albă.
        Pe 22 decembrie, pe la prânz, un elicopter alb se ridică de pe un acoperiș din București, și s-a terminat. Se terminase și în zori, când au tras în piață, numai că Valea Rece n-aflase.
        Copilul se naște în dimineața aceea. La brutărie sunt unsprezece lumânări. Ana nu întreabă niciodată cine a fost la panou în noaptea aia. Zice: "Ai făcut ce ți-au spus." O zice cu blândețe.
        #e_dark
        N-A AUZIT NIMENI NIMIC
        Ai tras maneta. Toată noaptea, Valea Rece a tăcut ca o fotografie, și fiecare geam a crezut că e singurul treaz.
        Pe 22 decembrie, pe la prânz, un elicopter alb se ridică de pe un acoperiș din București. Afli la cinci după-amiaza, de la un om care vinde vestea pe o țigară.
        Ana și copilul sunt bine. Nu există niciun dosar. Nu există absolut nimic care să arate că ai fost vreodată acolo. În unele nopți stai treaz și aștepți să te sune cineva în privința asta.
        #e_through
        LA CAPĂTUL FIRULUI
        Pe 22 decembrie, pe la prânz, un elicopter alb se ridică de pe un acoperiș din București. Tu dormi pe scaun, cu căștile pe urechi.
        N-ai fost erou, și n-ai fost nici celălalt lucru, sau nu mai mult decât alții. Ai păstrat jumătate din pâine. Ai tușit, uneori.
        Seara, Ana sună la Centrală, de la maternitate. "Eu sunt", zice. "Mai zi o dată. Zi cum spui tu." La început nu poți. În spatele ei, cineva foarte mic se plânge conducerii.
        @c_lift
        Blocul A4. Cooperativa de reparații, vă rog. E vorba de lift.
        S-a blocat liftul între patru și cinci.
        E cineva în el?
        Domnul Petrescu. De ieri.
        Și ce zice?
        Că-i mai cald decât la el în casă.
        @c_statue
        Primăria. Cooperativa de reparații.
        Statuii din parc i-a căzut o mână.
        Care?
        Aia care arată spre viitor.
        Vă fac una nouă până vineri. Încotro să arate?
        ...Faceți-o băgată în buzunar.
        @c_cake
        Carpațiul, bucătăria. Brutăria.
        Îmi trebuie un tort de două sute de persoane.
        Din ce?
        Din lumânări. Până le sting pe toate, nu mai vede nimeni că nu-i niciun tort.
        @c_library
        Liceul, biblioteca. Tipografia, vă rog.
        Ne-ați trimis de patruzeci de ori aceeași carte.
        E volumul treizeci și unu.
        Elevii ar vrea ceva cu acțiune.
        Încercați indicele. Acolo se întâmplă multe.
        @c_twins
        Maternitatea. Primăria, starea civilă.
        Avem gemeni. Tatăl vrea să le zică Plan și Congres.
        Doi băieți?
        Două fete.
        Să mai doarmă o noapte pe asta. Și mama să ascundă stiloul.
        @c_umbrella
        Azilul de bătrâni. Gara, obiecte pierdute.
        Doamna Aurora și-a uitat umbrela în tren.
        Când?
        În 1944.
        Cum arăta?
        Neagră.
        O clipă... Are mâner cu cap de rață?
        @c_hen
        Blocul B2, doamna Popa. Miliția, vă rog. E vorba de o găină care nu-i a mea.
        Am o găină în balcon.
        A cui e?
        A nimănui. E în vizită.
        Ouă?
        Tovarășe sergent, musafirul e musafir. Nu-l întreb ce face.
        @c_snow
        Cinema Patria. Brutăria, vă rog.
        Aveți niște făină? Îmi trebuie zăpadă pentru scenă.
        Dacă aveam făină, domnule Tudor, făceam pâine.
        Și acum ce faceți?
        Zăpadă.
        @c_score
        Pompierii. Postul de miliție. E vorba de fotbal.
        Duminică, la fel ca anul trecut?
        Anul trecut ați pierdut.
        Arbitrul era locotenentul vostru.
        Tot el e.
        Atunci scrie că am pierdut și venim doar la bere.
        @c_exam
        Căminul studențesc. Policlinica. Îmi trebuie o scutire.
        Mâine am examen. Ce pot să fac până dimineață?
        La ce ai examen?
        La ateism științific.
        Atunci Dumnezeu cu tine. Îți scriu bronșită.
        @c_shoes
        Alimentara numărul cinci. Garnizoana, intendența.
        Tovarășe, în legătură cu cele șase sute de cizme stângi.
        Da?
        Un camion tocmai a descărcat aici șase sute de drepte.
        Nu mișcați. Nu spuneți nimănui. Vin acum.
        @c_mushroom
        Familia Ionescu. Policlinica, și repede.
        Bărbatu-meu a mâncat o ciupercă.
        Din pădure?
        De pe perete. Din baie.
        Și cum se simte?
        Întreabă dacă mai e una.
        @c_census
        Primăria, recensământul. Blocul B2, telefonul de pe hol.
        Câte persoane locuiesc la apartamentul unsprezece?
        Oficial?
        Oficial.
        Trei.
        Și la ora mesei?
        Niciuna. Nu există oră a mesei.
        @c_talks
        Blocul A4. Atelierul de reparații. E vorba de radioul meu.
        Noaptea vorbește singur.
        Și ce spune?
        Că el e un geniu. L-am scos din priză și tot spune. A intrat boșorogul în fire.
        Ăla-i radioul vecinului, nene.
        Asta zic și eu. E la toată lumea.
        @c_slice
        Cazanele. Brutăria, vă rog. Sunt în pauză.
        A mai rămas pâine pentru tura de noapte?
        Am portrete. Au trimis patruzeci, pentru vitrină.
        Și pâine?
        Dacă s-ar putea tăia felii din el, tovarășe, tot orașul era gras până acum.
        Pune-mi una deoparte. O pâine, zic.
        @c_string
        Telefon public, piața. Căminul studențesc. Băiatul meu stă la etajul doi.
        A ajuns pachetul?
        A ajuns, tată. Desfăcut, dar a ajuns.
        Și cârnatul?
        Mi-au lăsat sfoara. Hoții ăștia cu carnet de partid ar fura și mirosul, și după aia ar vrea și aplauze.
        Fierbe sfoara. Am frecat-o cu usturoi.
        @c_teeth
        Azilul de bătrâni. Domnul Pană, acasă, vă rog.
        Domnule Pană, bătrânii au făcut o chetă.
        Cât s-a strâns?
        Unsprezece dinți de aur. Pe ei vrem o masă ca lumea pentru treizeci de oameni. Ciorbă, și ceva ce a avut mamă.
        ...Țineți-vă dinții, doamnă. Vă trimit o căruță. Și nu m-ați sunat.
        @c_oranges
        Gara. Carpațiul, ușa de la bucătărie.
        Vagonul nouă are o gaură.
        Și ce curge din el?
        Portocale. De export. Până la miezul nopții pot să cadă două lăzi, pe un cartuș de Kent.
        Să cadă încet.
        @c_nobody
        Cooperativa de reparații. Telefonul public din piață. O să zică că-l cheamă Nimeni.
        Dumneata ești Nimeni?
        Da' cine altcineva?
        Patru tuburi de televizor color. Două mii toate, sau o cutie de viteze.
        Ce fel de cutie de viteze?
        Din aia cu viteze.
        @c_pump
        Cooperativa de reparații. Căminul studențesc, vă rog. Băiatul cu ochelari.
        E gata pompa.
        Ține aerul?
        O oră. Dunărea se trece în patruzeci de minute, dacă nu te oprești la mijloc să te gândești.
        De gândit m-am gândit deja.
        @c_moon
        Telefon public. O interurbană la Orșova, vă rog. Nevasta ecluzierului.
        E de serviciu duminică bărbatul dumneavoastră?
        Până la șase.
        Soră-mea și ăla micu' o să fie în stuf la cinci. El trebuie doar să se uite la lună.
        Lui i-a plăcut luna dintotdeauna.
        @c_plate
        Liceul, sala de desen. Cinema Patria.
        Mai aveți ruloul ăla de afișe?
        Ce lipiți?
        Ceva ce nu pot semna. Cincizeci de foi, noaptea, pe fiecare ușă din strada Morii. Un singur desen: o farfurie goală.
        Las loc de titlu?
        N-are nevoie.
        @c_mild
        Farmacia de noapte. Ziarul, vă rog. Domnișoara Rusu.
        Aveți o greșeală la starea vremii.
        Unde?
        Scrie "blândă".
        Știu, dragă. Am scris-o cu două paltoane pe mine.
        @c_sack
        Brutăria. Părintele Iustin, vă rog.
        Părinte, mi-a rămas un sac.
        De făină?
        De nuci coapte. Stă după cuptor de marți, și acum a început să cânte.
        Înseamnă că-i mai bine. Adu-l pe înserat. Și învață-l să fredoneze.
        @c_quinces
        Familia Ionescu. Doamna Olaru, vă rog.
        Tanti Veta, cât se fierb gutuile?
        Care gutui, maică?
        Gutui. Fructele. A găsit soacră-mea patru.
        A! ...A, din ALEA. O oră, maică. Doamne ferește. O oră.
        @c_chairs
        Cazanele. Părintele Iustin.
        Părinte, ați sfinți un scaun?
        Ce fel de scaun?
        Două sute. Joi dimineață le punem în fața Comitetului și ne așezăm pe ele.
        Eu sfințesc oamenii. Scaunele se descurcă.
        @c_dignity
        Căminul. Liceul, cancelaria.
        Domnule profesor, cum se scrie "demnitate"?
        Pentru ce?
        Pentru un cearșaf. Șase, cusute unul de altul. Vineri îl ducem pe strada Morii, tot căminul.
        ...Începeți cât mai din stânga. E mai lung decât credeți.
        @c_platform
        Gara. Blocul A4, vă rog, nevasta mea. N-am voie la telefonul ăsta.
        Doarme băiatul?
        Doarme. Unde ești?
        Pe peron. A venit gol trenul de Timișoara. Pe o parte n-are niciun geam, iar mecanicul stă pe scară și nu vorbește.
        Vino acasă. Atât, vino acasă.
        @c_loaves
        Brutăria. Policlinica, vă rog.
        Ni s-a dat ordin să coacem patru mii de pâini pentru garnizoană.
        Pe când?
        Pe mâine. Garnizoana are două sute de oameni.
        ...Și atunci cine mai vine?
        Asta voiam să vă întreb eu.
        @c_hat
        Azilul de bătrâni. O interurbană la Cluj, pentru doamna Aurora. O să strige. La Cluj strigă mereu.
        Ilie? Vorbește mai tare, îmi țin degetul în urechea cealaltă!
        Și aici e lumea în piață, bunico! Pentru Timișoara! Studenți, muncitori, toți!
        Ai căciulă pe cap?
        Bunico!
        Dacă tot faci treaba asta, fă-o cu căciula pe cap.
        @c_red
        Primăria. Comitetul Județean.
        Am rămas fără pânză roșie.
        Luați din rezervă.
        Rezerva a fost tăiată. La metru.
        Ce să facă lumea cu atâta pânză roșie?
        Lipsește și niște galben. Și niște albastru.
        @c_bill
        Carpațiul. Reședința Văcaru, vă rog.
        Doamnă, nota dumneavoastră a ajuns la unsprezece mii de lei.
        Trimiteți-o la Combinat.
        Combinatul a trimis-o înapoi.
        Atunci trimiteți-o la Județ.
        Județul întreabă dacă puteți plăti în seara asta, doamnă. Cu bani gheață. Întreabă pe toată lumea.
        @c_eternal
        Ziarul. Liceul, vă rog. O chestiune de gramatică.
        Cum e trecutul de la "veșnic"?
        N-are.
        O să trebuiască să aibă.
        @c_frozen
        Pompierii. Policlinica.
        Ne-au dat ordin să umplem mașina și s-o îndreptăm spre piață.
        Arde ceva în piață?
        Eu nu văd nimic. Sunt oameni.
        Și ce faceți?
        Am raportat că a înghețat pompa. Stau lângă ea și o țin de mână.
        @c_gate
        Garnizoana, popota. Brutăria.
        Puteți trimite de-acum pâinea la poarta din spate?
        De ce?
        Băieții din față n-au voie să vorbească cu nimeni. Se uită la fata voastră ca la o fereastră.
        Atunci o trimit de două ori pe zi.
        @c_bandages
        Telefon public, piața. Farmacia de noapte.
        Aveți bandaje?
        Câte?
        Toate. Pentru joi.
        De unde știți că joi o să fiți răniți?
        Nu știm. Suntem doar oameni gospodari.
        @c_prague
        Ziarul. O linie internațională, Praga, ziarul-frate. Autorizația K-204.
        Tovarăși! Câteva rânduri despre realizările voastre de luna asta?
        A demisionat guvernul.
        ...Despre agricultură aveți ceva?
        A demisionat și ea.
        @c_collar
        Doamna Văcaru. Internațional, Viena, blănarul. Autorizație? Am eu glas de femeie cu autorizație?
        E gata gulerul meu?
        Da, doamnă. Vi-l trimitem?
        Doamne ferește, nu. Țineți-l acolo. Vin eu personal după el.
        @c_wolf
        Primăria, secția cultură. Carpațiul.
        Ce faceți cu oasele?
        Ciorbă.
        Și după ciorbă?
        Altă ciorbă. De ce?
        A sunat grădina zoologică. Întreabă lupul.
        @c_beard
        Liceul. Blocul B2, domnul Costea, vă rog.
        Domnule Costea, aveți barbă albă. Ne trebuie un Moș Gerilă la serbare.
        Și ce am de făcut?
        Împărțiți cadourile.
        Ce cadouri?
        De asta e bună barba. Copiii se uită la barbă.
        @c_control
        București, regulatorul de circulație. Gara Valea Rece.
        Unde vă e trenul de 23:10?
        A plecat la 23:10.
        În ce zi?
        Asta nu m-ați mai întrebat niciodată.
        @c_yard
        Blocul B2. Blocul A4, telefonul de pe hol.
        La voi e căldură?
        Zece minute, la șapte.
        La noi vine la șase. Dacă am fugi toți peste curte, am avea fiecare câte douăzeci.
        @d_sandu1
        Blocul A4. Nu, nu mă legați cu nimeni. Sunt mama lui Sandu.
        Are douăzeci și patru de ani. A spus un banc la telefon. Optsprezece luni, mi-au zis.
        Cineva trebuie să-l fi auzit. Mă tot gândesc cine era pe firul ăla.
        Lui îi plăcea de voi, cei de la Centrală. Zicea că aveți glasul obosit.
        Asta e. Bună seara.
        @d_sandu2
        Sandu, din blocul A4. Văr-miu, la cămin. O să fiu cuminte.
        Am unul nou.
        Nu.
        E cu un telefonist.
        Sandule!
        Aude un banc, și a doua zi tot nu l-a spus nimănui. Atât. Ăsta-i bancul.
        @d_lili1
        Blocul B2, etajul doi. Primăria, vă rog. Mă cheamă Lili. Știu ei.
        Bărbatu-meu e la Canal. Cui îi dau cizmele lui?
        A plecat fără cizme?
        A plecat fără nimic. Era într-o cabină telefonică.
        Lăsați-le la ghișeu. Scrieți-i numele înăuntru.
        Mi l-am scris și pe-al meu. Să știe de unde vin.
        @d_lili2
        Telefon public, piața. Blocul B2, nevastă-mea. Sunt treaz. Puteți mirosi receptorul.
        Lili, am o găină.
        Ce fel de găină?
        Întreagă. Cu cap.
        ...Vino acasă. E deschis.
        Vezi? Pentru găină e deschis.
        @d_pana1
        Familia Pană. Soția. Nu vreau niciun număr.
        Au sigilat pivnița. Au numărat borcanele, și pe urmă au mâncat unul.
        Nu cer nimic. La ora asta mă suna de la magazin. Am ridicat receptorul din obișnuință.
        Pot să mai stau puțin pe fir? Nu trebuie să spuneți nimic. Nu spuneți niciodată.
        @d_pana2
        Pană, de la Alimentara. Blocul B2, holul. E pentru doamna dumitale, nu pentru dumneata.
        Doamna Ana? Spuneți-i soțului că a venit un os. Are și ceva pe el.
        Domnule Pană, vă aude. El ne-a făcut legătura.
        Atunci bună seara și lui! Vedeți cât timp economisim?
        @d_pharm
        Telefon public, piața. Farmacia de noapte.
        Domnișoară, picăturile mele de inimă. Ca de obicei.
        Doamna care vă servea nu mai e aici.
        Și când se întoarce?
        E o listă cu personalul pe ușă. Nu mai e pe ea.
        @d_ducks1
        Interurban din Orșova. O femeie bătrână. Numărul 41, croitoreasa.
        Mihaela? N-a lătrat câinele.
        Sunt mama ei. Mihaela nu-i aici.
        A plecat?
        A ajuns până pe peron.
        ...Atunci bag câinele în casă.
        @d_ducks2
        Mihaela Dinu, din strada Sălciei. Astă-seară niciun număr. Doar cu dumneavoastră.
        Ați tușit, alaltăseară. Eu vorbeam despre rațe.
        M-am tot gândit. Așa tușești numai pentru cineva.
        Soția dumneavoastră are căptușeala ruptă la palton. A văzut-o toată scara. Spuneți-i să vină joi cu el. N-o costă nimic.
        @d_ducks3
        Internațional. Sună Viena, pentru numărul 41. Când sună ei nu trebuie autorizație, nu?
        Doamna Dinu? Am să vă transmit că au ajuns pantalonii.
        Amândoi cracii?
        Amândoi. Se usucă pe calorifer. Aici e cald toată ziua. Se tot duc să pună mâna pe el.
        @d_ducks4
        Internațional, Trieste. Numărul 38, inginerul Stan. Domnișoara zice că n-are multe monede.
        Radu? Eu sunt. Și aici e un râu.
        A sunat telefonul în noaptea aia, și pe urmă s-a oprit. Am crezut că-i greșeală.
        Eu eram.
        ...Ți-e cald?
        Am pantalonii tăi pe mine. Îmi sunt mari.
        @d_prof1
        Liceul. Ilie, îngrijitorul. Nu vreau niciun număr.
        Servieta profesorului e tot aici. Aia maro, cu o singură cataramă.
        Am deschis-o. Treizeci și una de compuneri, toate corectate. A pus zece la toată lumea.
        Le împart eu luni. Voiam doar să știe cineva.
        @d_prof2
        Căminul studențesc. Azilul de bătrâni, vă rog.
        Am auzit că domnul Aurel știe pe de rost poezia profesorului. Aia cu zăpada.
        O știe pe jumătate.
        Noi avem cealaltă jumătate. Ni-l dați la telefon?
        ...O clipă. Vrea s-o spună în picioare.
        @d_prof3
        Harap. Nu, în seara asta nu vreau pe nimeni altcineva. Aș vrea să vă dedic ceva.
        E o poezie foarte scurtă. Se numește "Tusea".
        "În miez de noapte a răcit un străin, și de aceea mai sunt aici." Asta e toată.
        Nu rimează. Sper să mă iertați. Nici dumneavoastră n-ați rimat.
        @d_prof4
        Cooperativa de reparații. Profesorul Harap.
        E gata tortul dumneavoastră.
        Mai cade "e"-ul?
        L-am ridicat. Acum stă puțin deasupra celorlalte.
        Lăsați-l acolo. A trecut prin multe.
        @d_veta1
        Cooperativa de reparații. Numărul 36, vă rog. Da, știu. Lăsați să sune.
        Bună seara. Bucătăria doamnei Olaru?
        Locuința e sigilată. Cine întreabă?
        Nimeni. E vorba de sarmale.
        Ce-i cu sarmalele?
        Dacă tot le mâncați, lăsați-le să stea până joi.
        @d_veta2
        Părintele Iustin. Cooperativa de reparații, vă rog.
        Cineva lasă borcane pe pragul doamnei Olaru. Goale, spălate.
        Câte?
        Nouăsprezece, până azi-dimineață.
        Cine le aduce, părinte?
        Cred că tocmai ce-a fost în ele.
        @d_veta3
        Veta, maică. În seara asta n-am niciun număr.
        Ar trebui să faci ceva cu tusea aia. Am lăsat un borcan la nevastă-ta. E miere. Chiar e miere.
        Nu-mi mulțumi. Cu urechea aia n-aud.
        @d_nurse1
        Maternitatea. Policlinica, personalul.
        Ne lipsește o asistentă.
        V-am trimis o înlocuitoare.
        E de la ferma de păsări.
        A fost un schimb de experiență.
        În fiecare seară numără copiii și mă întreabă care ouă. Dați-ne-o înapoi pe Ilinca.
        @d_nurse2
        Policlinica. Sora Ilinca. Pe dumneavoastră vă caut, o secundă.
        Soția dumneavoastră e cea cu paltonul urât? A așteptat azi patru ore aici și și-a cedat rândul de două ori.
        Am trecut-o prima în registru. Cu cerneală. Dacă întreabă cineva, acolo a fost dintotdeauna.
        @d_provo
        Inspectoratul. Telefonul public din gară. Da, ăla defect.
        Ne-a venit o notă despre tine.
        Despre mine? Dar sunt de-al vostru!
        Știu. Scrie că ai strigat "Moarte tiranului". E foarte bine scrisă.
        Dumneavoastră mi-ați zis să strig!
        Asta nu scrie în notă.
        @d_boy1
        Telefon public, piața. Blocul B2, vă rog. Nu știu numele. E apartamentul unde am spălat farfuria.
        Doamna cu paltonul urât?
        Cine e?
        Am mâncat în picioare la dumneavoastră în bucătărie. Mi-am găsit pantofi de iarnă.
        Ți-e cald?
        Sunt la mijlocul unei cozi, doamnă. Mai cald ca aici nu-i nicăieri.
        @d_boy2
        Postul de miliție. Garnizoana, ofițerul de serviciu.
        Băiatul ăla pe care vi l-am trimis. Și-a uitat centura aici.
        N-o să-i trebuiască.
        E în permisie?
        ...Păstrați centura, tovarășe sergent.
        @d_orange1
        Alo? Ionuț sunt. Cu TINE vreau să vorbesc.
        Am mâncat portocala. Mi-a luat două zile.
        Am pus sâmburii în ghiveciul cu ceapa. Mama zice că n-o să iasă nimic.
        Dacă iese ceva, jumătate e a ta. Ți-am scris numele pe partea aia.
        Nu știu cum te cheamă. Am scris "Centrala".
        @d_orange2
        Azilul de bătrâni. Alimentara, vă rog.
        Domnul Aurel ar vrea să știe cât costă o portocală.
        Nu există.
        Știe. I-a promis una unui copil, prin telefon. Anul ăsta el e Moș Gerilă.
        ...Spuneți-i lui Moș Gerilă că am o lămâie. Am putea s-o vopsim.
        @d_valve1
        Cazanele. Primăria, starea civilă.
        Am două nume pentru dumneavoastră. Moga Vasile. Lupu Ion.
        Avansări sau decese?
        Ziarul zice avansări.
        Și dumneavoastră ce ziceți?
        Eu i-am spălat. Scrieți cealaltă.
        @d_valve2
        Policlinica, secția arși. Cazanele, vă rog.
        S-au trezit cei doi oameni ai dumneavoastră.
        Slavă Domnului. Ce zic?
        Unul întreabă dacă pierde plata pe tură.
        Spuneți-i că l-am pontat eu la ieșire. La șase, ca pe toată lumea.
        @d_iustin1
        Azilul de bătrâni. Casa parohială. Da, știu. Dar domnul Aurel insistă.
        Părinte?
        Părintele e plecat. Aici e echipa de demolări.
        Domnul Aurel ar vrea să se spovedească.
        Doamnă, eu conduc un buldozer.
        Zice că atunci începeți dumneavoastră. Vă ascultă.
        @d_iustin2
        Primăria. Părintele Iustin, vă rog.
        Părinte, buldozeristul nu vrea să intre.
        A spus de ce?
        Zice că sunt patruzeci de babe înăuntru, și una e maică-sa.
        I-a adus mănușile. Spuneți-i că sunt pe altar.
        @d_stefan1
        Cazanele. Nu vreau niciun număr. De sunat suna mereu Munteanu.
        L-au luat de lângă ventil. I-a rugat să aștepte până îl închide. N-au așteptat.
        Nimeni altcineva nu știe să-l închidă. Stăm în jurul lui de vineri.
        Dacă știi cine le-a dat numele lui, spune-i că e la nouă bari.
        @d_stefan2
        Cazanele. Brutăria, vă rog.
        Suntem patruzeci de oameni aici, așezați pe jos. Aveți ceva?
        De ieri.
        E bună și de ieri. Cât vă datorăm?
        Rămâneți așezați.
        @d_tudor
        Liceul. Cinema Patria. Întreabă copiii de sâmbătă.
        E film?
        N-are cine să-l dea. Proiecționistul nu mai e.
        Și dumneavoastră cine sunteți?
        Eu fac curat printre scaune. Am găsit un bilet sub rândul patru, locul nouă. Scrie: "Cocoșul nu e un singur om."
        ...Nu-l aruncați.
        @d_rooster
        Patria. Nu-mi trebuie linie. Sunteți singur acolo?
        V-am pus deoparte două bilete. Rândul patru, locurile nouă și zece.
        Nu scrie nicio dată pe ele. Filmul nu e încă gata.
        Cică e bun. La sfârșit se ridică toată sala în picioare.
        @d_lidia
        Ziarul. Lidia Rusu. Da. M-am întors. Tipografia.
        Vasile, am uitat unde rămăsesem.
        La pagina întâi. Ești bine?
        Două zile m-au întrebat ce culoare are cerneala. Am zis neagră. Am zis mai puțin neagră.
        Ți-am găsit un scaun cu spătar.
        @d_pen1
        Dobre. Rămâi pe fir, colega. Colega! Sună altfel acum, nu-i așa?
        Prima ta notă a fost foarte îngrijită. "Doamna Popa ține o găină." Am râs un minut întreg.
        Data viitoare scrie-mi despre oameni. De găini știu deja.
        @d_pen2
        Blocul B2, doamna Popa. Blocul A4... Hm. Vorbesc repede.
        Dragă, în legătură cu chestia aia de care vorbeam.
        Care chestie?
        CHESTIA. Nu pot, pe linia asta.
        De ce nu? E doar telefonistul.
        Tocmai.
        @d_marcu1
        Maternitatea. Acasă la doctorița Marcu, vă rog. Știu că nu e acolo.
        E cineva în casă?
        Vecina. Dau de mâncare la pisică.
        Avem o naștere la noapte și n-are cine. Ținea un caiet, în sertarul din bucătărie.
        Uite-l. Pe prima pagină scrie "Să nu-ți fie frică".
        Citiți-mi-o pe a doua.
        @d_marcu2
        Inspectoratul. Miliția, vă rog. E vorba de un om de-al nostru.
        Omul nostru de sub geamul doctoriței Marcu n-a mai raportat de ieri.
        Nu mai e sub geam, tovarășe maior.
        Dar unde e?
        La etajul doi. I-a făcut un ceai. Zice că de acolo o vede mult mai bine.
        @d_minister
        București, Ministerul. Combinatul, directorul Văcaru. Aici e noul ministru.
        Văcaru, ai vorbit cu predecesorul meu în noaptea viscolului?
        Care predecesor?
        Foarte bine. O s-ajungi departe.
        Cât de departe, tovarășe ministru?
        @d_radio
        Blocul B2, domnul Costea. Cooperativa de reparații.
        Am unsprezece oameni în jurul radioului.
        Nu se aude destul de tare?
        E prea mic. Puteți să-l faceți mai mare?
        Puneți-l într-o oală. Goală. Una goală sigur aveți.
        @d_egg
        Doamna Popa, din blocul B2. În legătură cu oul ăla pe care nu l-ați văzut.
        Găina nu mai ouă. De la frig. Am mutat-o în șifonier.
        A venit soția dumneavoastră și i-a cântat. Nu zic că a ajutat.
        Zic doar că aveți ceva pe preș.
        @d_socks
        Interurban din Cluj. Garnizoana, vă rog. Sunt mama soldatului Dumitru.
        N-a mai scris.
        Care soldat, doamnă?
        Dumitru. Poartă patruzeci și trei. I-am împletit niște ciorapi.
        Nu e nimeni cu numele ăsta aici.
        Atunci dați-i cuiva cu picioarele reci. Sunt gata împletiți.
        @d_sky
        Garnizoana. Soldatul Dumitru. Mama, la Cluj. Mi-am dat pâinea pe convorbirea asta.
        Mamă, le-am spus și celorlalți. De cer.
        Și ce-au zis?
        Nimic. Dar azi la trageri n-a nimerit nimeni nimic. Sergentul zice că așa soldați proști n-a mai văzut.
        Sunt tare mândră de voi toți.
        @d_florica
        Blocul A4. Florica. Dumneavoastră mi-ați dat legătura cu sora mea.
        N-aveați voie. Știu asta.
        Trăiește. Stă sub masă cu vecinii. Au un radio și o jumătate de cozonac.
        Voiam să aveți și dumneavoastră vestea asta.
        @d_veal
        Comitetul Județean. Carpațiul.
        În legătură cu vițelul.
        Care vițel?
        Corect. Și în legătură cu ziua de naștere.
        A cui zi de naștere?
        Corect. Faceți cinste alimentației publice.
        """#
}
