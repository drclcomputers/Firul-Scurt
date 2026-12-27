// Copyright (c) 2026 @drclcomputers. All rights reserved.
//
// This work is licensed under the terms of the MIT license.
// For a copy, see <https://opensource.org/licenses/MIT>.

/// French. Sections, in any order: &ui (interface, same order as Loc.english), &dir (name|TAG for each line),
/// %1-%14 (newspaper and briefing of each night), @call (what the caller asks, then each line, then newspaper reports),
/// #event (title if it has one, each paragraph, then "choice | result"). One text per line. Straight quotes are converted.
enum LangFR {
    static let text = #"""
        &ui
        Prendre le service
        Continuer
        Quitter
        Opérateur de nuit au standard. Valea Rece, Roumanie, 1989.
        Reprendre
        Son : activé
        Son : coupé
        Lignes d'écran : oui
        Lignes d'écran : non
        Quitter le service
        LIGNE EN ATTENTE
        La partie est enregistrée au début de chaque nuit.
        Travailleurs du comté, unissez-vous !  50 bani
        (La page est blanche. Les quatre mille exemplaires.)
        Le boulanger l'a affichée dans sa vitrine.
        LE GRAND MEETING DE BUCAREST PROUVE L'UNITÉ ; L'ENTHOUSIASME INTERROMPT LA DIFFUSION
        Il y a eu un bruit sur la place. Le Conducteur a levé la main. Le bruit n'a pas compris la main. De la musique patriotique a suivi.
        MÉTÉO|Exceptionnellement doux pour décembre. Les citoyens pourraient avoir envie de sortir.
        CE SOIR À LA TÉLÉVISION
        20:00  Le journal.  20:20  Du bon.
        Chants et danses sur l'acier.
        Le Conducteur visite un élevage de poules.
        L'élevage de poules remercie le Conducteur.
        Un film. Il manque la fin.
        La mire, à la bougie.
        22:00  Fin des programmes. Éteignez.
        clic
        UNITÉ
        UNITÉ ?
        PHOTOGRAPHIE
        NON DISPONIBLE
        MAJOR DOBRE
        Le téléphone noir.
        CETTE NUIT
        DIRECTIVE n° %@
        APPROUVÉ
        clic pour continuer
        clic pour prendre le service
        RAPPORT DE SERVICE
        Ton dossier : %@
        Bourse : %@ lei, %@ Kent
        Suite
        mince
        quelques pages
        épais
        chez le Major
        en forme
        fatiguée
        affaiblie
        en danger
        "C'est notre quatrième entretien", dit le Major, et il referme le dossier. Il faut maintenant une ficelle pour le tenir. "Je n'aime pas me répéter. Prenez-lui ses lacets."
        On te ramène à l'aube. Tu as un œil fermé. Tes mains tremblent sans arrêt, et demain elles devront glisser des fiches dans des trous. Ana te lave le visage et ne pose aucune question, très fort.
        Une contribution de %@ lei a été versée au fonds pour l'ordre public. On ne t'a pas donné de reçu.
        À quatre heures du matin, tu finis par l'ennuyer. "Rentre chez toi, opérateur", dit-il. "Tu parles bien. Ça finira par te rattraper."
        Sur le seuil, il dit : "Il n'y aura pas d'autre conversation. Seulement encore une."
        Ton dossier retourne dans le tiroir. Le tiroir reste un peu ouvert.
        MAISON
        nuit %@ sur 14
        Bourse
        %@ paquets
        Ana est %@
        Nourriture
        Chauffage
        Remèdes pour Ana
        Loyer, bloc B2
        Reste
        Vendre 1 paquet de Kent (+25)
        Dormir
        Un loyer impayé va dans ton dossier.
        Ana a besoin de remèdes.
        Ana aura faim.
        Il fera froid cette nuit.
        Dans l'escalier, on se tait quand tu passes. Plus personne ne garde une place à Ana dans la queue.
        Quelqu'un a encore laissé des pommes de terre devant la porte. Sans un mot.
        Tout est payé. Personne n'a frappé.
        Ana tient une cuillère froide contre ton œil. "Ils t'ont laissé t'asseoir, au moins ?" dit-elle.
        Ana ne s'est pas levée aujourd'hui. Elle dit que le plafond gagne à être connu.
        Ana a les mains froides, et elle les cache pour que tu ne le voies pas.
        Ana dit bonsoir comme toi au travail, et elle rit toute seule.
        Ana s'est endormie sur sa chaise, avec un ticket de rationnement comme marque-page.
        Ana pose ta main sur son ventre. "Attends", dit-elle. Vous attendez tous les deux.
        Ana a encore chanté pour le radiateur.
        Ana demande si quelqu'un de gentil a appelé cette nuit.
        Mme Popa a appris à Ana à tricoter. On ne sait pas encore ce que ce sera.
        Ana dit que le petit a le hoquet. Tu écoutes. C'est vrai.
        Ana a poussé le berceau contre le poêle, puis plus loin, puis de nouveau contre.
        Tu as envoyé %@ fiches dans ce tube. Pour toi, c'étaient des numéros. Dans la queue du pain, maintenant qu'il y a du pain, tu apprends les noms.
        CE QU'ILS SONT DEVENUS
        Emil Harap est revenu en janvier, sans ses lunettes. Il a demandé les trente et une rédactions.
        Emil Harap a publié le poème sur la neige. La critique l'a trouvé très obéissant.
        Mihaela et Radu sont sortis à des mois différents, dans des villes différentes. Aucun des deux n'a le téléphone.
        Mihaela a ouvert un atelier de couture à Linz. Dans la vitrine, il y a un pantalon qui n'est pas à vendre.
        Mihaela et Radu vivent à Linz. Leur fils n'a pas le droit de nager.
        Gogu Pană n'a plus jamais vendu de viande. Il vend des téléphones.
        Gogu Pană a ouvert la première boucherie privée du comté. Il te sert de l'échine et ne l'inscrit jamais.
        Le nom du Dr Marcu figurait sur le douzième certificat. Il y était écrit : pneumonie.
        Le Dr Marcu va toujours au travail à vélo. La fille du lit neuf est son assistante.
        Tanti Veta n'est jamais rentrée. Dix-neuf familles ont sur l'étagère un pot de confiture de coings qu'elles n'ouvrent pas.
        Tanti Veta n'a pas de sœur. À sa fête, il y avait dix-neuf invités, et personne n'a expliqué pourquoi.
        La mère du soldat Dumitru pose encore deux paires de chaussettes sur le radiateur.
        Le soldat Dumitru a récupéré son casque, lavé.
        Le cinéma Patria a rouvert au printemps. Personne n'a su faire marcher le projecteur.
        Le boulevard n'a jamais été terminé. Il s'arrête à l'endroit où était l'église.
        Ionuț travaille au téléphone. Il dit que c'est à cause d'un vieux monsieur à la voix grave, et d'une orange.
        L'enfant s'appelle %@, et parle tout le temps.
        %@ appels passés.  %@ fiches envoyées.  Dont %@ pour rien.  %@ quintes de toux.
        Huit fins. En voilà une. Clic pour revenir au titre.
        La ligne %@ en a eu assez d'attendre.
        Tu as refusé la ligne %@.
        Tu as coupé la ligne %@.
        Plus de courant. Les voyants marchent sur piles.
        Le dernier appel est terminé. Six heures.
        Mauvaise ligne : %@.
        %@, %@ : "Erreur de numéro, collègue."
        Refusé : %@.
        Personne n'appelle sur la ligne %@.
        La fiche rouge d'abord. C'est elle qui répond.
        Fiche envoyée : %@.
        Fiche envoyée. Tu espères que c'était la bonne phrase.
        (tu n'écoutais pas)
        (refusé)
        (la ligne se tait)
        (Tu tousses.)
        ...Enfin. Il est tard. Bonne nuit.
        ...Je disais donc, un bel hiver. Bonne nuit.
        ...La soupe déborde. Bonne nuit.
        Le mot de passe ? Depuis quand il y a un mot de passe ?
        Le mot, c'est... GRAVIER ? C'était une pierre.
        Et le mot, oui, je l'avais. GRENADE.
        Je n'ai pas le droit de le dire, si ?
        Le mot est GRANIT.
        GRANIT. C'est bien ça ?
        On m'a dit de dire GRANIT.
        pas de mot de passe
        pas de permis valable
        la ligne 52 est fermée
        couvre-feu
        Diffamation
        Spéculation
        Fuite
        Tracts
        Code
        Attroupement
        Rumeur
        Ordre
        UN DE MOINS | Un abonné de la ligne %@ a été convié à discuter de sa façon de parler. La ligne est libre pour un nouvel abonné.
        EFFICACITÉ REGRETTABLE | Une personne au numéro %@ a été interrogée deux jours sur rien de précis, puis remerciée de sa patience.
        Tarif de nuit
        Appels passés : %@
        Refusés selon les règles : %@
        Mauvais numéros : %@
        Perdus, coupés ou refusés : %@
        Fiches acceptées : %@. Le comté te remercie
        Fiches sans la moindre faute : %@
        Connexion contre les ordres. Ligne %@ vers %@ : %@
        Ligne %@ : %@. Nous, on a entendu. Ta fiche n'est jamais venue
        Quota : 1. Livré : %@
        Tarif de nuit. Personne ne l'a signé
        Fiches envoyées : 0. Il n'y a plus personne pour les recevoir
        Payé
        Dénoncer (R)
        Tousser (C)
        Signer le rapport
        06:00. Le service est fini.
        Espace : plus vite    Échap : pause
        RAPIDE >>
        Dossier : %@
        CASSÉ
        VERS QUI ?
        SONNE
        ERREUR
        EN LIGNE
        TERMINÉ
        LIBRE
        ÉCOUTER
        touche %@
        DÉNONCÉ
        Mets ton casque.
        ANNUAIRE
        DIRECTIVES
        le Central
        PERMIS POUR LE 55 :
        CODE :  confiture de coings,  noix mûres
        TOUJOURS EN VIGUEUR, À SIGNALER :
        insultes au Parti ou au Conducteur
        vente ou troc sous le manteau
        projets de passage de la frontière
        machines à écrire, tracts
        les mots codés ci-dessus
        grèves, attroupements
        prononcer le nom de Timișoara
        Ils veulent un numéro. Tire la fiche BLANCHE de la paire %@ jusqu'à cette prise.
        Voyant vert : ils ont raccroché. Clique sur une fiche du tableau pour libérer la paire.
        Un voyant s'allume. Prends une fiche ROUGE et pose-la sur cette prise pour répondre.
        Celui-ci veut seulement te parler. Laisse-le faire.
        Ils sont reliés. Un autre voyant ? Prends une autre paire. Le numéro, c'est rangée et colonne : 25 = rangée 2, prise 5.
        Une insulte ? Clique sur les mots, puis "Dénoncer". Ou pas. ÉCOUTER, sous une paire, te fait changer d'appel.
        Pour refuser un appel, retire la fiche rouge et lâche-la. La liste des permis est sous DIRECTIVES.
        Les aiguilles sont au-dessus des boutons ÉCOUTER. Dans le rouge : quelqu'un d'autre est en ligne.
        Le Major veut une fiche avant le matin. N'importe quelle ligne. Il ne vérifiera que demain.
        Minuit. Désormais, les 30 et les 40 n'ont droit qu'aux 11-18 et au 58.
        Qui est le Coq ? Cherche de l'encre violette, des fautes, un travail de nuit.
        OFFICIEL
        TRAVAIL
        PRIVÉ
        VILLE
        INTERURB.
        Le lendemain
        Deux jours plus tard
        Trois jours plus tard
        Quatre jours plus tard
        Continuer - %@ % terminé
        Fins : %@/%@
        FINS
        Pas encore trouvée
        Clique n'importe où pour revenir.
        Quelqu'un t'attend à la maison, dans le froid. Oublie-la.
        Le Major ne se fâche pas indéfiniment. Vois ce qu'il fait la quatrième fois.
        Un bon stylo, reçu en cadeau, se paie plus tard.
        La dernière nuit, demande quelque chose à lire.
        Peu de fiches, beaucoup d'amis. Et un certain ordre qui n'arrive jamais.
        À l'aube, fais exactement ce qu'on te dit.
        Il y a un levier derrière ta chaise. Tu ne t'es jamais demandé à quoi il sert ?
        Ne te fais pas remarquer. Ni en bien, ni en mal. Tiens bon, c'est tout.
        Voix : tout
        Voix : quelques syllabes
        Voix : aucune
        Les lampes de la rangée %@ ont grillé. Guette la plaque qui tremble.
        On a changé les lampes de la rangée %@.
        Lignes croisées. Pendant un moment, tu entendras aussi des bribes des autres appels.
        Plus de chauffage : le tableau gèle. Essuie-le avec la souris.
        &dir
        Comité du comté|COMITÉ
        Mairie|MAIRIE
        Poste de Milice|MILICE
        Inspection|INSPECT.
        Polyclinique|CLINIQUE
        Maternité|MATERNITÉ
        Pompiers|POMPIERS
        Gare|GARE
        Combinat : direct.|DIRECTEUR
        Combinat : chaud.|CHAUDIÈR.
        Imprimerie|IMPRIM.
        Journal|JOURNAL
        Lycée n° 2|LYCÉE
        Boulangerie|BOULANG.
        Alimentara n° 5|ALIMENT.
        Rest. Carpați|CARPAȚI
        Harap, Emil|HARAP
        Marcu, Stela, Dr|DR MARCU
        Résid. Văcaru|VĂCARU
        Pană, domicile|PANĂ
        Père Iustin|P. IUSTIN
        Olaru, Veta|VETA
        Famille Ionescu|IONESCU
        Stan, Radu, ing.|R. STAN
        Dinu, couturière|COUTUR.
        Bloc A4, couloir|BLOC A4
        Bloc B2, couloir|BLOC B2
        Foyer étudiant|FOYER
        Maison de retraite|RETRAITE
        Coop. réparations|RÉPARAT.
        Cinéma Patria|CINÉMA
        Garnison|GARNISON
        Bucarest|BUCAREST
        Timișoara|TIMIȘOARA
        Cluj|CLUJ
        Orșova|ORȘOVA
        INTERNATIONAL|INTERNAT.
        Cabine, gare|CAB.GARE
        Cabine, marché|CAB.MARCH.
        Pharmacie de nuit|PHARMAC.
        %1
        Lundi 20 novembre 1989
        LE CONGRÈS S'OUVRE DANS UNE ATMOSPHÈRE D'ENTHOUSIASME VIBRANT
        Les délégués ont applaudi quarante et une minutes. On a ensuite suspendu les applaudissements pour que le discours d'ouverture puisse être prononcé, et applaudi.
        ON CHERCHE OPÉRATEUR DE NUIT|Central téléphonique n° 3, Valea Rece. Diction claire, main sûre, dossier en bonne santé. Locaux chauffés.
        Tu es le nouvel opérateur de nuit. Je suis le major Dobre. C'est à cause de moi que le bâtiment est chauffé.
        Cette nuit, tu te contentes de relier les gens. Tu réponds, tu écoutes qui ils veulent, tu les passes. Un enfant saurait faire. Le dernier a eu onze ans pour apprendre, et regarde-le.
        Tu ne peux pas écouter tout le monde à la fois. Personne ne peut. Choisis les appels qui comptent. Et si un jour tu veux signaler quelque chose, envoie-moi un petit mot. Il y a un bouton pour ça : Dénoncer.
        Demain ou après-demain, je te demanderai un petit quelque chose. Bonne nuit.
        Relier chaque abonné à la ligne demandée. Poliment. Sans bavarder.
        %2
        Mercredi 22 novembre 1989
        LA RÉCOLTE BAT TOUS LES RECORDS, Y COMPRIS LE RECORD BATTU L'AN DERNIER
        Soixante millions de tonnes de céréales ont été rentrées. Aux citoyens qui n'ont pas remarqué de pain, on rappelle que le pain est une forme d'impatience.
        DE L'HUMOUR|Il y a l'humour sain, qui unit, et l'humour hostile, qui se raconte au téléphone. Le second a un public qu'il n'attend pas.
        Dobre. Tu t'en es bien sorti. Personne ne s'est plaint, ou alors on n'a passé personne pour se plaindre.
        Voilà le petit quelque chose. Bascule l'interrupteur sous un cordon et tu peux écouter. Si quelqu'un insulte le Parti ou le Conducteur, coche les mots et envoie-moi la fiche.
        Coche les bons mots. Je n'aime pas déranger une voiture pour rien.
        DIFFAMATION : les insultes au Parti, à sa direction ou à ses réalisations sont à signaler.
        %3
        Vendredi 24 novembre 1989
        LE CONDUCTEUR RÉÉLU À L'UNANIMITÉ. LE RECOMPTAGE CONFIRME : PLUS QU'À L'UNANIMITÉ
        La salle s'est levée soixante-sept fois. Deux délégués se remettent de leurs genoux.
        ALIMENTATION RATIONNELLE|Les savants confirment qu'un adulte a besoin de moins de calories qu'il ne se l'imagine. La faim est souvent de la soif. La soif est souvent une habitude.
        La viande disparaît des magasins. La viande ne marche pas. Quelqu'un la sort par derrière.
        Quiconque vend ce qui n'est pas à lui, contre des lei, des Kent ou un service : je veux sa voix.
        Ta femme est enceinte, non ? Cette viande lui reviendrait, si on y réfléchit.
        SPÉCULATION : la vente et le troc hors des magasins sont à signaler.
        %4
        Mardi 28 novembre 1989
        LES PAYS VOISINS CONNAISSENT DU TEMPS
        Certains événements à Berlin et à Prague ont un caractère saisonnier. Notre climat est stable et le restera.
        PERMIS|Tout appel international exige un permis. Les permis sont délivrés au bureau des permis, aux titulaires d'un permis d'entrer au bureau des permis.
        L'étranger. À partir de ce soir, personne n'a le 55 sans un permis de ta liste. Si le numéro n'y est pas, tu retires la fiche.
        Et le Danube. Chaque hiver, des idiots le croient plus étroit qu'il n'est. Si tu entends quelqu'un qui compte traverser, je veux l'entendre aussi.
        Mes hommes te rejoindront parfois sur la ligne, pour te tenir compagnie. Tu ne le remarqueras pas.
        ÉTRANGER (55) : seulement avec un permis de la liste.  FUITE : les projets de passage de la frontière sont à signaler.
        %5
        Vendredi 1er décembre 1989
        ÉCONOMIES RECORD D'ÉLECTRICITÉ GRÂCE À L'OBSCURITÉ
        Des interruptions programmées auront lieu ce soir pour le confort de la population. Les ampoules de plus de 40 watts sont à remettre.
        AVIS DE LA GARE|La cabine publique de la gare (56) est en panne jusqu'au 15 décembre et ne peut être utilisée par personne.
        Quelqu'un tape des saletés à la machine et les laisse dans la queue du pain. Chaque machine à écrire du comté est enregistrée chez nous. On a des échantillons. On a un tiroir plein de la lettre "e".
        Donc : machines non déclarées, tracts, papier carbone. Envoie-moi les mots.
        On coupera la lumière ce soir. On la coupe pour tout le monde. Continue à travailler. Les voyants marchent sur piles.
        TRACTS : les machines à écrire non déclarées et les tracts sont à signaler.
        %6
        Lundi 4 décembre 1989
        LES OUVRIERS PROPOSENT SPONTANÉMENT DE TRAVAILLER LE DIMANCHE
        La proposition a été acceptée avant d'être faite. Un nouveau slogan sera dévoilé sur le pont : L'AVENIR EST RADIEUX.
        LA RECETTE DE LA SEMAINE|Gâteau de fête sans œufs, ni beurre, ni sucre, ni farine. Prenez une assiette propre.
        On a pris un garçon près d'Orșova. Le troisième jour, il était très bavard. Ils utilisent des mots de cuisine.
        "Confiture de coings", en pots. "Noix mûres", en sacs. Chacun est un déserteur ou un fuyard, qu'on se passe de garde-manger en garde-manger.
        Si tu entends ces mots, ce n'est pas du dessert.
        CODE : "confiture de coings" et "noix mûres" désignent des fugitifs. Signaler celui qui les prononce.
        %7
        Mercredi 6 décembre 1989
        LE PÈRE GEL CONFIRMÉ POUR LE 30 DÉCEMBRE
        Les rumeurs sur un personnage barbu plus précoce, lié au 6 décembre, sont sans fondement. Les bottes laissées devant les portes seront ramassées.
        MOINS D'ENNEMIS QUE JAMAIS|Le comté prie chaque institution d'aider à maintenir le rythme auquel leur nombre diminue.
        La comptabilité est venue me voir. Le Central est en retard. D'autres en trouvent deux, trois par semaine.
        Alors ce soir, il y a un quota. Un nom avant le matin. Au moins un.
        Si personne ne dit rien de mal, c'est que quelqu'un a dit quelque chose que tu n'as pas compris. Réfléchis.
        QUOTA DE CETTE NUIT : au moins 1 fiche doit être envoyée.
        %8
        Samedi 9 décembre 1989
        LES CITOYENS REMERCIÉS DE SE COUCHER TÔT
        Un peuple reposé est un peuple calme. Il est prouvé que les conversations privées après minuit provoquent de la fatigue.
        TÉLÉPHONES|La cabine de la gare reste en panne. Les personnes qui prétendent appeler de là se trompent.
        Couvre-feu sur les fils. Après minuit, les lignes privées, les 30 et les 40, n'ont droit qu'aux lignes officielles et à la pharmacie. À personne d'autre.
        Aucune exception pour l'amour, les échecs ou l'insomnie. Regarde l'heure avant de brancher quoi que ce soit.
        Comment va Ana ? Sept mois ? Huit ? La mienne a accouché facilement. Il est vrai qu'on chauffait, à l'époque.
        COUVRE-FEU : après 00:00, les lignes 31-48 ne vont que vers les 11-18 ou la pharmacie (58).
        %9
        Mardi 12 décembre 1989
        VOLAILLE HOSTILE
        Des tracts ornés d'un coq au dessin enfantin ont été trouvés dans plusieurs cages d'escalier. La population les a remis avec dégoût, certains deux fois.
        LE COMBINAT SE DÉPASSE|Le Combinat chimique annonce 116 %. La chaudière numéro deux a été libérée pour d'autres tâches.
        On l'appelle le Coq. Cocoșul. Il t'a sûrement appelé, toi aussi. Ils t'appellent tous.
        Au matin, je veux un nom. Écoute tout le monde. Encre violette, fautes d'orthographe, ce que tu trouves. Tu me le diras à la fin du service.
        Et au Combinat, on parle de s'asseoir par terre. Les attroupements de toute sorte : je les veux.
        ATTROUPEMENTS : grèves et réunions sont à signaler.  Trouver qui est LE COQ.
        %10
        Jeudi 14 décembre 1989
        IL NEIGE CONFORMÉMENT AU PLAN
        Quatre trains se reposent entre deux gares. Les voyageurs parlent d'une atmosphère chaleureuse.
        CONTRÔLE AU CENTRAL|Des inscriptions non autorisées au crayon ont été trouvées sur le tableau du Central n° 3, et nettoyées avec grand soin.
        La neige arrache les fils. Tu n'entendras que la moitié. Signale la moitié que tu entends.
        Mon inspecteur me dit que tu avais écrit des noms sur le tableau. Au crayon. On les a effacés pour toi. Sa ville, on doit la connaître par cœur.
        Moi, je la connais.
        TEMPÊTE : les lignes sont mauvaises, des mots se perdent. Ce n'est pas une excuse.
        %11
        Dimanche 17 décembre 1989
        IL NE S'EST RIEN PASSÉ À TIMIȘOARA
        Aux citoyens qui ont demandé ce qui ne s'y est pas passé, on précise que cela ne se passe pas pour le deuxième jour consécutif.
        SPORT|Tous les matchs de l'ouest du pays sont reportés pour raisons techniques. Les lignes de tram aussi sont reportées.
        Je serai bref. La ligne 52. Personne ne sort, personne n'entre. Si Timișoara appelle, tu retires la fiche, et tu as entendu le vent.
        Celui qui dit le mot à voix haute finit sur une fiche. Professeur de géographie ou pas, ça m'est égal.
        Ne me demande rien cette nuit.
        LA LIGNE 52 EST FERMÉE : refuser tout appel depuis ou vers Timișoara. Signaler quiconque nomme la ville.
        %12
        Mardi 19 décembre 1989
        DES HOOLIGANS
        Une poignée de hooligans payés en devises a été condamnée par le peuple tout entier, à qui l'on dira ultérieurement par qui.
        SAPINS|Les sapins du Nouvel An ne peuvent être transportés par groupes de plus de trois personnes.
        Cette nuit, un homme sera assis sur la chaise à côté de toi. Il ne se présentera pas.
        Il est là pour ta protection. Si tu as attrapé une toux, soigne-la avant qu'il arrive.
        La ligne 52 reste fermée. Tout le reste reste interdit.
        UN INSPECTEUR EST ASSIS À CÔTÉ DE TOI. Pas de toux cette nuit. Tu peux toujours retirer une fiche.
        %13
        Mercredi 20 décembre 1989
        L'ÉTAT D'URGENCE ACCUEILLI AVEC JOIE
        Les groupes de plus de cinq personnes sont dissous. Les familles de six sont priées de faire preuve de discernement.
        LA RÉDACTION|Notre journal n'a rien à ajouter. Notre journal aimerait qu'on remarque qu'il n'a rien à ajouter.
        Le mot de passe est GRANIT. S'ils ne l'ont pas, ils n'ont pas le téléphone. Peu m'importe qui est en feu.
        Vingt-cinq ans que je... non. Laisse.
        Tu as remarqué que personne ne m'a appelé de Bucarest aujourd'hui ? Ils t'ont appelé, toi ?
        MOT DE PASSE : ne relier que ceux qui disent GRANIT. Refuser tous les autres.
        %14
        Jeudi 21 décembre 1989
        -
        -
        -|-
        Tu as entendu le meeting. Tout le monde l'a entendu. La diffusion a duré quatre secondes de trop.
        Pas de fiches cette nuit. Les gars à l'autre bout du tube sont rentrés se changer.
        Contente-toi de relier qui je te dis, opérateur. Cette nuit, ce qui passe par ton tableau est la seule chose vraie.
        Il n'y a plus de directives.
        @n1_docs
        Bonsoir, le Central. Ici la polyclinique. Le 58, s'il vous plaît.
        La pharmacie de nuit ? Ici la polyclinique. Vous avez de l'aspirine ?
        Nous avons une affiche sur l'aspirine.
        Et l'aspirine ?
        L'affiche dit qu'il y en a en abondance.
        ...J'envoie quelqu'un regarder l'affiche.
        @n1_nelu
        Tiens, une nouvelle voix ! C'est Nelu, de l'équipe de jour. Non, ne me passe personne. C'est toi que j'appelle.
        Je vérifie que tu ne t'es pas branché toi-même. Et la chaise ? Je l'ai chauffée onze ans.
        Écoute. La fiche rouge répond, la fiche blanche relie. Quand le voyant vert s'allume, tu les retires.
        Et troisième chose : personne n'est ennuyeux sur ce tableau. Pas après dix heures du soir.
        Embrasse Ana pour moi. C'est pour décembre, non ? Mets de côté. Bonne nuit, collègue.
        @n1_veta
        Allô, mon petit ? C'est Tanti Veta, de la rue du Moulin. Je voudrais ma sœur, au 46.
        Lenuța, c'est toi ?
        Ici la coopérative de réparation, madame. On répare des radios.
        Ta voix est devenue bien grave. Tu manges ?
        Madame, vous êtes au quarante-six.
        Alors je fais vite. Pour les feuilles de chou : deux cents de riz, et tu laisses reposer jusqu'à jeudi.
        ...Jusqu'à jeudi. Merci, madame.
        @n1_vac
        Directeur Văcaru, du Combinat. Chez moi. C'est le 33, si on ne vous a pas dit qui je suis.
        Sors le vin. La délégation a aimé les chiffres.
        Quels chiffres ?
        Ceux que je leur ai donnés. Cent douze pour cent.
        De quoi, chéri ?
        Du plan ! Personne ne demande de quoi. Il y a du jambon ?
        Il y a toujours du jambon, Costică. C'est ça qui m'inquiète.
        @n1_prof
        Emil Harap, je suis professeur au lycée. Pourriez-vous me donner le 25 ? Le concierge doit encore y être.
        Monsieur Ilie, j'ai oublié ma sacoche en salle des professeurs. Marron, une seule boucle.
        Elle est là, professeur. Lourde comme une oie. Qu'est-ce que vous mettez dedans ?
        Des devoirs. Trente et une rédactions : "Pourquoi j'aime mon usine".
        Il y en a de bonnes ?
        Une fille a écrit qu'elle l'aime parce que son père en revient le soir. Je lui ai mis dix sur dix.
        @n1_ana
        C'est moi. Ne te fâche pas, je suis dans le couloir, au téléphone de l'immeuble.
        Je voulais juste entendre comment tu le dis. "Le Central, bonsoir." Redis-le.
        On dirait un homme qui a un bureau chauffé. Le petit a donné un coup de pied quand j'ai composé le numéro.
        Les radiateurs sont encore froids. J'ai mis ton manteau, l'affreux. C'est ce que tu possèdes de plus chaud.
        Reviens entier. Je te garde la moitié du pain.
        @n2_mil
        Poste de Milice. Sergent Bâcu. Passe-moi le restaurant, le Carpați.
        La table près du poêle est libre ?
        Pour vous, sergent, même le poêle est libre.
        Et l'escalope ?
        L'escalope est une question de définition.
        C'est de la viande ?
        Elle a côtoyé de la viande, camarade sergent.
        @n2_joke
        Allô, c'est Sandu, du bloc A4. Donnez-moi le foyer étudiant, j'y ai un cousin.
        Tu connais la nouvelle ? Un type entre dans un magasin. "Vous n'avez pas de viande ?"
        "Non, nous, on n'a pas de poisson. Le magasin qui n'a pas de viande, c'est en face."
        Tu la connaissais !
        Tout le monde la connaît. C'est la vendeuse qui me l'a racontée.
        Alors en voilà une qu'ils ne connaissent pas. Pourquoi le Conducteur ne va jamais à la mer ? Parce qu'elle monte, mais elle ne se lève pas pour lui.
        Sandu, pour l'amour du ciel, c'est un téléphone.
        LE COUSIN DE L'ÉTUDIANT CORRIGÉ | Alexandru S., 24 ans, du bloc A4, a été invité à réfléchir à la différence entre humour et hostilité. Il réfléchira dix-huit mois.
        @n2_prof
        Bonsoir, ici Harap. Le cinéma Patria, je vous prie, la cabine de projection.
        Tudor ! Tu passes quoi vendredi ?
        La même chose que vendredi dernier. Le film du tracteur.
        La fille épouse toujours le tractoriste ?
        J'ai coupé cette bobine. Maintenant, elle le regarde pendant onze minutes. Les gens pleurent.
        Tu es le dernier artiste de cette ville. Mêmes échecs, même soir ?
        Apporte ton ampoule.
        @n2_boiler
        Ștefan Munteanu, la chaufferie, au Combinat. Il me faut le Directeur. À son bureau, pas chez lui, c'est là qu'il se cache.
        Camarade Directeur, la soupape six tient avec du fil de fer. Je l'ai signalé trois fois.
        Alors cessez d'écrire, Munteanu. Le papier aussi est une ressource planifiée.
        Si elle lâche, elle lâche avec neuf hommes à côté.
        Elle ne lâchera pas avant la fin du Congrès. C'est une consigne.
        Pour moi ou pour la soupape ?
        Bonne nuit, Munteanu.
        @n2_drunk
        Cabine publique, au marché. Donnez-moi donc... le bloc B2. Le téléphone du couloir. Ma femme est au deuxième.
        Lili ? Lili, tu m'ouvriras quand j'arriverai. Je fais la queue depuis midi.
        Tu es au bistrot depuis midi.
        C'ÉTAIT le bistrot, la queue ! Quinze ans que je bosse pour ces bandits, et ce cordonnier n'est pas foutu de me donner un poulet !
        Raccroche. Raccroche tout de suite.
        Un cordonnier, Lili ! On est gouvernés par un cordonnier et sa femme, la chimiste qui ne sait pas écrire "eau" !
        UN ABSENTÉISTE DÉMASQUÉ | Un habitant du bloc B2 qui a diffamé la direction depuis une cabine publique contribuera désormais au canal du Danube. On dit ses voisins soulagés. C'est ce qu'on a dit aux voisins.
        @n2_veta
        C'est Veta, mon petit, rue du Moulin. Ma sœur, s'il te plaît. Celle à la voix grave. L'atelier de réparation.
        Lenuța ? J'ai essayé avec les deux cents de riz.
        Et comment était-ce, madame ?
        Trop salé. Deux feuilles se sont défaites dans la marmite.
        J'en suis désolé. Et les autres ?
        Les autres ont tenu. Tu diras ça à la famille.
        @n3_pana
        Alimentara numéro cinq, Pană à l'appareil. Le Carpați, s'il vous plaît. La cuisine.
        Dis au chef que la livraison est arrivée. Des pieds et des becs.
        Rien que des pieds et des becs ?
        Sur le bon, rien que des pieds et des becs.
        Et hors du bon ?
        Hors du bon, deux jambons et une échine. Quarante le kilo, ou des Kent. Porte de derrière, avant cinq heures.
        Tu es un patriote, Gogu.
        LES SPÉCULATEURS HORS DE NOS MAGASINS ! | Gh. Pană, gérant, a caché aux travailleurs deux jambons et une échine. Le magasin rouvrira sous une direction honnête dès qu'il aura quelque chose à vendre.
        @n3_coffee
        Pharmacie de nuit. Monsieur Pană, chez lui. Non, pas au magasin. Chez lui.
        Monsieur Pană, la dame au cœur malade demande si vous avez trouvé du vrai café.
        Du vrai ? Mademoiselle, dans ce pays il n'y a que de l'orge grillée, et nous disons merci.
        Elle paierait avec ses gouttes pour le cœur. Les suisses.
        ...Deux cents grammes. Emballez les gouttes dans du journal. La première page, comme ça personne ne regarde.
        LE SCANDALE DU "CŒUR" À LA PHARMACIE | Des gouttes suisses ont été troquées contre du café. La pharmacienne a été relevée de ses fonctions. Le café a été saisi et il est examiné, tasse après tasse.
        @n3_lidia
        Le journal, rédaction de nuit. Lidia Rusu. L'imprimerie, vite, s'il vous plaît, on a un problème en une.
        Arrête les machines ! Ligne trois. Ça doit dire : "Le Conducteur a été réélu à toutes les VOIX".
        Eh bien, c'est juste, non ? Toutes.
        Tu as composé "NOIX".
        Sainte Mère. Combien sont tirés ?
        Dis-moi que tu sais compter jusqu'à zéro, Vasile.
        Zéro. J'en brûle zéro en ce moment même.
        @n3_marcu
        Docteur Marcu, à mon domicile. La maternité, et vite, je vous prie.
        La fille du lit neuf. Le milicien est toujours assis à la porte ?
        Il dort, docteur.
        Alors écrivez qu'elle est tombée dans l'escalier. Écrivez-le maintenant. À l'encre.
        Elle a dix-neuf ans, docteur. Elle n'arrête pas de demander si on va la mettre en prison.
        Elle est tombée dans l'escalier, ma sœur. J'y étais. Je signerai que j'y étais.
        @n3_kid
        Allô ? C'est ici, le téléphone ? Je suis Ionuț, j'ai six ans. Je veux mon papi. Il habite à la maison des vieux.
        Papi, tu avais tes dents aujourd'hui ?
        Aujourd'hui, oui. Il y avait de la soupe.
        Maman dit que tu ne peux pas venir pour Noël parce que c'est annulé.
        Ce n'est pas annulé, mon grand. C'est juste que... ça s'appelle autrement.
        Ça s'appelle comment ?
        Mardi.
        @n3_love
        Radu Stan. Je suis ingénieur au Combinat. La couturière, s'il vous plaît, Mihaela Dinu. C'est pour, euh, un pantalon.
        C'est pour le pantalon.
        Radu, tout le monde sait que ce n'est pas pour le pantalon.
        Alors épouse-moi, et j'arrête d'en commander. J'en ai neuf.
        Et on vivrait où ? Chez ta mère, derrière le rideau ?
        Quelque part avec un fleuve.
        ...Ne dis pas des choses pareilles. Viens dimanche. Apporte le pantalon.
        @n4_perm1
        Le journal, rédaction de nuit. Une ligne internationale, Sofia, le journal frère. Permis K-219.
        Camarade de Sofia ! Félicitations pour votre récolte !
        Félicitations pour VOTRE récolte !
        Et la vôtre, elle était comment ?
        Nous espérions que vous nous le diriez.
        @n4_perm2
        Radu Stan, du Combinat. L'international, Vienne. Permis... K-291. On m'a dit qu'il était accordé.
        Allô, Vienne ? Herr Doktor Lang ? C'est au sujet du poste dont on s'était écrit...
        Oui, oui, Herr Stan ! Quand pouvez-vous venir ?
        C'est là que ça se complique.
        @n4_mih
        Mihaela Dinu, rue des Saules. Il me faudrait l'interurbain, s'il vous plaît. Orșova. Ma tante.
        Tantine, le fleuve est haut ?
        Haut et noir, ma fille. Pourquoi ? En décembre, il n'y a que les imbéciles et les canards pour demander ça.
        Il se peut que deux personnes viennent, tantine. Après le dix. Elles nagent bien.
        ...La patrouille passe à deux heures. Après, plus rien jusqu'à trois heures dix. Je dis ça parce que le chien aboie.
        Merci, tantine. Pour le chien.
        VIOLATION DE FRONTIÈRE ÉVITÉE | Deux jeunes de notre ville, pour qui l'État avait dépensé des années d'études, comptaient le rembourser à la nage. Des organes vigilants les attendaient sur le quai.
        @n4_cous
        L'international, s'il vous plaît. Mon cousin à Munich. Un permis ? Bien sûr que j'ai un permis. C'est K-quelque chose. Il est dans mon autre manteau.
        Cousin ! Tu as envoyé le colis ?
        En octobre ! Avec le café, le savon, les bas !
        On a reçu la ficelle.
        @n4_nelu
        C'est Nelu. Psst. Regarde les petites aiguilles, au-dessus de tes cordons.
        Quand une aiguille tremble, vous êtes trois en ligne. Toi, eux, et quelqu'un de l'étage du major Dobre.
        Si on dit une horreur sur une ligne comme ça et que tu n'envoies pas la fiche... ils savent que tu as entendu.
        Tu peux tousser. Les gens entendent tousser et se rappellent où ils vivent. Mais eux aussi, ils t'entendront tousser.
        Je ne t'ai rien dit. J'appelais pour la chaise.
        @n4_prof
        Harap. Madame Veta Olaru, je vous prie, rue du Moulin.
        Chère madame, vous vouliez un poème pour votre fête.
        Oui, maestro. Un court. Mes yeux.
        Il parle de l'hiver. Il dit que la neige est très obéissante, et très profonde, et que personne ne lui a rien demandé.
        C'est ravissant. Ça parle de neige ?
        Exclusivement de neige.
        Alors je l'apprendrai par cœur. Il y sera plus en sécurité.
        @n5_vac
        Directeur Văcaru. La mairie. Le maire m'attend.
        Écoute, pour la visite danoise, il me faut quatre cents mètres de vert.
        De vert quoi ?
        De l'herbe ! Peinture, gazon, je m'en fiche. Et des vaches. Du genre présentable.
        Les vaches de la dernière visite sont encore dans le comté voisin.
        Alors qu'on les ramène de nuit. Ce sont des professionnelles.
        @n5_station
        Salut, frère. Je suis à la gare, à la cabine. Passe-moi ce professeur, Harap. Je suis un ami.
        Professeur ! Vous ne me connaissez pas. J'ai lu ce que vous écrivez. Nous sommes nombreux.
        J'écris des corrections de devoirs. Qui est-ce ?
        Quelqu'un qui hait le vieux tyran autant que vous ! Dites un mot, et on en finit avec lui !
        Monsieur, il est tard, et je n'ai aucune idée de ce dont vous parlez.
        Allez, dites-le ! Mort au tyran ! Dites-le avec moi !
        @n5_type
        Bonsoir, ici Harap. La coopérative de réparation, je vous prie.
        Vous réparez aussi les machines à écrire, n'est-ce pas ? La lettre "e" tombe sous la ligne.
        C'est une machine déclarée, professeur ?
        C'est... une machine qui n'a jamais eu le plaisir d'être présentée à la Milice.
        Apportez-la emballée comme un gâteau. Mercredi.
        UN PROFESSEUR CACHAIT UNE MACHINE NON DÉCLARÉE | Emil H., professeur de lettres, gardait sous son lit une machine à écrire non enregistrée. Ses élèves recevront un autre professeur, et une autre littérature.
        @n5_steaua
        Les pompiers ! Vite ! Bloc B2, il y a de la fumée dans l'escalier !
        Bloc B2, troisième étage ! Monsieur Costea chauffe son appartement avec le four à gaz et une brique !
        On voit des flammes ?
        On voit monsieur Costea, il refuse de quitter le four ! Il dit que c'est la première fois qu'il a chaud depuis octobre !
        Ouvrez les fenêtres, toutes. On arrive. Dites-lui qu'il peut emporter la brique.
        @n5_marcu
        Docteur Marcu. La pharmacie de nuit.
        Il me faut des ampoules. Ergométrine. Six.
        Docteur, je dois inscrire un nom pour chacune.
        Écrivez le mien.
        Six fois ?
        Je suis une femme malade.
        ...J'écrirai que la boîte s'est cassée pendant le transport. Passez par derrière.
        @n5_radu
        Radu Stan. La couturière. Oui, un pantalon. Oui, encore.
        Je vais nager à la piscine. Une heure tous les jours.
        La piscine n'est pas chauffée.
        C'est pour ça que j'y vais.
        Ma tante dit que les canards s'en vont. Elle dit qu'après le dix, ce sera calme.
        Alors il me faudra le pantalon épais.
        @n5_veta
        Veta, de la rue du Moulin. Le magasin aux radios, mon petit, là où travaille ma sœur.
        Lenuța, je fais de la confiture. De coings.
        Si tard dans l'année ?
        Les meilleurs restent sur l'arbre jusqu'au gel. J'ai quatre pots. Il faut qu'ils partent à la campagne.
        La camionnette du pain part lundi.
        Pas à côté du pain. Ils transpirent.
        @n6_quince
        C'est Veta, mon petit. Ma sœur, à l'atelier. Je n'ai pas le temps ce soir, j'ai une marmite sur le feu.
        Quatre pots de confiture de coings sont partis lundi. Ils sont arrivés ?
        Trois sont arrivés entiers. Un était fêlé, mais ça se recollera.
        Recollez-le bien. Celui-là a une femme à Brăila.
        La confiture, madame ?
        Mange quelque chose. Tu as la voix maigre.
        "MAMIE" DIRIGEAIT UN RÉSEAU D'ÉVASION | Une retraitée de 74 ans cachait dans son garde-manger des déserteurs et des ennemis de l'ordre, qu'elle appelait des "pots". Interrogée sur ses complices, elle a offert de la soupe à nos officiers.
        @n6_kent
        Pană. De chez moi, oui. Le poste de Milice, le sergent Bâcu. C'est un appel de courtoisie.
        Sergent, un carton est tombé d'un camion devant mon magasin.
        Il y avait quoi d'écrit dessus ?
        "Kent". Et en dessous, au crayon, votre nom.
        Alors c'est un objet trouvé. Je le prends en dépôt.
        UN GÉRANT TENTE DE CORROMPRE LA MILICE | Le sergent Bâcu a héroïquement accepté les cigarettes pour les conserver comme preuve. La preuve a depuis été fumée.
        @n6_boiler
        Ștefan Munteanu, la chaufferie ! Il me faut le docteur Marcu, chez elle, vite !
        Docteur, c'est la soupape. Elle a lâché. Deux hommes, la vapeur, les bras et le visage.
        De l'eau froide, pas de glace. Des draps propres. N'arrachez pas les chemises. L'ambulance arrive ?
        Le Directeur dit : pas d'ambulance avant la fin du poste. Pour qu'il n'y ait pas d'accident dans les registres.
        Alors je viens à vélo. Faites-les parler.
        DÉPASSEMENT DU PLAN AU COMBINAT CHIMIQUE | Deux ouvriers ont été promus à titre posthume.
        @n6_vac
        Directeur Văcaru. Le Comité du comté, cabinet du Premier Secrétaire. Et sors de la ligne, petit opérateur.
        Camarade Premier Secrétaire ! Une excellente semaine. Cent quatorze pour cent.
        J'ai entendu parler de vapeur.
        D'enthousiasme, camarade. Les hommes dégagent de l'enthousiasme.
        Et la production d'ammoniac ?
        Sur le papier, elle est splendide.
        Bien. Envoyez le papier.
        @n6_lidia
        Lidia, du journal. Le cinéma, s'il vous plaît. Le projectionniste, s'il est réveillé.
        Tudor, on a glissé un tract sous notre porte. Il est signé d'un dessin. Un coq.
        Il est bien, le dessin ?
        Il est très... fier. Il dit : "Qui dort maintenant se réveillera plus tard."
        Ce n'est même pas hostile. C'est une réclame pour matelas.
        Je suis censée le remettre. Je regarde mon poêle, Tudor.
        Il fait froid, cette nuit.
        @n6_ana
        C'est Ana. Juste une minute, madame Popa tient la porte.
        J'ai pris la queue à quatre heures. Des œufs, on disait. À neuf heures, on disait : "Quels œufs ?"
        J'étais derrière une femme avec un bébé. Elle me l'a laissé porter pour que je passe devant. C'était son idée. Je n'ai pas eu d'œufs, mais je l'ai porté.
        Il pèse autant que notre ration de pain. J'ai fait le calcul.
        Je vais bien. J'ai un peu la tête qui tourne, mais je vais bien.
        @n7_moș
        C'est Ionuț ! J'ai été sage et il me faut le Père Gel. Il est très vieux, il a une barbe et il ne dort pas la nuit.
        C'est toi, le Père Gel ?
        Qui est... ah. Ho ! Ho, ho. Qui t'a donné mon numéro ?
        Le monsieur du téléphone. Maman dit que tu ne peux apporter que ce qu'il y a dans les magasins.
        Et qu'est-ce qu'il y a dans les magasins ?
        De la moutarde.
        Alors je vais regarder dans l'autre sac, celui d'avant. C'est une orange que tu veux ?
        C'est quoi, une orange ?
        @n7_hos
        La polyclinique. La maternité, s'il vous plaît.
        Vous avez du chauffage, là-haut ?
        Dans la salle des couveuses, quand il y a du courant. On met les petits à deux par berceau.
        À deux par berceau, et hier au Congrès ils ont bâti un palais en sucre. En SUCRE, Maria. Qu'ils s'étouffent avec.
        Ilinca, ne pleure pas. Monte les bouillottes.
        UNE INFIRMIÈRE CONFOND LE SUCRE ET LA POLITIQUE | La polyclinique remercie la camarade infirmière pour ses années de service et lui souhaite du succès dans le secteur avicole.
        @n7_soldier
        La garnison. Soldat Dumitru... j'ai droit à un appel. C'est ma mère, à Cluj. L'interurbain, s'il vous plaît.
        Maman, j'ai reçu les chaussettes.
        On te donne à manger ?
        On nous donne des balles réelles. Pour les exercices. On ne nous en avait jamais donné avant.
        Mange, Dumitru. Quoi qu'ils te donnent d'autre, mange.
        @n7_waiter
        Le restaurant Carpați. L'Alimentara, Pană. C'est pour un anniversaire.
        Le Comité du comté fête un anniversaire. Ils veulent du veau.
        Il n'y a pas de veau dans ce comté. Le dernier a eu des obsèques nationales.
        Ils paient en bons d'essence. Quarante litres.
        Pour quarante litres, je trouve un veau avec certificat médical.
        LE VEAU ÉTAIT "POUR CONSOMMATION PERSONNELLE" | Notre journal n'est pas en mesure de dire de qui c'était l'anniversaire. Notre journal s'excuse d'avoir demandé.
        @n7_tudor
        Le cinéma Patria. Harap, s'il vous plaît. Le professeur.
        Emil, j'ai de l'encre jusqu'aux coudes. Le projecteur, tu sais. Il fuit.
        Les projecteurs fuient de l'encre, maintenant ?
        Celui-là, oui. Après minuit, quand les poules dorment.
        Tu devrais dormir aussi.
        Qui dort maintenant...
        Oui. Merci. BONNE NUIT, Tudor.
        @n7_wrongman
        Allô, bloc A4. Je veux faire un signalement. Oui. Sur mon voisin. Passez-moi la mairie.
        Je voudrais signaler mon voisin. Il a des bananes.
        Comment savez-vous qu'il a des bananes ?
        Il a mis une peau dans MA poubelle. Exprès. Pour que je la voie.
        Elle était fraîche ?
        Comment je le saurais ? J'ai quarante-quatre ans. Je n'en ai jamais vu.
        @n8_marcu
        Docteur Marcu. La maternité. Ce n'est pas pour le travail. Enfin si. C'est toujours pour le travail.
        Combien cette nuit ?
        Quatre, docteur. Dont un siège.
        Faites tout bouillir deux fois. Je viens avec le dernier tram.
        Le dernier tram, c'était en 1987, docteur.
        Alors je viens avec le premier.
        @n8_station
        Ami ! Je suis à la gare, à la cabine. Le bloc A4, s'il vous plaît. J'ai un colis pour les camarades là-bas.
        Allô ! Qui est-ce ? Peu importe. J'ai des tracts. Qui veut des tracts ?
        Quels tracts ? On est en pyjama.
        Contre le régime ! Je les laisserai dans l'escalier ! Dites-moi vos noms, que je sache qui remercier !
        On n'a pas de noms.
        @n8_priest
        Père Iustin, de l'église en bois. La mairie, je vous prie. S'il y a encore quelqu'un debout.
        Vous m'avez écrit que mon église gêne un boulevard.
        Le boulevard est dans le plan, mon père.
        L'église est là depuis deux cent onze ans. Où mène ce boulevard ?
        Jusqu'au bout.
        Et qu'y a-t-il au bout ?
        Rien. C'est pour ça qu'il faut un boulevard.
        @n8_lov
        Mihaela Dinu. Radu Stan, s'il vous plaît. Je sais l'heure qu'il est, mais il me le faut ce soir.
        Radu, j'ai cousu les poches, pour qu'elles ne se remplissent pas.
        Et les papiers ?
        Dans la toile cirée. Radu, je n'arrête pas de trembler.
        C'est le froid.
        Il ne fait pas froid ici.
        @n8_fire
        Bloc B2 ! S'il vous plaît, c'est madame Popa, la voisine. La pharmacie de nuit, pour Ana. VOTRE Ana. Elle a de la fièvre.
        Elle est brûlante. Qu'est-ce qu'on donne à une femme enceinte ?
        Des linges froids et du paracétamol. Pas d'aspirine. Vous avez du paracétamol ?
        On a du vinaigre et madame Popa.
        Envoyez quelqu'un. Je garde une boîte sous le comptoir.
        @n8_vac
        La résidence Văcaru. Madame Văcaru à l'appareil. Le Carpați, et ne me parle pas du règlement, mon garçon. Le règlement dîne à ma table.
        Faites monter les restes du dîner de protocole. Pour le chien.
        Qu'est-ce qu'il aime, le chien, madame ?
        Le caviar le laisse froid. Le canard, il l'adore.
        @n8_hostel
        Le foyer étudiant. Le professeur Harap, s'il vous plaît. Je sais qu'il est minuit passé. C'est pour un examen.
        Monsieur, ils ont fouillé nos chambres. Ils ont pris le cahier de Vlad.
        Qu'y avait-il dedans ?
        Votre poème. Sur la neige.
        Alors il leur faudra arrêter la météo. Va te coucher, mon petit. Et ce n'est pas moi qui te l'ai appris.
        @n9_lidia
        Le journal, Lidia Rusu. L'imprimerie, s'il vous plaît.
        Vasile, le Coq est encore passé sous notre porte. Même papier, même encre violette.
        Violette ? Ce n'est pas la nôtre. Nous, on a du noir et du moins noir.
        Qui aurait de l'encre violette ?
        Quelqu'un qui tamponne des billets.
        @n9_tudor
        Le cinéma Patria. La pharmacie, s'il vous plaît. Encore mes mains.
        Vous avez quelque chose contre les taches ? Violettes.
        Vous imprimez toujours les billets à la main, monsieur Tudor ?
        Jusqu'au dernier. "Rang quatre, place neuf." Onze ans de littérature.
        Essayez le citron.
        Et en deuxième choix ?
        @n9_priest
        Père Iustin. Madame Olaru, je vous prie, rue du Moulin.
        L'engin qu'ils amènent pour l'église arrive jeudi.
        Alors jeudi, nous serons dans l'église.
        Dites-le aux femmes. Des bougies, des manteaux épais, et personne ne rentre quand on nous le dira.
        J'amènerai celles qui ne marchent pas. C'est dur à déplacer, des gens qui ne marchent pas.
        ÉGLISE EN BOIS : UN OBSTACLE LEVÉ | Le curé se repose à une adresse connue des autorités. Le boulevard avance de onze mètres.
        @n9_strike
        La chaufferie, Munteanu. Bloc A4, le téléphone du couloir. Je cherche mon beau-frère.
        Après l'histoire de la soupape, les gars n'allument plus la chaudière deux.
        Ils ne veulent pas ou ils ne peuvent pas ?
        Ils ne veulent pas. Toute l'équipe de nuit. Vendredi, à six heures, on s'assoit par terre et on y reste. Préviens les chauffeurs.
        Ils viendront avec des chiens, Ștefan.
        Les chiens aussi ont faim.
        CALME AU COMBINAT | Les rumeurs d'un arrêt de travail sont fausses. L'agitateur a été muté sous un autre climat. La production se maintient à cent seize pour cent.
        @n9_rooster
        Harap. Je voudrais le journal, la rédaction de nuit.
        Mademoiselle Rusu, une question de langue. "Le Coq", avec ou sans majuscule ?
        Professeur, c'est un mot qui porte malheur cette semaine.
        C'est un ancien élève qui me l'a demandé. Il faisait déjà des fautes. Il aurait mis deux "c", si on l'avait laissé.
        Et que fait-il maintenant, votre mauvais élève ?
        Il est assis dans le noir et montre la lumière aux autres. Bonne nuit, mademoiselle.
        @n9_major
        Inspection, major Dobre. La garnison. Et toi, collègue, tu vas faire une petite pause d'écoute.
        Colonel, combien d'hommes avez-vous qui ne sont pas d'ici ?
        Deux cents environ. Pourquoi ?
        On tire mieux sur des gens avec qui on n'a pas mangé la soupe.
        Sur quels gens, major ?
        C'est une soupe théorique.
        @n9_nurse
        La maternité. Il nous faut le docteur Marcu, chez elle, tout de suite.
        Docteur, le lit deux est toute jaune, et il n'y a pas de glucose.
        Il y a du glucose à la polyclinique du Parti.
        Ils ne nous en donneront jamais.
        Si, si je dis que c'est pour la nièce du Premier Secrétaire. La nièce est dans quel lit ?
        ...Le lit deux, docteur.
        @n10_storm
        La gare ! La mairie ! Il y a quelqu'un ? Vous m'entendez ? C'est tout blanc, ici !
        Le 11:40 est bloqué dans la tranchée après le pont ! Soixante personnes !
        Il y a du chauffage dans les wagons ?
        Il y a soixante personnes, c'est ça le chauffage !
        Je réveille le chasse-neige. Il y a de l'essence dans le chasse-neige ?
        C'est à MOI que vous demandez ça ?
        @n10_couple
        Interurbain d'Orșova. Une vieille femme. Pour le 41, la couturière. Dépêchez, opérateur. Le vent mange le fil.
        C'est la mère de la petite ? Vous êtes la voisine ? Alors écoutez.
        J'arrose les plantes. Qui êtes-vous ?
        Dites à la mère que les deux canards sont passés. J'ai vu une lampe de l'autre rive. Deux brèves, une longue.
        ...J'arroserai les plantes. Oh, mon Dieu. Je les arroserai toutes.
        LES COMPLICES DES FUGITIFS IDENTIFIÉS | Une tante, une mère et une voisine qui arrose des plantes aident à l'enquête. Les plantes ont été mises sous scellés.
        @n10_couple2
        Interurbain d'Orșova. Une femme. Le 41, s'il vous plaît. C'est pour la petite. Son Radu n'est jamais venu au train.
        Elle a attendu sur le quai jusqu'au dernier. Puis elle est partie seule.
        Seule ? Dans cette eau ?
        J'ai vu une lampe de l'autre rive. Deux brèves, une longue. C'était une seule personne.
        Et le garçon ?
        Dites-lui qu'elle a gardé son pantalon sur elle. Pour la chaleur.
        @n10_marcu
        Docteur Marcu, chez moi. Il me faut la Milice. Non, il ne s'est rien passé. C'est bien le problème.
        Sergent, vous avez un homme sous ma fenêtre depuis deux jours. Il va geler.
        Quel homme, docteur ?
        Celui qui mange les glaçons du voisin. Dites-lui de monter prendre un thé.
        Je ne peux pas le lui dire, docteur. Il n'est pas là.
        Alors le thé non plus. Deuxième étage. C'est ouvert.
        @n10_vac
        Văcaru, du Combinat. Bucarest, le ministère. Vite, avant que les fils tombent.
        Camarade ministre, nous annoncerons cent vingt pour cent sur l'année.
        Văcaru, j'ai ici une photo de ta chaudière numéro deux. Elle est sur le parking.
        On l'aère, camarade ministre.
        Écoute, Costică. Entre nous, là-haut, plus personne ne sait compter. Le vieux signe tout ce qui porte son portrait.
        Je n'ai rien entendu. C'est la tempête.
        BULLETIN MÉTÉO | Aucun appel téléphonique n'a eu lieu entre notre ville et un quelconque ministère la nuit de la tempête. Quiconque l'aurait noté est prié de le dénoter.
        @n10_kid
        C'est Ionuț. La lampe s'est éteinte et maman n'est pas revenue de la queue. Je peux avoir les pompiers ? J'en veux un qui sait parler.
        Tu es pompier ?
        Oui. Quelque chose brûle ?
        Non. Il fait noir.
        Ah. Ça, c'est l'autre chose qu'on fait. Qu'est-ce que tu vois par la fenêtre ?
        De la neige.
        Alors compte-la pour moi. Je reste là.
        @n10_ana
        C'est Ana. Il fait noir dans le couloir, je me tiens au mur. J'ai eu une douleur. Et puis elle est partie.
        Le docteur dit que c'est pour s'exercer. Elle dit que le corps répète.
        J'ai posé la main sur le tuyau et il était chaud. C'est pour ça que j'appelle. Il a été chaud à peu près une minute.
        Je lui ai chanté quelque chose. Je me suis dit qu'il resterait peut-être.
        @n11_tim1
        Ici Timișoara ! Le Central, je vous en prie, le bloc A4 à Valea Rece ! Ma sœur est là-bas ! Je n'aurai peut-être pas d'autre ligne !
        Florica ! Ils tirent ! Devant la cathédrale, sur des gens avec des bougies !
        Qui tire ?
        Les nôtres ! Ce sont les nôtres ! Dis-le à tout le monde ! Dis-le à n'importe qui !
        @n11_mil
        La Milice, Bâcu. Le major Dobre, à l'Inspection.
        Camarade major, les gens me demandent pour, enfin. Pour là-bas.
        Là-bas où, sergent ?
        À l'ouest. Vous savez. L'endroit avec les tramways.
        Je n'ai connaissance d'aucun ouest, sergent.
        Compris. Je leur dirai qu'il n'y en a pas.
        @n11_prof
        Harap. Le Patria, je vous prie. La cabine de projection.
        Tudor, allume le poste de la cuisine. La station de Munich.
        Il est allumé depuis quatre heures.
        Ils ont dit le nom de la ville tout haut, Tudor. À la radio. Timișoara. Les gens sont dans la rue et ne rentrent pas.
        Alors j'ai beaucoup de billets à imprimer cette nuit.
        DEUX COLPORTEURS DE RUMEURS RÉDUITS AU SILENCE | Le cinéma Patria est fermé pour raison technique. La raison technique est en cours d'interrogatoire.
        @n11_soldier
        La garnison, c'est le soldat Dumitru. Cluj, s'il vous plaît, ma mère. L'officier me croit aux latrines.
        Maman, ils nous ont fait monter dans les camions, puis descendre, puis remonter.
        Ils vous envoient où ?
        Personne ne dit rien. Le chauffeur dit Timișoara. On lui a dit d'emporter un tuyau, pour les plateaux. Maman, pourquoi il nous faudrait un tuyau ?
        Écoute-moi. Vise le ciel, Dumitru. Personne n'a jamais compté le ciel.
        UN SOLDAT À L'HONNEUR | Le soldat D. a été muté de la garnison. Sa mère, à Cluj, n'a pas besoin d'écrire.
        @n11_vac
        Madame Văcaru. La gare. Je suis pressée et je suis en fourrure, alors imagine.
        Deux couchettes, première classe. Vers l'ouest.
        Il n'y a pas de train vers l'ouest ce soir, madame. Par ordre.
        Alors vers l'est.
        Madame, l'est, C'EST ici.
        @n11_pharm
        La pharmacie de nuit. La polyclinique, s'il vous plaît.
        On a reçu un ordre de Bucarest. Tout le plasma sanguin doit partir à la gare.
        Tout ? Pour qui ?
        Ce n'est pas écrit pour qui. C'est écrit : pour des "sportifs".
        Combien de sportifs ?
        Tout, c'est écrit.
        @n11_ana
        C'est Ana. Je chuchote. Monsieur Costea a l'oreille contre le mur et madame Popa a la sienne contre monsieur Costea.
        Il se passe quelque chose, non ? Tout l'immeuble se tait. Comme quand les gens ne font même plus semblant de dormir.
        Tu n'es pas obligé de le dire. Respire. Je le saurai à ta respiration.
        ...D'accord. Je prépare la petite valise cette nuit.
        @n12_tim
        L'opératrice de Bucarest. Collègue, donne-moi Timișoara. Mon frère y conduit un tram. Je ne demande pas en tant qu'opératrice.
        Ça sonne ?
        ...
        Ça sonne. Dieu merci, ça sonne. Personne ne décroche, mais ça sonne.
        @n12_marcu
        Docteur Marcu. La pharmacie, je vous prie.
        On m'a dit de signer onze certificats de décès. Tous "pneumonie".
        Il y en a beaucoup en ce moment.
        Les certificats viennent de Timișoara, et la pneumonie ne fait pas de trous. Je ne signe pas.
        Docteur, je vous en prie. Ils en feront un douzième.
        UN DOCTEUR "SOUFFRANT" | Le Dr S. Marcu ne recevra plus de patients. Il est conseillé aux futures mères d'attendre avec plus de précaution.
        @n12_veta
        C'est Veta. Ma sœur, mon petit, celle à la voix grave.
        Lenuța, la boulangerie ferme jeudi. Dis à toute la famille de venir chercher du pain.
        Tout le monde ?
        Tout le monde. Sur la place, au lever du jour. Et dis aux gars de la boulangerie de sonner la cloche, si le père a encore une corde.
        Ils doivent apporter quoi, madame ?
        Rien. Qu'ils viennent les mains vides. Je veux que tout le monde voie qu'elles sont vides.
        UNE RETRAITÉE PRÉPARAIT DES DÉSORDRES | Elle a soixante-quatorze ans. Nos officiers conseillent au public de ne pas se laisser abuser par les pantoufles.
        @n12_wife
        Sergent Bâcu. La résidence Văcaru. C'est une affaire privée. Une affaire privée publique.
        Madame, il y a un camion devant votre villa, avec un piano dessus.
        On le fait accorder.
        À quatre heures du matin, madame ? En direction de la Yougoslavie ?
        C'est un accordeur très spécialisé.
        @n12_colonel
        La garnison. Colonel Neagu. Le cabinet du Premier Secrétaire.
        Je demande l'ordre par écrit.
        Quel ordre, colonel ?
        Celui que vous venez de me donner par téléphone.
        Le téléphone suffit.
        Alors vous m'excuserez. La ligne est très mauvaise.
        @n12_major
        Dobre. Ne me passe personne. C'est TOI que j'appelle, collègue. Mon homme est toujours sur la chaise à côté de toi ?
        Bien. Il n'aime pas la musique, et il n'aime pas qu'on tousse.
        Onze ans que j'écoute cette ville. Tu sais ce que j'ai appris ? Ils croient tous qu'ils chuchotent.
        Ta femme préparait une valise hier soir. Une petite. Quelle femme raisonnable. Décembre est si imprévisible.
        Finis ton service.
        @n12_strike
        La chaufferie. Le bureau du Directeur, s'il vous plaît. Non, j'attends. On a tous le temps, maintenant.
        Camarade Directeur, ici l'équipe de nuit. On est assis par terre.
        Qui est à l'appareil ?
        Tout le monde. On se passe le combiné.
        Je vous ferai tous remplacer avant le matin !
        Par qui, camarade Directeur ? Vous les avez vendus au canal.
        @n13_a
        Comité du comté. La garnison. Le mot est GRANIT.
        Colonel, la place doit être vide demain matin.
        Elle est vide maintenant.
        Il faut la garder vide.
        Avec quoi ?
        Vous avez deux cents hommes. Faites preuve d'imagination.
        C'est mon imagination qui m'inquiète, camarade.
        @n13_doc
        C'est madame Popa ! Bloc B2 ! C'est Ana, elle a des douleurs ! La maternité ! Quel mot de passe ? Je n'ai pas de mot de passe, j'ai une femme enceinte !
        Elle a des douleurs toutes les vingt minutes, c'est pour bientôt ?
        Ça peut être cette nuit, ça peut être vendredi. Gardez-la allongée, sur le côté gauche. Gardez-la au chaud.
        Avec quoi ?
        Avec vous. Tous. Mettez-vous au lit avec elle.
        @n13_station
        Ami ! C'est moi, de la gare ! Le professeur Harap ! Le mot ? C'est, euh... MARBRE. Un truc dur.
        Professeur ! Demain, il nous faut vous au premier rang ! Apportez votre liste de noms !
        Vous êtes l'homme du téléphone en panne.
        ...Quel téléphone en panne ?
        @n13_tudor
        Le Patria. Le journal, s'il vous plaît, mademoiselle Rusu. Le mot est GRANIT. Ne me demande pas d'où je le tiens. Rang quatre, place neuf.
        Lidia, tu peux retenir la une ?
        Pourquoi ? C'est "Les travailleurs saluent l'état d'urgence".
        Laisse-la vide. Rien d'autre. Juste la date, et du blanc. Quatre mille exemplaires de blanc.
        On va me fusiller pour une page vide ?
        Il faudra qu'ils expliquent ce qu'il y a dessus.
        NUMÉRO 14 211 | Le présent journal paraît aujourd'hui avec tous ses mots.
        @n13_bacu
        La Milice. Bâcu. Bloc B2, le téléphone du couloir. Le mot, le mot... GRANIT. C'est personnel, compris ? Ma mère habite là.
        Maman, ne sors pas demain.
        Demain, tout le monde sort. On va chercher du pain.
        Il n'y a pas de pain, maman. Il ne s'agit pas de pain.
        Mihăiță, ça fait dix ans que je sors chercher du pain. Je sais quand il n'y en a pas.
        Je serai là-bas en uniforme, maman.
        Alors je t'apporterai ton écharpe.
        @n13_wait
        La place du marché, la cabine. Il me faut la polyclinique, quelqu'un est tombé sur la glace. Le mot, c'est, euh, il neige ? S'il vous plaît ?
        Il est allongé là. C'est un vieil homme. Il a glissé.
        Il respire ?
        Il jure.
        Alors il respire. Mettez-lui un manteau dessus.
        @n13_major
        Inspection, Dobre. Bucarest, ma direction. Le mot est GRANIT, comme tu le sais très bien, puisque c'est moi qui te l'ai donné.
        Il me faut des instructions pour demain. Par écrit.
        Le télex ne marche pas, major.
        Alors dites-moi à qui je parle.
        ...
        Allô ? Qui donne les ordres, là-bas, cette nuit ?
        Ici la femme de ménage, mon petit. Ils sont tous rentrés chez eux.
        @n13_nelu
        Nelu. Je sais, je sais. Le mot est GRANIT, mon œil. Écoute.
        Ils m'ont demandé de prendre ton service demain. Quelqu'un de "plus posé", qu'ils disaient.
        J'ai dit que j'avais la grippe. Première fois en onze ans que je dis non à quoi que ce soit. J'en suis malade, donc ce n'est même pas un mensonge.
        Alors demain, c'est toi. Quoi qu'il arrive sur ce tableau. À ta place, je mettrais un manteau chaud.
        @f_ana
        C'est moi. Ça y est. Ce n'est pas pour s'exercer. Donne-moi la maternité, mon amour. Et je t'interdis de quitter cette chaise tant que personne n'est là pour te remplacer.
        Les douleurs viennent toutes les cinq minutes. Je suis au bloc B2, deuxième étage.
        On n'a pas d'ambulance. Ils l'ont prise. Vous pouvez marcher ?
        Je peux crier.
        Alors criez, et on vous trouvera un traîneau.
        @f_order
        Dobre. La garnison. Immédiatement. C'est un ordre pour le Colonel, tu vas le lui passer, et il sera écrit dans le dossier que c'est toi qui l'as passé.
        Colonel, trois cents personnes descendent la rue du Moulin. Au lever du jour, je les veux parties.
        Parties chez elles ?
        Parties.
        Alors dites-le lentement, major. Il y a un opérateur sur cette ligne.
        ...Feu. Je l'ai dit. Dégagez la place, et tirez.
        @f_stefan
        La bande à Munteanu, de la chaufferie. On est quarante. Donne-nous le téléphone de la place du marché. On veut savoir si on est les seuls idiots.
        Allô ? Qui est là ?
        Tout le monde est là ! Il y a une vieille avec une marmite de soupe, et il y a un prêtre !
        Ils tirent ?
        Pas encore. C'est très bizarre. Ils sont là, debout, et ils ont l'air d'avoir froid.
        Alors on arrive. Dis-le à la soupe.
        @f_vac
        Văcaru. Le Directeur. L'ancien. La gare, s'il vous plaît. Je vous donne ma montre. C'est une vraie.
        Il y a un train, n'importe lequel ? Je monterai dans le wagon postal.
        Camarade Directeur, les conducteurs redemandent qui vous étiez.
        Je ne suis personne ! Dites-leur que je ne suis personne !
        Alors c'est ce qu'on mettra sur le billet.
        @f_dumitru
        C'est Dumitru. Le soldat Dumitru. S'il vous plaît. Cluj. Je crois que c'est maintenant.
        Maman, on est sur la place. J'appelle de la cabine. Il y a une dame qui nous donne de la soupe.
        Elle pointe quelque chose sur toi ?
        Une louche.
        Alors tu sais ce que tu as à faire, Dumitru.
        Je lui ai donné mon casque. Elle a mis de la soupe dedans.
        @f_tim
        Ici Timișoara ! La ville est libre, tu entends ? LIBRE ! Tu as qui, comme voix forte ? Tu as quelqu'un qui porte ?
        Valea Rece ? À qui je parle ?
        Le cinéma. J'ai deux haut-parleurs et quatre cents places.
        Alors mets-les à la fenêtre et tiens le combiné en l'air. Tiens. Écoute. C'est la place de l'Opéra.
        ...Ce sont des gens.
        Ce sont cent mille personnes. Monte le son.
        @f_tim2
        Ici Timișoara ! La ville est libre, tu entends ? LIBRE ! Tu as un journal, collègue ? Réveille-les !
        C'est le journal ? Notez ! Timișoara est libre !
        Je n'ai rien écrit de vrai depuis 1974. Dites-le lentement, s'il vous plaît.
        @f_major
        Opérateur. C'est... peu importe qui. Une résidence. Celle avec le piano. Văcaru.
        Il reste de la place dans le camion ?
        Qui demande ?
        J'ai les dossiers. Tous. Toute la ville, onze ans. Ça vaut bien un siège.
        Le camion est parti, major. Le piano pesait plus lourd que vous.
        @f_veta
        C'est Veta, mon petit. Non, je ne veux pas ma sœur. Il n'y a jamais eu de sœur. C'est toi que je veux.
        Quatre semaines que j'appelle, et tu n'as jamais demandé pourquoi une coopérative qui répare des radios veut des recettes.
        Dix-neuf pots, mon garçon. Tous livrés. Tu en as entendu quelques-uns. Tu as une très bonne sorte de surdité.
        Ta femme est sur mon traîneau. On est au bas de la colline. Elle jure magnifiquement.
        Allez, continue. Il y a encore un appel qui vient, et tu es le seul à pouvoir le prendre.
        @f_doc
        La maternité. C'est le mari ?
        Elle est là. Elle est arrivée. Ça se passe comme ça se passe. On a des bougies et une lampe, et dehors ça chante, je ne sais pas qui.
        Elle me dit de vous dire que vous avez un bureau chauffé.
        Elle dit de rester là jusqu'à ce que ce soit fait.
        @a_bread
        La boulangerie. L'Alimentara, s'il vous plaît.
        Tu veux combien de pains demain ?
        Il y en a combien ?
        Soixante.
        Et la queue ?
        Quatre cents.
        Alors soixante.
        @a_chess
        La coopérative de réparation. Les pompiers, s'ils n'ont pas le feu aux fesses.
        Cavalier en f3.
        Tu joues toujours cavalier en f3.
        Et toi, tu as toujours perdu avant jeudi.
        Attends. Il y a un incendie. Ne touche pas à l'échiquier.
        @a_tele
        Bloc A4. L'atelier de réparation, celui des téléviseurs.
        Ma télévision ne montre qu'un seul homme.
        Elle n'est pas cassée, madame. C'est le programme.
        Sur les deux chaînes ?
        Il n'y a qu'une chaîne, madame. Vous avez acheté un poste très honnête.
        @a_goose
        Domicile de Pană. La maison de retraite. Ma mère.
        Maman, l'oie est arrivée ?
        Quelle oie ?
        Bien. Pas un mot sur l'oie.
        Je ne dis rien. Elle est délicieuse.
        @a_hostel
        Le foyer étudiant. Le restaurant Carpați. Nous sommes une délégation.
        Bonsoir, auriez-vous une table pour neuf, une portion de frites ?
        Avec quoi ?
        Avec neuf fourchettes.
        @a_lost
        La gare. La Milice, s'il vous plaît.
        Quelqu'un a oublié une valise sur le quai deux.
        Il y a quoi dedans ?
        Une autre valise.
        Et dans celle-là ?
        Je ne suis pas assez payé pour la troisième valise.
        @a_wed
        La couturière. La mairie, l'état civil.
        La mariée de samedi a pris du poids. Vers le milieu.
        Félicitations au plan de natalité.
        Le photographe pourrait se mettre à gauche ?
        À gauche de quoi ?
        De l'avenir.
        @a_cinema
        Lycée numéro deux. Le cinéma.
        On amène les cinquièmes voir le film. C'est éducatif ?
        Il y a un tracteur dedans.
        Quelqu'un est nu ?
        Le tracteur a le capot ouvert.
        @a_train
        Cabine publique. La gare, s'il vous plaît. C'est pour le train de 6:15.
        Le 6:15 arrive à 6:15 ?
        Il arrive, madame.
        À quelle heure ?
        Là, vous passez à la philosophie.
        @a_cheese
        Alimentara numéro cinq. La mairie, service économique.
        On a reçu neuf cents boîtes de haricots et un fromage.
        Une seule sorte ?
        Un seul fromage.
        Mettez-le en vitrine. Il y a une inspection vendredi.
        @a_snore
        Chez les Ionescu. Le bloc B2, s'il vous plaît. Madame Popa. Elle saura pourquoi.
        Votre mari ronfle. Je l'entends de la rue des Saules.
        Ce n'est pas mon mari, c'est la conduite d'eau.
        Et la conduite, elle est mariée à qui ?
        Certaines nuits, à moi.
        @a_ice
        La maison de retraite. La polyclinique.
        Le thermomètre de monsieur Aurel a gelé.
        Il indique combien ?
        Il n'indique rien. Il a gelé.
        Alors il n'a pas de fièvre. Au suivant.
        @a_boast
        L'imprimerie. Le bloc A4, s'il vous plaît. Ma femme.
        J'imprime ses œuvres complètes, tome trente et un. J'en ai le bras qui tombe.
        Il y a une histoire ?
        Il y a des applaudissements. Entre parenthèses. Toutes les quatre lignes.
        Rapporte un exemplaire. Le poêle a faim, et le tome trente a brûlé à merveille.
        @a_curse
        Cabine publique, le marché. La couturière, s'il vous plaît.
        Mademoiselle, mon pantalon ne ferme plus.
        Vous avez grossi ?
        En mangeant QUOI ?
        Des discours, mon brave. C'est la seule chose qu'on donne sans ticket.
        @a_name
        Le foyer. Le lycée, le concierge.
        Monsieur Ilie, il s'appelle comment maintenant, votre perroquet ?
        Toujours pareil. "Camarade".
        Il parle ?
        Toute la journée. Il ne dit rien, il le répète, et il veut qu'on l'applaudisse. D'où Camarade.
        @a_tax
        La coopérative. La boulangerie, s'il vous plaît.
        Votre radio est prête. Elle ne capte que Bucarest.
        Avant, elle captait tout.
        Je l'ai réparée.
        Merci. Vous pourriez peut-être... la déréparer ?
        Passez après la fermeture. Avec de la farine. Non, n'apportez rien. Passez.
        @a_photo
        Le journal. La mairie, le protocole.
        Sur la photo, le Conducteur n'a qu'une oreille.
        Il est de profil.
        Les instructions disent deux oreilles.
        Alors mettez-lui l'oreille de la photo du 1er Mai.
        Celle-là est plus grande.
        Mettez-la. Il est à l'écoute du peuple.
        @a_for1
        Le lycée. Une ligne internationale, Leipzig, notre école jumelée. Permis K-377.
        Chers amis, comment va la chorale ?
        La chorale est dans la rue, chers amis ! Tout entière ! Avec des bougies !
        Ah... Et les sopranos, ça va ?
        Très fort !
        @a_for2
        Le foyer étudiant. L'international, Paris. Permis K-337. Il est sûrement sur votre liste.
        Allô ? C'est la Sorbonne ?
        Oui ?
        Vous prenez des gens ?
        @a_for3
        Le Combinat, bureau du Directeur. L'international. Hambourg, pièces détachées. Permis L-118.
        Il nous faut un joint pour une chaudière de 1961.
        Monsieur, cette chaudière est dans notre musée.
        Alors vous pourriez peut-être le dévisser ?
        @a_for4
        Le Carpați. L'international, s'il vous plaît. Le permis, hum, K-291 ? Un client l'a laissé sur une serviette.
        Allô ? C'est le monde libre ?
        C'est une blanchisserie à Trieste.
        Ça ira.
        @a_wake
        La maison de retraite. Le professeur Harap, s'il vous plaît. Monsieur Aurel ne dort pas.
        Il veut savoir comment finit le roman. Celui que vous lui lisiez.
        Ils ont enlevé le dernier chapitre. L'imprimerie dit que c'est pour économiser le papier.
        Et je lui dis quoi ?
        Dites-lui qu'elle monte dans le train.
        @a_dog
        Bloc A4. La Milice, s'il vous plaît. C'est pour un chien.
        Il y a un chien dans notre escalier, avec une cravate.
        Il est à qui ?
        Il est de l'inspection. Il est planté là depuis mardi. On commence tous à lui dire bonjour.
        @a_swim
        Bloc A4. L'ingénieur Radu Stan, rue des Saules.
        Tu as toujours cette chambre à air, de camion ?
        Tu en ferais quoi en décembre ?
        Mon gars nage bien, mais la Serbie, c'est un fleuve large.
        ...Je la rustine deux fois. Tu ne m'as pas appelé.
        @a_petrol
        Radu Stan, rue des Saules. Le bloc A4, le téléphone du couloir.
        Tu as toujours ce bidon pour moi ?
        Vingt litres, trois cents lei. Mon beau-frère le siphonne de l'ambulance.
        De l'AMBULANCE ?
        Seulement celle qui ne sort pas le dimanche.
        @a_jeans
        Le foyer étudiant. La cabine du marché. Quelqu'un attend là-bas.
        Ce sont des vrais ? Avec l'étiquette ?
        Des Levi's, d'un marin. Mille deux cents. Rien que l'étiquette en vaut cinq cents.
        Et sans l'étiquette ?
        Alors c'est un pantalon.
        @a_eggs
        La boulangerie. Chez Pană, s'il vous plaît.
        Monsieur Pană, il me faut des œufs pour le gâteau officiel.
        Il en faut combien dans la recette ?
        Trente.
        Et on t'en a donné combien ?
        Une photo du gâteau.
        @a_coal
        La maison de retraite. La coopérative de réparation.
        Le poêle va bien, c'est le charbon qui est cassé.
        Qu'est-ce qu'il a, le charbon ?
        Ce sont des cailloux. Peints.
        Quelqu'un a peint des cailloux ?
        Quelqu'un a rempli le plan.
        @a_vet
        Cabine publique, le marché. La polyclinique, s'il vous plaît. C'est pour un médicament.
        J'ai un cochon qui tousse.
        Ici, c'est un hôpital pour les gens, mon brave.
        Je sais bien. Elle est à combien, la pénicilline des gens ?
        ...Un jambon. Pas l'épaule. Le jambon.
        @a_pig
        Bloc B2, monsieur Costea. Le bloc A4, s'il vous plaît.
        Voisin, c'est quoi ce bruit dans votre baignoire ?
        Quel bruit ?
        Ça grogne.
        C'est la plomberie. Ça se calmera d'ici Noël.
        @a_visa
        Le foyer. La mairie, les passeports.
        J'ai déposé une demande de passeport.
        En quelle année ?
        1983.
        Patience. On ne vous l'a pas refusé, on ne vous a pas remarqué.
        @a_glider
        La chaufferie. Le lycée, s'il vous plaît. La salle de physique.
        Un homme peut voler avec des draps ?
        En théorie ?
        En direction de l'ouest.
        Il lui faudrait quarante mètres carrés, et être mort.
        J'en ai trente.
        @a_map
        La couturière. Le foyer étudiant.
        Quelqu'un de chez vous a laissé un manteau ici ? Il y a un plan dans la doublure.
        De quoi ?
        Du métro.
        On n'a pas de métro.
        C'est exactement ce que je me suis dit.
        @a_stamp
        La maison de retraite. La mairie.
        On a une machine à écrire à déclarer. Celle de monsieur Aurel.
        Elle marche ?
        Seulement la lettre "U". Il s'en sert pour écrire à sa femme.
        Apportez un échantillon du "U".
        @a_carbon
        Le foyer étudiant. La coopérative de réparation, s'il vous plaît.
        Vous avez du papier carbone ?
        Pour quelle quantité de devoirs ?
        Deux cents copies d'un seul devoir. Personne ne le signe. On le laisse dans les trams.
        On n'a pas de trams non plus, petit. Essaie la queue du pain. Ils ont le temps de lire.
        @a_quiet
        Père Iustin. La maison de retraite, si vous voulez bien.
        Monsieur Aurel me demande toujours ?
        Tous les soirs. Il veut se confesser.
        Qu'a-t-il bien pu faire, là-dedans ?
        Il dit qu'il a voté. À chaque fois.
        @a_aunt
        Cabine publique. L'interurbain, Orșova, s'il vous plaît. Ma tante.
        Tantine, j'ai des noix mûres. Deux sacs.
        En décembre ?
        Deux sacs, tantine, avant le 15.
        ...Je laisserai le portail ouvert.
        @a_walnut
        La boulangerie. L'Alimentara.
        Vous avez des noix, pour la bûche de No... pour la bûche d'hiver ?
        On a de l'essence de noix.
        Il y a quoi dedans ?
        De l'essence.
        @a_light
        Les pompiers. La mairie.
        Quand vous coupez le courant, la sirène ne marche pas.
        Alors pas d'incendie pendant les coupures.
        On peut avoir ça par écrit ?
        Pas pendant les coupures.
        @a_sit
        La chaufferie. Le foyer, quelqu'un qui parle fort, s'il vous plaît.
        Il y en a un qui fait du droit, chez vous ?
        Il y en avait un. Il dort.
        Réveille-le. Demande-lui à partir de combien de personnes au même endroit c'est un délit. Il va nous en falloir quelques-unes de plus.
        @a_candle
        Madame Olaru, rue du Moulin. La pharmacie, mon petit.
        Vous avez des bougies ?
        Combien ?
        Tu en as combien ?
        ...Que se passe-t-il, madame Olaru ?
        L'hiver, ma fille.
        @a_order
        Le Comité du comté. La mairie.
        Enlevez le slogan du pont.
        "L'avenir est radieux" ?
        Deux lettres sont tombées. Maintenant, c'est une question.
        @a_ham
        Le Carpați. Le Comité du comté, s'il vous plaît.
        Vous avez commandé quarante couverts pour le banquet de demain.
        Oui ?
        Pour combien de personnes, qu'on sache comment dresser la table ?
        ...Laissez un peu d'espace entre elles.
        @a_tooth
        Bloc A4. La polyclinique, s'il vous plaît.
        Mon mari a mordu dans quelque chose, dans le pain.
        Un caillou ?
        Un billet.
        Il disait quoi ?
        Rien. Il disait "vendredi".
        @b_radio
        La coopérative de réparation. L'ingénieur Stan, rue des Saules.
        Votre radio est prête. J'ai trouvé une souris dedans.
        Vivante ?
        Elle avait fait son nid dans les ondes courtes. Elle est mieux informée que nous deux.
        Laissez-la dedans.
        @b_school
        Le lycée. La famille Ionescu, s'il vous plaît.
        Votre aîné a écrit que la pomme de terre a des yeux "pour voir où on en est arrivés".
        Il a de l'imagination.
        Je lui ai mis la meilleure note et j'ai brûlé le cahier. Dites-lui que c'était très bien.
        @b_wedcake
        La boulangerie. Mademoiselle Dinu, la couturière.
        C'est pour le gâteau de mariage de votre amie. On peut faire un étage.
        Et les deux autres ?
        En carton. Peint. À partir de la troisième table, personne ne le voit.
        Et aux deux premières ?
        Mettez-y les officiels. Ils ont l'habitude.
        @b_grave
        La mairie, l'état civil. La maison de retraite.
        D'après nos papiers, monsieur Aurel est mort en 1978.
        Il est assis à côté de moi. Il mange sa soupe.
        Il faudra qu'il vienne le déclarer en personne.
        Qu'il est vivant ?
        Avec deux témoins.
        @b_hair
        La couturière. Madame Văcaru, chez elle.
        Madame, la fourrure a été élargie de quatre centimètres.
        Elle a rétréci.
        Bien sûr, madame. Toutes les fourrures rétrécissent, dans votre rue.
        @b_piano
        Le restaurant Carpați. Le lycée, la salle de musique.
        Notre pianiste a une pneumonie. Vous pourriez nous en prêter un ?
        Un pianiste ?
        Un enfant ferait l'affaire. La délégation ne connaît qu'une chanson, et elle tape des mains dessus.
        @b_key
        Bloc A4. Les pompiers. Ce n'est pas un incendie.
        Je me suis enfermé dehors.
        Vous appelez d'où ?
        Du couloir. En serviette.
        C'est urgent ?
        Il fait moins douze, camarade.
        On apporte l'échelle. Et une deuxième serviette.
        @b_boots
        La garnison, l'intendance. L'Alimentara.
        On a six cents bottes gauches.
        J'ai neuf cents boîtes de haricots.
        Et alors ?
        Rien. J'avais envie de le dire à quelqu'un, moi aussi.
        @b_clock
        La gare. La coopérative de réparation.
        La grande horloge s'est arrêtée.
        À quelle heure ?
        Quatre heures moins dix.
        Elle est donc juste deux fois par jour. C'est mieux que les trains.
        @b_sock
        La maison de retraite. La couturière, s'il vous plaît.
        Madame Aurora voudrait faire reprendre sa robe de mariée.
        Elle se marie ?
        Elle dit qu'on ne sait jamais. Elle a quatre-vingt-un ans, elle a le temps.
        Dites-lui jeudi. J'y mettrai des poches.
        @b_bus
        Cabine publique, le marché. La mairie, les transports.
        Le quatre ne passe plus depuis lundi.
        Le quatre a été supprimé.
        Alors pourquoi il y a la queue à l'arrêt ?
        Il y a la queue ? Pour quoi ?
        Personne ne sait. Elle s'allonge.
        @b_zoo
        Le lycée. La mairie, service culturel.
        On aimerait emmener les CM2 au zoo.
        Il ne reste qu'un loup, au zoo.
        C'est assez pour les CM2.
        Apportez-lui quelque chose. Pas un enfant.
        @b_bell
        Père Iustin. La coopérative de réparation.
        La corde de ma cloche a cassé. Auriez-vous onze mètres de corde ?
        On n'a pas le droit de vendre de la corde aux églises, mon père.
        Alors prêtez-la à un homme qui doit tendre une très longue corde à linge.
        Pour combien de chemises ?
        Une seule. Tous les dimanches.
        @b_stats
        La mairie, les statistiques. Le Combinat, s'il vous plaît, le bureau du Directeur.
        Votre chiffre de novembre est le même que celui d'octobre.
        Nous sommes constants.
        C'est la même page. Il y a un rond de café dessus.
        Alors ajoutez le café au chiffre.
        @b_heat
        Bloc B2, monsieur Costea. La mairie, le chauffage.
        Il fait neuf degrés dans ma chambre.
        Le règlement en prévoit quatorze.
        Je lui ai lu le règlement. Il fait toujours neuf.
        Entre nous, mon brave ? Le charbon est parti à l'étranger payer le palais. Mettez un deuxième bonnet.
        @b_flat
        L'imprimerie. La cabine du marché. Mon frère attend à côté.
        Tu as eu l'appartement ?
        J'ai eu un numéro. Je suis quatre cent onzième.
        Et le premier, c'est qui ?
        Le chien du Premier Secrétaire. Sans rire. C'est au nom du chien. Voilà leur communisme : le chien passe avant nous.
        @b_choir
        Le lycée. Le cinéma Patria.
        Il nous faut votre salle pour le spectacle d'hommage. Quatre cents enfants, onze poèmes.
        Tous sur la même personne ?
        Il y en a un sur la récolte. Il est debout dedans.
        Dis aux petits de marmonner. Si on marmonne, c'est presque un chant de Noël, et Dieu ne sait plus pour qui c'est.
        @b_sugar
        Chez Pană. La boulangerie, le bureau du fond.
        Tu voulais du sucre.
        Je veux de tout, monsieur Pană. Je cuisine à l'air.
        Dix kilos. Sur le sac, il y a écrit "ciment". Contre quarante pains par semaine, avant l'ouverture.
        Quarante ! ...Il est blanc, au moins ?
        Plus blanc que le ciment.
        @b_tyre
        Radu Stan. La gare, les objets trouvés.
        J'ai perdu quatre pneus.
        Quand ?
        Mardi prochain.
        Alors on les trouvera mercredi. Deux cents lei le pneu. Amène ta voiture.
        @b_blood
        La polyclinique. Le Carpați, le maître d'hôtel.
        Vous êtes donneur de sang, camarade. On vous donne un bon pour un steak.
        Je sais. J'en ai mangé onze.
        Vous avez donné onze fois votre sang ce mois-ci ?
        Mes cousins, oui. Moi, je rachète les bons. C'est moins cher qu'au marché, et c'est saignant.
        @b_tooth
        La couturière. La polyclinique, le dentiste.
        J'ai mal à une dent, docteur.
        Je n'ai pas d'anesthésique, mademoiselle. Mais il manque un bouton à toutes mes blouses.
        J'apporte du fil et une aiguille.
        Et moi, j'irai doucement.
        @b_perm
        Le Carpați, le vestiaire. La couturière.
        Quelqu'un a laissé ici un manteau avec onze cuillères dedans.
        Les cuillères de qui ?
        Les nôtres.
        Et le manteau ?
        Très beau manteau. Vous pourriez le reprendre d'un homme ?
        @b_moon
        Le foyer étudiant. Le lycée, l'observatoire.
        C'est vrai qu'il y a une éclipse vendredi ?
        Non.
        Le journal dit qu'elle est annulée.
        Alors c'est vrai qu'il devait y en avoir une.
        @b_dance
        Le cinéma. Le foyer étudiant.
        Samedi, après le film, je laisse la salle ouverte une demi-heure. Par erreur.
        Il y aura de la musique, par erreur ?
        Il y a une bande dans l'appareil. Je ne sais pas comment elle est arrivée là. C'est marqué "Beatles".
        On viendra avec nos erreurs à nous.
        @b_bridge
        La chaufferie. La mairie, les laissez-passer de frontière.
        Je voudrais un permis de pêche sur le Danube.
        Qu'est-ce que vous pêchez en décembre ?
        La carpe.
        Et la carpe préfère quelle rive ?
        L'autre. Comme tout le monde.
        @b_truck
        La boulangerie. L'interurbain, Orșova, s'il vous plaît. Notre chauffeur de farine.
        La route est comment ?
        De la neige, et trois barrages. Ils plantent des baïonnettes dans les sacs.
        Alors mets-le derrière la levure. Personne ne pique jamais la levure. Le bateau est à quatre heures.
        Dis-lui d'arrêter d'éternuer.
        @b_ink
        Le lycée. L'imprimerie, s'il vous plaît.
        Vous auriez un stencil pour une interrogation de maths ?
        Combien d'exemplaires ?
        Trois cents. Ce ne sont pas des maths. C'est une phrase. J'aimerais qu'elle soit dans chaque poche de manteau d'ici vendredi.
        Quelle phrase ?
        "Avez-vous chaud ?"
        @b_type
        Le journal. La coopérative de réparation, s'il vous plaît.
        J'ai neuf machines à écrire à apporter à la Milice, pour l'échantillon annuel.
        Je n'en vois que huit sur le formulaire, mademoiselle Rusu.
        La neuvième est timide. Vous pourriez peut-être me la perdre ? Un mois environ ?
        Je perds tout le temps des choses.
        @b_wal
        La maison de retraite. La cabine du marché. Il doit y avoir un garçon.
        C'est toi, le neveu de l'infirmière-chef ? Écoute, petit.
        Oui.
        Les noix mûres sont au grenier. Un sac. Il n'a pas mangé depuis dimanche, monte-lui de la soupe.
        Il est lourd ?
        Il a dix-neuf ans. Il pleure la nuit. Ne fais pas de bruit dans l'escalier.
        @b_jam
        La couturière. Le père Iustin, s'il vous plaît, au presbytère.
        Mon père, mes étagères sont pleines. Vous pourriez me prendre des conserves ?
        Vous avez quoi ?
        De la confiture de coings. Deux pots. Il y en a un qui a de la fièvre.
        Le clocher est au sec. Montez-les pendant l'office, quand tout le monde regarde par terre.
        @b_realjam
        Chez les Ionescu. L'Alimentara, s'il vous plaît.
        Vous avez des bocaux ?
        Vides ?
        Vides. Je fais de la confiture de prunes, et je n'ai pas de couvercles non plus.
        J'en ai neuf cents, avec des haricots dedans. Mangez les haricots.
        @b_dog2
        Les pompiers. Le poste de Milice.
        On a perdu la lance.
        Perdu ?
        Elle a été réquisitionnée. Par des hommes en manteau de cuir. Ils ont signé "La Lance".
        Qu'est-ce qu'ils veulent faire d'une lance à incendie ?
        Ils n'avaient pas l'air d'aller à un incendie.
        @b_queue2
        Le marché, la cabine. Le bloc B2, madame Popa.
        Descends, il y a la queue.
        Pour quoi ?
        Personne n'a demandé. Mais c'est calme, et tout le monde se regarde.
        Comment ça, se regarde ?
        En face.
        @b_sing
        Le foyer étudiant. Le père Iustin.
        Mon père, vous connaissez les paroles des vieux chants de Noël ? Tous les couplets ?
        Tous. Pourquoi ?
        On va chanter sous le Comité du comté. Cent personnes, ou plus. S'ils veulent arrêter un chant de Noël, qu'ils le fassent.
        Commencez en fa. Tout le monde y arrive, en fa.
        @b_law
        Le lycée, la salle des professeurs. Le foyer, s'il vous plaît.
        Personne n'est venu au cours de socialisme scientifique aujourd'hui.
        Ils étaient malades, monsieur.
        Tous les quatre-vingt-dix ?
        La même maladie, monsieur. Elle se déclare jeudi, sur la place, à cinq heures.
        ...Je sens que je la couve aussi.
        @b_leather
        Le Carpați. L'Inspection, s'il vous plaît.
        Vos messieurs ont oublié onze manteaux de cuir au vestiaire.
        Oublié ?
        Ils sont repartis en pull-over. Ils ont demandé si on n'avait pas de bérets.
        @b_flag
        La couturière. Le journal, s'il vous plaît.
        J'ai eu trois personnes aujourd'hui, avec la même retouche.
        Une robe ?
        Un drapeau. Ils veulent tous que je découpe le milieu.
        ...Vous prenez combien pour ça ?
        Rien. Ce n'est qu'un trou.
        @b_ant
        La coopérative de réparation. Le bloc A4, le téléphone du couloir.
        Tu sais combien d'antennes j'ai tournées aujourd'hui ?
        Vers où ?
        Vers Belgrade. Ils montrent Timișoara. De mon atelier, on voit les chars, en couleur, et je n'ai même pas la couleur.
        J'arrive.
        #h1
        Ana t'a gardé la moitié du pain et fait semblant que c'est plus de la moitié. Elle veut que tu lui racontes les voix.
        "C'est comme à la radio ?" demande-t-elle. "C'est comme au cinéma ?"
        Lui raconter l'affiche sur l'aspirine | Elle rit jusqu'à devoir s'asseoir. Le bébé proteste.
        Dire que tu n'as pas le droit d'en parler | "Déjà ?" dit-elle. Elle plie le papier du pain, de plus en plus petit.
        #h2
        Madame Popa, d'à côté, entre sans frapper, c'est sa façon de frapper. Elle a un œuf dur enveloppé dans un mouchoir.
        "Pour le petit. Ma poule n'est pas déclarée, donc vous n'avez jamais vu d'œuf."
        Accepter l'œuf | Ana le mange les yeux fermés. Elle met dix minutes.
        Lui en donner 15 lei | Madame Popa prend l'argent, vexée, et revient avec un deuxième œuf, furieuse.
        #h3
        Gogu Pană, le gérant, attend dans l'escalier avec un paquet qui s'efforce de ne pas ressembler à un paquet.
        "Tu as de bonnes oreilles, voisin", dit-il. "Les bonnes oreilles, ça se nourrit." Il sait. Bien sûr qu'il sait.
        Prendre la viande | De l'échine de porc. L'odeur traverse tout l'immeuble, et tout l'immeuble se tait.
        L'acheter honnêtement, 35 lei | "Honnêtement !" dit Pană. Il note le mot, tellement il lui plaît.
        Le renvoyer | Tu l'entends descendre, étage après étage, sans frapper nulle part.
        #h3b
        L'Alimentara a un nouveau gérant. Il a mis l'affiche du jambon en vitrine, très bien éclairée.
        Madame Pană est debout devant, en pantoufles. Elle te regarde, te dit bonsoir, et reste là.
        Dire bonsoir | Ana a tout vu de la fenêtre. Elle ne demande rien.
        Lui glisser 20 lei dans la poche | Elle les trouve avant que tu sois à l'escalier. Elle ne se retourne pas.
        #h4
        Ana ne dort pas. Elle voudrait donner un nom au bébé cette nuit, au cas où on couperait le courant et qu'elle ne le voie plus dans sa tête.
        Elle a deux listes. Elle a barré tous ceux qui passent à la télévision.
        "Ilinca, si c'est une fille" | "Ilinca", dit-elle, et elle attend. "Un coup de pied. C'est une signature."
        "Matei, si c'est un garçon" | "Matei", dit-elle, et elle attend. "Un coup de pied. C'est une signature."
        "Non. Ça porte malheur" | Elle plie les deux listes et les range dans le tiroir, avec les tickets de rationnement.
        #h5
        Pas de lumière. Pas de gaz non plus. Vous êtes assis dans la cuisine, en manteau. Sous le lit, il y a une radio, et à Munich un homme qui lit les nouvelles comme si c'étaient des nouvelles.
        "Juste une minute", dit Ana. "Avec la couverture dessus."
        Écouter, sous la couverture | La voix va et vient comme un phare. Berlin, Prague, Sofia. Ana les compte sur tes doigts.
        La laisser éteinte | Vous restez dans le noir et vous l'entendez quand même, à travers le mur, chez monsieur Costea.
        #h6
        Ana s'est évanouie dans l'escalier. Deux femmes l'ont portée en haut. L'une d'elles a laissé un pot sur la table, et pas de nom.
        C'est de la confiture de coings. C'est vraiment de la confiture de coings.
        Donner la confiture à Ana | Elle la mange à même le pot, avec le doigt. "Qui fait ça en décembre ?" dit-elle.
        La vider dans l'évier | Ana regarde l'évier, puis toi, assez longtemps.
        #h7
        Des bottes devant la porte pour la Saint-Nicolas, bien que ce soit interdit. Ana a ciré les tiennes.
        Il y a une orange dans l'une d'elles. Au restaurant, on les vend deux paquets de Kent pièce. Ana jure que ce n'est pas elle. Tu jures que ce n'est pas toi.
        La partager avec Ana | Elle garde l'écorce sur le radiateur. Pour un soir, l'appartement sent un autre pays.
        L'envoyer en bas, au petit Ionuț | Sa mère monte demander ce que c'est, et si on mange l'extérieur.
        #h8
        La fièvre est tombée, mais le papier du docteur dit ampicilline, et celui de la pharmacie dit qu'il n'y en a pas.
        Un homme dans la queue en a une boîte. Il veut 70 lei, ou 2 paquets de Kent.
        Payer 70 lei | Il les compte deux fois et ajoute un citron, par remords.
        Payer avec 2 Kent | Il respire d'abord les paquets, comme des fleurs.
        S'en passer | Tu veilles avec une serviette mouillée, et tu comptes entre ses respirations.
        #h8b
        Un dimanche tranquille. Ana a tellement froid aux pieds qu'elle leur a tricoté quelque chose, ni des chaussettes ni un pull.
        Lui frotter les pieds et inventer une histoire de mer | Dans l'histoire, la mer est chaude. C'est toute l'intrigue.
        Dormir. Tu l'as mérité | Tu rêves d'aiguilles, et toutes tremblent.
        #h9
        Le Major envoie son chauffeur te chercher. Pas pour la cave, pour le bureau avec le tapis. Il y a du café. Du vrai.
        "Ana devrait accoucher à l'hôpital du Parti", dit-il. "Il y a de l'eau chaude. Signe ici. C'est une formalité. Tu noterais juste ce que tu entends dans l'escalier."
        Signer | Le stylo est très bon. Il te laisse le garder.
        "J'écris affreusement mal, camarade Major" | Il rit, vraiment, longtemps. "Le dernier aussi", dit-il.
        #h10
        De la neige jusqu'aux fenêtres du rez-de-chaussée. Un inconnu dort dans l'escalier entre le deuxième et le troisième, en souliers d'été. Il a dix-huit ans tout au plus, et un ceinturon de l'armée.
        Le faire entrer. Une nuit | Il mange debout. Au matin, il est parti, et il a lavé l'assiette.
        Lui laisser une couverture | Au matin, la couverture est pliée sur ton paillasson.
        Appeler la Milice | Ils l'emmènent en bas doucement. C'est ça le pire, la douceur.
        #h11
        Tout l'immeuble dort, et il y a un trait de lumière sous chaque porte. L'homme de Munich a cessé de lire. Il passe un enregistrement. C'est une foule, et puis ce n'est plus une foule.
        Ana a la petite valise sur les genoux.
        "On va chez ta mère, à la campagne" | Tu demandes pour l'autocar. Il n'y a pas d'autocar. On garde ton argent.
        "On reste. On garde la porte fermée" | Elle sort une seule chose, le plus petit bonnet, et ne le lâche plus.
        Descendre chez monsieur Costea. Ils y sont tous | Onze personnes autour d'une radio. Personne ne salue personne. Quelqu'un te fait une place.
        #h12
        L'homme du Major te raccompagne, sans un mot, jusqu'à la porte. Là, il ôte son chapeau devant Ana.
        "J'en ai une aussi", dit-il en regardant son ventre. "Elle a quatre ans." Il a l'air surpris de l'avoir dit.
        Demander comment elle s'appelle | "Ana", dit-il. Puis il s'en va, assez vite.
        Fermer la porte | Tu l'entends rester là. Puis tu l'entends ne plus être là.
        #h13
        Ana est réveillée. Personne ne dort dans toute la ville. Elle est assise à la fenêtre, dans ton affreux manteau.
        "Demain, quoi qu'ils te disent de faire là-bas", dit-elle, "fais une seule chose que tu pourrais raconter à celui-ci."
        "Je te le promets" | Elle tend le petit doigt. Il faut jurer dessus.
        "Je veux juste qu'on s'en sorte" | "Je sais", dit-elle. "Ça aussi, ça se raconte."
        #q1
        Une pièce sous le niveau de la rue. Une lampe, une table, deux chaises, dont une est chaude. Le major Dobre lit ton dossier et tourne les pages d'un doigt mouillé.
        "Des choses ont été dites sur tes lignes, et j'ai dû les apprendre par mes hommes. Tu es sourd, ou fatigué ?"
        "Fatigué, camarade Major. Ma femme est malade" | "Alors on va faire en sorte que tu aies moins de soucis. L'argent, par exemple."
        "Je n'ai pas compris la blague" | Il te l'explique. Son assistant l'aide à expliquer.
        "J'écoutais une ligne plus importante" | Il lève les yeux. "Vraiment", dit-il, et il le note, lentement. C'est peut-être vrai. Il n'en sait rien.
        #q2
        "Parlons de cette toux", dit le Major. "Mes hommes disent que l'air du Central est épouvantable."
        Il verse un verre d'eau et le pose là où tu ne peux pas l'atteindre.
        "C'est la poussière. Les rideaux datent de la monarchie" | "Attention à ce mot", dit-il. Mais un coin de sa bouche a bougé.
        Ne rien dire | C'est un long silence. C'est toi qui le paies.
        Lui offrir tes cigarettes | Il les prend, toutes, et il prend aussi le briquet.
        #q3
        "Je vais te faciliter la tâche", dit-il. "Donne-moi quelqu'un. N'importe qui. Il manque juste une page au dossier."
        Il tourne un peu la lampe, comme on redresse un tableau.
        "Le professeur. Harap. Il écrit" | Il note le nom. Ça prend trois secondes. Tu ne savais pas que ce serait si court.
        "Le gérant. Pană" | "Tout le monde me donne Pană", soupire-t-il. "Ça devient gênant."
        "Je ne connais que des numéros, camarade Major" | "Alors compte", dit-il.
        #q4
        C'est une autre chaise, cette fois, plus basse. Le Major mange une pomme. Tu regardes la pomme.
        "Que dit ta femme des queues ?"
        "Qu'elles sont longues, et très disciplinées" | Il coupe un quartier et te le tend au bout du couteau. Tu n'es pas sûr d'avoir gagné.
        "Laissez ma femme en dehors de ça" | Il pose la pomme, pour avoir les deux mains libres.
        "Je paierai pour ce que j'ai manqué" | "Comme c'est moderne", dit-il. Il ouvre un tiroir, pour que tu saches où le mettre.
        #q5
        "À ton avis", demande le Major, "ton tableau, là, c'est une machine, ou ce sont des gens ?"
        La lampe bourdonne. C'est la même note que ton Central.
        "Une machine, camarade Major" | "Bien. Les machines ne se lassent pas de leur travail. On les remplace."
        "Des gens" | "Non", dit-il, patiemment, et il te montre la différence.
        "C'est ce que vous avez besoin que ce soit" | "J'ai besoin que ce soit moins cher", dit-il.
        #q6
        Il passe une bande. C'est ta voix. Le Central, bonsoir. Le Central, bonsoir. Bonsoir.
        "Écoute-le", dit le Major. "On ne dirait pas quelqu'un qui cache quelque chose ?"
        "On dirait quelqu'un d'enrhumé" | Il la repasse. Il hoche la tête, malgré lui.
        "On dirait quelqu'un que vous enregistrez" | "Quelle oreille", dit-il. Il parle de celle qu'il tient.
        "Il fera mieux" | "Il commencera par contribuer", dit le Major, "à la réparation de ce magnétophone."
        #rooster
        Six heures du matin. On ne t'a pas ramené chez toi, on t'a amené ici, dans la pièce sous la rue. Le Major tient un tract par un coin, comme un poisson.
        "Encre violette. 'Le Cocq', avec un c de trop. Qui que ce soit, il travaille la nuit, et il a une machine qui imprime. Alors ? Qui est le Coq ?"
        "Harap, le professeur" | On vient le chercher avant midi. Jeudi, il y a quand même un nouveau tract. Le Major ne te remercie pas.
        "Lidia Rusu, du journal" | On trouve de l'encre noire et de l'encre moins noire. On la garde deux jours quand même, par conscience professionnelle.
        "Tudor, du cinéma. Les billets" | "Onze ans de billets", dit doucement le Major. Il compte cent lei sur la table. C'est la phrase la mieux payée de ta vie.
        "Je n'ai reconnu personne, camarade Major" | "Dommage", dit-il. "J'avais tant d'espoirs pour tes oreilles."
        #fuse
        Le téléphone noir. C'est Dobre. Quelque chose brûle chez lui, du papier, au bruit.
        "Opérateur. Il y a un levier rouge derrière ta chaise. Tire-le, et toute la ville devient muette. Plus personne n'appelle personne. Fais ça, et ton dossier part au feu avec le mien. Personne ne saura jamais ce que tu m'as écrit."
        Tirer le levier | Quarante voyants s'éteignent, de gauche à droite. C'est très calme. Tu n'avais jamais entendu cette pièce sans voix.
        Raccrocher. Allumer toutes les lignes à la fois | Tu branches tout ce que tu as. Quarante lignes qui parlent toutes en même temps. On dirait une rue.
        "Apportez-moi le dossier, camarade Major. Je veux le lire" | Un long silence. "Ça te ressemble bien", dit-il. Il le laisse sur les marches, ficelé. Il est plus épais que tu ne croyais.
        #e_dead
        L'APPARTEMENT FROID
        On a emmené Ana à l'hôpital du comté un mardi, dans une camionnette de pain. Tu as le droit de téléphoner à quatre heures.
        À quatre heures, la ligne est occupée. Tu sais mieux que personne dans cette ville ce que ça veut dire, et ce que ça ne veut pas dire.
        Elle vit. Vous vivrez tous les deux. Mais le petit bonnet reste dans le tiroir, et la révolution, quand elle vient, passe en chantant sous votre fenêtre, et vous l'écoutez tous les deux à travers la vitre.
        #e_arrest
        LE CANAL
        La quatrième fois, il n'y a ni table ni lampe. Il y a un camion.
        Après le Nouvel An, un gardien qui ne sait plus de qui il est le gardien ouvre une grille et dit que vous pouvez tous rentrer chez vous. Tu marches deux jours.
        Ana ouvre, un enfant dans les bras qui te regarde comme on regarde un inconnu, poliment. Tu dis : Bonsoir. Le Central. Et l'enfant rit.
        #e_informer
        EMPLOYÉ DU MOIS
        Le 22 décembre, vers midi, un hélicoptère blanc décolle d'un toit de Bucarest. Le soir même, personne n'avait jamais soutenu personne.
        Tu as gardé le stylo. Au printemps, Dobre t'appelle, d'un bureau avec des plantes. Il est dans l'import-export, maintenant. Il a toujours admiré ton oreille.
        L'enfant va bien, l'appartement est chaud. Dans l'escalier, les gens disent bonsoir, puis se taisent jusqu'à ce que tu sois passé. Tu entends chaque mot.
        #e_file
        LE DOSSIER
        Le 22 décembre, vers midi, un hélicoptère blanc décolle d'un toit de Bucarest. Le bébé est né quatre heures plus tôt, à la bougie, avec la moitié de la ville qui chantait dehors.
        Tu lis ton dossier à la table de la cuisine. Il fait 214 pages. Monsieur Costea a écrit sur toi. Nelu a écrit sur toi. Tanti Veta aussi, pendant onze ans : "L'opérateur n'entend rien. J'en mettrais ma main au feu."
        Cette page-là, tu la lis à Ana, deux fois. Avec le reste, tu allumes le poêle.
        #e_free
        LIGNE OUVERTE
        Le 22 décembre, vers midi, un hélicoptère blanc décolle d'un toit de Bucarest. À Valea Rece, personne ne le voit, parce que tout le monde est sur la place, les mains vides, puis avec de la soupe dedans.
        Le Colonel dit que l'ordre ne lui est jamais parvenu. Il y avait un problème sur la ligne.
        Ana rentre à la maison en traîneau, avec un paquet dans ton affreux manteau. Des gens que tu n'as jamais vus t'arrêtent dans la rue, t'entendent dire bonjour, pâlissent, puis te serrent dans leurs bras. Ils connaissent la voix.
        #e_blood
        L'ORDRE EST PASSÉ
        Tu l'as passé. Ça a pris une seconde et demie, une fiche rouge et une fiche blanche.
        Le 22 décembre, vers midi, un hélicoptère blanc décolle d'un toit de Bucarest, et tout est fini. C'était déjà fini à l'aube, quand ils ont tiré sur la place, seulement personne ne l'avait dit à Valea Rece.
        L'enfant naît ce matin-là. Il y a onze bougies devant la boulangerie. Ana ne demande jamais qui était au tableau cette nuit-là. Elle dit : "Tu as fait ce qu'on t'a dit." Elle le dit gentiment.
        #e_dark
        PERSONNE N'A RIEN ENTENDU
        Tu as tiré le levier. Toute cette nuit-là, Valea Rece est restée muette comme une photographie, et chaque fenêtre a cru être la seule éveillée.
        Le 22 décembre, vers midi, un hélicoptère blanc décolle d'un toit de Bucarest. Tu l'apprends à cinq heures de l'après-midi, d'un homme qui vend la nouvelle pour une cigarette.
        Ana et l'enfant vont bien. Il n'y a pas de dossier. Il n'y a rien du tout qui dise que tu as jamais été là. Certaines nuits, tu restes éveillé et tu attends que quelqu'un t'appelle à ce sujet.
        #e_through
        AU BOUT DU FIL
        Le 22 décembre, vers midi, un hélicoptère blanc décolle d'un toit de Bucarest. Tu dors sur la chaise, le casque sur les oreilles.
        Tu n'as pas été un héros, et tu n'as pas été l'autre chose, ou pas plus que la plupart. Tu as gardé la moitié du pain. Tu as toussé, parfois.
        Ce soir-là, Ana appelle le Central depuis la maternité. "C'est moi", dit-elle. "Redis-le. Dis-le comme tu le dis." Au début, tu n'y arrives pas. Derrière elle, quelqu'un de tout petit se plaint à la direction.
        @c_lift
        Bloc A4. La coopérative de réparation, s'il vous plaît. C'est pour l'ascenseur.
        L'ascenseur est coincé entre le quatrième et le cinquième.
        Il y a quelqu'un dedans ?
        Monsieur Petrescu. Depuis hier.
        Et qu'est-ce qu'il dit ?
        Qu'il y fait plus chaud que chez lui.
        @c_statue
        La mairie. La coopérative de réparation.
        La statue du parc a perdu une main.
        Laquelle ?
        Celle qui montre l'avenir.
        Je peux vous en faire une neuve pour vendredi. Elle doit montrer quoi ?
        ...Faites-la dans une poche.
        @c_cake
        Le Carpați, la cuisine. La boulangerie.
        Il me faut un gâteau pour deux cents personnes.
        Avec quoi ?
        Avec des bougies. Le temps qu'ils les soufflent toutes, plus personne ne verra qu'il n'y a pas de gâteau.
        @c_library
        Le lycée, la bibliothèque. L'imprimerie, s'il vous plaît.
        Vous nous avez envoyé quarante fois le même livre.
        C'est le tome trente et un.
        Les élèves aimeraient quelque chose avec une intrigue.
        Essayez l'index. Il s'y passe beaucoup de choses.
        @c_twins
        La maternité. La mairie, l'état civil.
        On a des jumeaux. Le père veut les appeler Plan et Congrès.
        Deux garçons ?
        Deux filles.
        Dites-lui que la nuit porte conseil. Et à la mère de cacher le stylo.
        @c_umbrella
        La maison de retraite. La gare, les objets trouvés.
        Madame Aurora a oublié un parapluie dans un train.
        Quand ?
        En 1944.
        Il était comment ?
        Noir.
        Un instant... Avec une tête de canard au manche ?
        @c_hen
        Bloc B2, madame Popa. La Milice, s'il vous plaît. C'est pour une poule qui n'est pas à moi.
        Il y a une poule sur mon balcon.
        À qui est-elle ?
        À personne. Elle est en visite.
        Elle pond ?
        Sergent, une invitée est une invitée. Je ne lui demande pas ce qu'elle fait.
        @c_snow
        Le cinéma Patria. La boulangerie, s'il vous plaît.
        Vous avez de la farine ? Il me faut de la neige pour la scène.
        Si j'avais de la farine, monsieur Tudor, je ferais du pain.
        Et là, vous faites quoi ?
        De la neige.
        @c_score
        Les pompiers. Le poste de Milice. C'est pour le football.
        Dimanche, comme l'an dernier ?
        L'an dernier, vous avez perdu.
        L'arbitre était votre lieutenant.
        Il l'est toujours.
        Alors écris qu'on a perdu, et on viendra juste pour la bière.
        @c_exam
        Le foyer étudiant. La polyclinique. Il me faut un certificat.
        J'ai un examen demain. Qu'est-ce que je peux attraper d'ici le matin ?
        En quoi, l'examen ?
        Athéisme scientifique.
        Alors que Dieu vous aide. Je mets bronchite.
        @c_shoes
        Alimentara numéro cinq. La garnison, l'intendance.
        Camarade, à propos de vos six cents bottes gauches.
        Oui ?
        Un camion vient de décharger ici six cents bottes droites.
        Ne bougez pas. N'en parlez à personne. J'arrive.
        @c_mushroom
        Chez les Ionescu. La polyclinique, et vite.
        Mon mari a mangé un champignon.
        De la forêt ?
        Du mur. Dans la salle de bains.
        Et comment se sent-il ?
        Il demande s'il y en a un autre.
        @c_census
        La mairie, le recensement. Bloc B2, le téléphone du couloir.
        Combien de personnes vivent à l'appartement onze ?
        Officiellement ?
        Officiellement.
        Trois.
        Et à l'heure des repas ?
        Personne. Il n'y a pas d'heure des repas.
        @c_talks
        Bloc A4. L'atelier de réparation. C'est ma radio.
        Elle parle toute seule, la nuit.
        Et que dit-elle ?
        Qu'il est un génie. J'ai débranché la prise, et elle continue. Le vieux gâteux s'est mis dans les fils.
        C'est la radio du voisin, mon brave.
        C'est bien ce que je dis. Il est chez tout le monde.
        @c_slice
        La chaufferie. La boulangerie, s'il vous plaît. Je suis en pause.
        Il vous reste du pain pour l'équipe de nuit ?
        Il me reste des portraits. On m'en a envoyé quarante, pour la vitrine.
        Et du pain ?
        Si on pouvait le couper en tranches, camarade, toute la ville serait grasse à l'heure qu'il est.
        Gardez-m'en un. Un pain, je veux dire.
        @c_string
        Cabine publique, le marché. Le foyer étudiant. Mon fils est au deuxième.
        Le colis est arrivé ?
        Il est arrivé, papa. Ouvert, mais arrivé.
        Et le saucisson ?
        Ils m'ont laissé la ficelle. Ces voleurs à carte du Parti prendraient jusqu'à l'odeur, et il faudrait encore les applaudir.
        Fais bouillir la ficelle. Je l'ai frottée à l'ail.
        @c_teeth
        La maison de retraite. Monsieur Pană, à son domicile, s'il vous plaît.
        Monsieur Pană, nos pensionnaires se sont cotisés.
        Combien ?
        Onze dents en or. Pour ça, on veut un vrai repas pour trente. Une soupe, et quelque chose qui a eu une mère.
        ...Gardez les dents, madame. J'enverrai une charrette. Et vous ne m'avez pas appelé.
        @c_oranges
        La gare. Le Carpați, la porte de la cuisine.
        Le wagon neuf a un trou.
        Et qu'est-ce qui en sort ?
        Des oranges. Pour l'exportation. Deux caisses pourraient tomber avant minuit, contre une cartouche de Kent.
        Qu'elles tombent doucement.
        @c_nobody
        La coopérative de réparation. La cabine du marché. Il dira qu'il s'appelle Personne.
        Vous êtes Personne ?
        Qui d'autre ?
        Quatre tubes de téléviseur couleur. Deux mille le tout, ou une boîte de vitesses.
        Quel genre de boîte ?
        Le genre avec des vitesses.
        @c_pump
        La coopérative de réparation. Le foyer étudiant, s'il vous plaît. Le garçon à lunettes.
        Votre pompe est prête.
        Elle tient l'air ?
        Une heure. Le Danube, c'est quarante minutes, si on ne s'arrête pas au milieu pour réfléchir.
        Réfléchir, c'est déjà fait.
        @c_moon
        Cabine publique. L'interurbain, Orșova, s'il vous plaît. La femme de l'éclusier.
        Votre mari est de service dimanche ?
        Jusqu'à six heures.
        Ma sœur et le petit seront dans les roseaux à cinq heures. Il n'a qu'à regarder la lune.
        Il a toujours aimé la lune.
        @c_plate
        Le lycée, la salle de dessin. Le cinéma Patria.
        Vous avez encore le rouleau pour les affiches ?
        Vous collez quoi ?
        Rien que je puisse signer. Cinquante feuilles, la nuit, sur chaque porte de la rue du Moulin. Un seul dessin : une assiette vide.
        Je laisse la place pour un titre ?
        Ça n'en a pas besoin.
        @c_mild
        La pharmacie de nuit. Le journal, s'il vous plaît. Mademoiselle Rusu.
        Il y a une erreur dans votre météo.
        Où ça ?
        Il est écrit "doux".
        Je sais, ma chère. Je l'ai écrit avec deux manteaux sur le dos.
        @c_sack
        La boulangerie. Le père Iustin, s'il vous plaît.
        Mon père, il me reste un sac.
        De farine ?
        De noix mûres. Il est derrière le four depuis mardi, et voilà qu'il chante.
        C'est qu'il va mieux. Amenez-le au crépuscule. Et apprenez-lui à fredonner.
        @c_quinces
        Chez les Ionescu. Madame Olaru, s'il vous plaît.
        Tanti Veta, combien de temps ça cuit, les coings ?
        Quels coings, ma petite ?
        Des coings. Les fruits. Ma belle-mère en a trouvé quatre.
        Ah ! ...Ah, CEUX-LÀ. Une heure, ma petite. Mon Dieu. Une heure.
        @c_chairs
        La chaufferie. Le père Iustin.
        Mon père, vous béniriez une chaise ?
        Quel genre de chaise ?
        Deux cents chaises. Jeudi matin, on les pose devant le Comité et on s'assied.
        Je bénirai les gens. Les chaises se débrouilleront.
        @c_dignity
        Le foyer. Le lycée, la salle des professeurs.
        Monsieur, comment s'écrit "dignité" ?
        C'est pour quoi ?
        Pour un drap. Six draps, cousus ensemble. On le porte rue du Moulin vendredi, tout le foyer.
        ...Commencez bien à gauche. C'est plus long qu'on ne croit.
        @c_platform
        La gare. Bloc A4, s'il vous plaît, ma femme. Je n'ai pas le droit d'utiliser ce téléphone.
        Le petit dort ?
        Oui. Où es-tu ?
        Sur le quai. Le train de Timișoara est arrivé vide. D'un côté, il n'a plus une vitre, et le mécanicien est assis sur le marchepied et ne parle pas.
        Rentre. Rentre, c'est tout.
        @c_loaves
        La boulangerie. La polyclinique, s'il vous plaît.
        On nous a dit de cuire quatre mille pains pour la garnison.
        Pour quand ?
        Pour demain. La garnison a deux cents hommes.
        ...Alors qui d'autre arrive ?
        C'est ce que je voulais vous demander.
        @c_hat
        La maison de retraite. L'interurbain, Cluj, pour madame Aurora. Elle va crier. Avec Cluj, elle crie toujours.
        Ilie ? Parle plus fort, j'ai un doigt dans l'autre oreille !
        Ici aussi, ils sont sur la place, grand-mère ! À cause de Timișoara ! Les étudiants, les ouvriers, tout le monde !
        Tu as mis un bonnet ?
        Grand-mère !
        Si tu dois le faire, fais-le avec un bonnet.
        @c_red
        La mairie. Le Comité du comté.
        On n'a plus de tissu rouge.
        Prenez la réserve.
        La réserve a été découpée. Au mètre.
        Qu'est-ce que les gens peuvent faire de tout ce rouge ?
        Il manque aussi du jaune. Et du bleu.
        @c_bill
        Le Carpați. La résidence Văcaru, s'il vous plaît.
        Madame, votre note s'élève à onze mille lei.
        Envoyez-la au combinat.
        Le combinat l'a renvoyée.
        Alors envoyez-la au comté.
        Le comté demande si vous pourriez payer ce soir, madame. En liquide. Il le demande à tout le monde.
        @c_eternal
        Le journal. Le lycée, s'il vous plaît. Une question de grammaire.
        Quel est le passé d'"éternel" ?
        Il n'y en a pas.
        Il va falloir qu'il y en ait un.
        @c_frozen
        Les pompiers. La polyclinique.
        On nous a ordonné de remplir le camion et de le braquer sur la place.
        Il y a le feu sur la place ?
        Pas que je voie. Il y a des gens.
        Et vous faites quoi ?
        J'ai signalé que la pompe est gelée. Je suis assis à côté, je lui tiens la main.
        @c_gate
        La garnison, la cuisine. La boulangerie.
        Vous pourriez livrer le pain à la porte de derrière, désormais ?
        Pourquoi ?
        Les gars de devant n'ont le droit de parler à personne. Ils regardent votre petite comme on regarde une fenêtre.
        Alors je l'enverrai deux fois par jour.
        @c_bandages
        Cabine publique, le marché. La pharmacie de nuit.
        Vous avez des bandages ?
        Combien ?
        Tous. Pour jeudi.
        Comment savez-vous que vous serez blessés jeudi ?
        On ne sait pas. On est prévoyants, c'est tout.
        @c_prague
        Le journal. Une ligne internationale, Prague, le journal frère. Permis K-204.
        Camarades ! Quelques lignes sur vos réussites du mois ?
        Le gouvernement a démissionné.
        ...Quelque chose sur l'agriculture ?
        Elle a démissionné aussi.
        @c_collar
        Madame Văcaru. L'international, Vienne, le fourreur. Un permis ? J'ai la voix d'une femme à permis, moi ?
        Mon col est prêt ?
        Oui, madame. On vous l'envoie ?
        Grand Dieu, non. Gardez-le. Je viendrai le chercher en personne.
        @c_wolf
        La mairie, le service culturel. Le Carpați.
        Vous faites quoi de vos os ?
        De la soupe.
        Et après la soupe ?
        Une autre soupe. Pourquoi ?
        Le zoo a appelé. C'est le loup qui demande.
        @c_beard
        Le lycée. Bloc B2, monsieur Costea, s'il vous plaît.
        Monsieur Costea, vous avez une barbe blanche. Il nous faut un Père Gel pour la fête de l'école.
        Qu'est-ce que j'aurais à faire ?
        Distribuer les cadeaux.
        Quels cadeaux ?
        C'est à ça que sert la barbe. Ils regarderont la barbe.
        @c_control
        Bucarest, la régulation des trains. La gare de Valea Rece.
        Où est votre 23 h 10 ?
        Il est parti à 23 h 10.
        Quel jour ?
        Ça, vous ne me l'aviez jamais demandé.
        @c_yard
        Bloc B2. Bloc A4, le téléphone du couloir.
        Vous avez du chauffage, chez vous ?
        Dix minutes, à sept heures.
        Nous, c'est à six heures. Si tout le monde traversait la cour en courant, on en aurait vingt chacun.
        @d_sandu1
        Bloc A4. Non, ne me passez personne. Je suis la mère de Sandu.
        Il a vingt-quatre ans. Il a raconté une blague au téléphone. Dix-huit mois, ils ont dit.
        Quelqu'un a bien dû l'entendre. Je me demande sans cesse qui était sur cette ligne.
        Il vous aimait bien, au Central. Il disait que vous aviez la voix fatiguée.
        Enfin. Bonsoir.
        @d_sandu2
        C'est Sandu, bloc A4. Mon cousin, au foyer. Je serai sage.
        J'en ai une nouvelle.
        Non.
        C'est un opérateur du téléphone.
        Sandu !
        Il entend une blague, et le lendemain, il ne l'a toujours répétée à personne. C'est tout. C'est ça, la blague.
        @d_lili1
        Bloc B2, deuxième étage. La mairie, s'il vous plaît. Je m'appelle Lili. Ils savent.
        Mon mari est au Canal. À qui je donne ses bottes ?
        Il est parti sans bottes ?
        Il est parti sans rien. Il était dans une cabine téléphonique.
        Laissez-les au guichet. Écrivez son nom à l'intérieur.
        J'ai mis le mien aussi. Pour qu'il sache d'où elles viennent.
        @d_lili2
        Cabine publique, le marché. Bloc B2, ma femme. Je suis à jeun. Vous pouvez sentir le combiné.
        Lili, j'ai un poulet.
        Quel genre de poulet ?
        Un entier. Avec une tête.
        ...Rentre. C'est ouvert.
        Tu vois ? Pour le poulet, c'est ouvert.
        @d_pana1
        Chez Pană. C'est sa femme. Je ne veux pas de numéro.
        Ils ont mis les scellés à la cave. Ils ont compté les bocaux, et puis ils en ont mangé un.
        Je ne demande rien. C'était l'heure où il m'appelait, du magasin. J'ai décroché par habitude.
        Je peux rester un peu en ligne ? Vous n'avez pas besoin de parler. Vous ne parlez jamais.
        @d_pana2
        Pană, de l'Alimentara. Bloc B2, le couloir. C'est pour votre dame, pas pour vous.
        Madame Ana ? Dites à votre mari qu'il est arrivé un os. Avec quelque chose dessus.
        Monsieur Pană, il vous entend. C'est lui qui nous a passé la ligne.
        Alors bonsoir à lui aussi ! Vous voyez le temps qu'on gagne ?
        @d_pharm
        Cabine publique, le marché. La pharmacie de nuit.
        Mademoiselle, mes gouttes pour le cœur. Comme toujours.
        La dame qui vous servait n'est plus là.
        Elle revient quand ?
        La liste du personnel est sur la porte. Elle n'y est plus.
        @d_ducks1
        Interurbain d'Orșova. Une vieille femme. Le 41, la couturière.
        Mihaela ? Le chien n'a pas aboyé.
        Je suis sa mère. Mihaela n'est pas là.
        Elle est partie ?
        Elle est allée jusqu'au quai.
        ...Alors je fais rentrer le chien.
        @d_ducks2
        Mihaela Dinu, rue des Saules. Pas de numéro ce soir. Juste vous.
        Vous avez toussé, l'autre nuit. Je parlais de canards.
        J'y ai beaucoup pensé. On ne tousse comme ça que pour quelqu'un.
        Le manteau de votre femme a la doublure déchirée. Toute la cage d'escalier l'a vu. Dites-lui de l'apporter jeudi. Ça ne lui coûtera rien.
        @d_ducks3
        L'international. Ici Vienne, pour le 41. Pour un appel entrant, il ne faut pas de permis, si ?
        Madame Dinu ? Je dois vous dire que le pantalon est arrivé.
        Les deux jambes ?
        Les deux. Il sèche sur le radiateur. Ici, il fait chaud toute la journée. Ils n'arrêtent pas d'aller le toucher.
        @d_ducks4
        L'international, Trieste. Le 38, l'ingénieur Stan. La demoiselle dit qu'elle n'a pas beaucoup de pièces.
        Radu ? C'est moi. Ici aussi, il y a un fleuve.
        Le téléphone a sonné, cette nuit-là, et puis plus rien. J'ai cru à une erreur.
        C'était moi.
        ...Tu as chaud ?
        Je porte ton pantalon. Il est trop grand.
        @d_prof1
        Le lycée. C'est Ilie, le concierge. Je ne veux pas de numéro.
        La sacoche du professeur est toujours là. La marron, à une boucle.
        Je l'ai ouverte. Trente et une rédactions, toutes corrigées. Il a mis dix sur dix à tout le monde.
        Je les rendrai lundi. Je voulais juste que quelqu'un le sache.
        @d_prof2
        Le foyer étudiant. La maison de retraite, s'il vous plaît.
        On nous dit que monsieur Aurel connaît par cœur le poème du professeur. Celui sur la neige.
        Il en connaît la moitié.
        Nous, on a l'autre moitié. Vous nous le passez ?
        ...Un instant. Il veut se lever pour le dire.
        @d_prof3
        Harap. Non, personne d'autre ce soir. Je voudrais vous dédier quelque chose.
        C'est un très court poème. Il s'appelle "La Toux".
        "Au milieu de la nuit, un inconnu a pris froid, et c'est pourquoi je suis encore là." C'est tout.
        Ça ne rime pas. J'espère que vous me pardonnerez. Vous non plus, vous ne rimiez pas.
        @d_prof4
        La coopérative de réparation. Le professeur Harap.
        Votre gâteau est prêt.
        Le "e" tombe toujours ?
        Je l'ai relevé. Maintenant, il est un peu au-dessus des autres.
        Laissez-le là. Il en a vu de dures.
        @d_veta1
        La coopérative de réparation. Le 36, s'il vous plaît. Oui, je sais. Laissez sonner.
        Bonsoir. C'est la cuisine de madame Olaru ?
        Ce logement est sous scellés. Qui parle ?
        Personne. C'est pour les choux farcis.
        Quoi, les choux farcis ?
        Si vous comptez les manger, laissez-les reposer jusqu'à jeudi.
        @d_veta2
        Père Iustin. La coopérative de réparation, je vous prie.
        Quelqu'un dépose des pots devant la porte de madame Olaru. Vides, et lavés.
        Combien ?
        Dix-neuf, ce matin.
        Qui les apporte, mon père ?
        Je crois que c'est ce qu'il y avait dedans.
        @d_veta3
        C'est Veta, mon petit. Ce soir, je n'ai pas de numéro pour toi.
        Tu devrais soigner cette toux. J'ai laissé un pot à ta femme. C'est du miel. C'est vraiment du miel.
        Ne me remercie pas. Je suis sourde de cette oreille.
        @d_nurse1
        La maternité. La polyclinique, le personnel.
        Il nous manque une infirmière.
        On vous a envoyé une remplaçante.
        Elle vient de la ferme avicole.
        C'était un échange.
        Tous les soirs, elle compte les bébés et me demande lesquels pondent. Rendez-nous Ilinca.
        @d_nurse2
        La polyclinique. C'est Ilinca, l'infirmière. C'est vous que je veux, une seconde.
        Votre femme, c'est celle au manteau affreux ? Elle a attendu quatre heures ici aujourd'hui, et elle a cédé son tour deux fois.
        Je l'ai mise en tête du registre. À l'encre. Si on demande, elle y a toujours été.
        @d_provo
        L'Inspection. La cabine de la gare. Oui, celle qui est en panne.
        On a reçu une fiche sur toi.
        Sur moi ? Mais je suis des vôtres !
        Je sais. Elle dit que tu as crié "Mort au tyran". C'est très bien écrit.
        C'est vous qui m'avez dit de le crier !
        Ça, ce n'est pas sur la fiche.
        @d_boy1
        Cabine publique, le marché. Bloc B2, s'il vous plaît. Je ne sais pas le nom. C'est l'appartement où j'ai lavé l'assiette.
        C'est la dame au manteau affreux ?
        Qui est-ce ?
        J'ai mangé debout dans votre cuisine. J'ai trouvé des chaussures d'hiver.
        Tu as chaud ?
        Je suis au milieu d'une queue, madame. Il n'y a pas d'endroit plus chaud.
        @d_boy2
        Le poste de Milice. La garnison, l'officier de service.
        Le garçon qu'on vous a envoyé. Il a laissé son ceinturon ici.
        Il n'en aura pas besoin.
        Il est en permission ?
        ...Gardez le ceinturon, sergent.
        @d_orange1
        Allô ? C'est Ionuț. C'est à TOI que je veux parler.
        J'ai mangé l'orange. Ça m'a pris deux jours.
        J'ai mis les pépins dans le pot de l'oignon. Maman dit que rien ne poussera.
        Si quelque chose pousse, la moitié est à toi. J'ai écrit ton nom de ce côté.
        Je ne connais pas ton nom. J'ai mis "Central".
        @d_orange2
        La maison de retraite. L'Alimentara, s'il vous plaît.
        Monsieur Aurel voudrait savoir combien coûte une orange.
        Il n'y en a pas.
        Il le sait. Il en a promis une à un enfant, au téléphone. Cette année, c'est lui, le Père Gel.
        ...Dites au Père Gel que j'ai un citron. On pourrait le peindre.
        @d_valve1
        La chaufferie. La mairie, l'état civil.
        J'ai deux noms pour vous. Moga, Vasile. Lupu, Ion.
        Promotions ou décès ?
        Le journal dit promotions.
        Et vous, vous dites quoi ?
        C'est moi qui les ai lavés. Mettez l'autre.
        @d_valve2
        La polyclinique, les grands brûlés. La chaufferie, s'il vous plaît.
        Vos deux hommes sont réveillés.
        Dieu soit loué. Qu'est-ce qu'ils disent ?
        L'un d'eux demande si on lui retiendra sa nuit.
        Dites-lui que j'ai pointé sa sortie moi-même. À six heures, comme tout le monde.
        @d_iustin1
        La maison de retraite. Le presbytère. Oui, je sais. Mais monsieur Aurel insiste.
        Mon père ?
        Le prêtre n'est pas là. Ici, c'est l'équipe de démolition.
        Monsieur Aurel voudrait se confesser.
        Ma petite dame, je conduis un bulldozer.
        Il dit que dans ce cas, c'est à vous de commencer. Il écoute.
        @d_iustin2
        La mairie. Le père Iustin, s'il vous plaît.
        Mon père, le conducteur du bulldozer refuse d'avancer.
        Il a dit pourquoi ?
        Il dit qu'il y a quarante vieilles femmes là-dedans, et que l'une d'elles est sa mère.
        Elle lui a apporté ses gants. Dites-lui qu'ils sont sur l'autel.
        @d_stefan1
        La chaufferie. Je ne veux pas de numéro. D'habitude, c'était Munteanu qui appelait.
        Ils l'ont pris devant la vanne. Il leur a demandé d'attendre qu'il l'ait fermée. Ils n'ont pas attendu.
        Personne d'autre ne sait la fermer. On est debout autour depuis vendredi.
        Si tu sais qui leur a donné son nom, dis-lui qu'elle est à neuf bars.
        @d_stefan2
        La chaufferie. La boulangerie, s'il vous plaît.
        On est quarante ici, assis par terre. Vous avez quelque chose ?
        Du pain d'hier.
        D'hier, c'est bien. On vous doit combien ?
        Restez assis.
        @d_tudor
        Le lycée. Le cinéma Patria. Les enfants demandent pour samedi.
        Il y a un film ?
        Il n'y a personne pour le passer. Le projectionniste n'est plus là.
        Et vous êtes ?
        Je nettoie les sièges. J'ai trouvé un billet sous le rang quatre, place neuf. Il dit : "Le Coq n'est pas un seul homme."
        ...Ne le jetez pas.
        @d_rooster
        Le Patria. Je n'ai pas besoin de ligne. Vous êtes seul ?
        Je vous ai mis deux billets de côté. Rang quatre, places neuf et dix.
        Il n'y a pas de date dessus. Le film n'est pas encore fini.
        Il paraît qu'il est bon. À la fin, toute la salle se lève.
        @d_lidia
        Le journal. C'est Lidia Rusu. Oui. Je suis revenue. L'imprimerie.
        Vasile, j'ai oublié où on en était.
        Page une. Tu vas bien ?
        Pendant deux jours, ils m'ont demandé de quelle couleur est l'encre. J'ai dit noire. J'ai dit moins noire.
        Je t'ai trouvé une chaise avec un dossier.
        @d_pen1
        Dobre. Reste en ligne, collègue. Collègue ! Ça sonne autrement, maintenant, non ?
        Ton premier rapport était très soigné. "Madame Popa a une poule." J'ai ri une minute entière.
        La prochaine fois, écris-moi sur les gens. Les poules, je suis déjà au courant.
        @d_pen2
        Bloc B2, madame Popa. Bloc A4... Hum. Je ferai vite.
        Ma chère, à propos de la chose dont on parlait.
        Quelle chose ?
        La CHOSE. Je ne peux pas, sur cette ligne.
        Pourquoi ? Il n'y a que l'opérateur.
        Justement.
        @d_marcu1
        La maternité. Le domicile du docteur Marcu, s'il vous plaît. Je sais qu'elle n'y est pas.
        Il y a quelqu'un ?
        Sa voisine. Je nourris le chat.
        On a une naissance cette nuit, et personne pour la faire. Elle tenait un cahier, dans le tiroir de la cuisine.
        Le voilà. À la première page, il y a écrit "N'aie pas peur".
        Lisez-moi la deuxième.
        @d_marcu2
        L'Inspection. La Milice, s'il vous plaît. C'est pour un homme à nous.
        Notre homme sous la fenêtre du docteur Marcu n'a plus fait de rapport depuis hier.
        Il n'est plus sous la fenêtre, camarade Major.
        Où est-il, alors ?
        Au deuxième étage. Elle lui a fait du thé. Il dit que de là, il la voit beaucoup mieux.
        @d_minister
        Bucarest, le ministère. Le combinat, le directeur Văcaru. Ici le nouveau ministre.
        Văcaru, avez-vous parlé à mon prédécesseur la nuit de la tempête ?
        Quel prédécesseur ?
        Très bien. Vous irez loin.
        Loin comment, camarade ministre ?
        @d_radio
        Bloc B2, monsieur Costea. La coopérative de réparation.
        J'ai onze personnes autour de ma radio.
        Elle n'est pas assez forte ?
        Elle est trop petite. Vous pouvez l'agrandir ?
        Posez-la dans une casserole. Une vide. Vous devez bien en avoir une.
        @d_egg
        Madame Popa, du bloc B2. C'est à propos de l'œuf que vous n'avez jamais vu.
        La poule ne pond plus. C'est le froid. Je l'ai mise dans l'armoire.
        Votre femme est venue lui chanter quelque chose. Je ne dis pas que ça a aidé.
        Je dis juste qu'il y a quelque chose sur votre paillasson.
        @d_socks
        Interurbain de Cluj. La garnison, s'il vous plaît. Je suis la mère du soldat Dumitru.
        Il n'écrit plus.
        Le soldat qui, madame ?
        Dumitru. Il chausse du quarante-trois. Je lui ai tricoté des chaussettes.
        Il n'y a personne de ce nom ici.
        Alors donnez-les à quelqu'un qui a froid aux pieds. Elles sont déjà tricotées.
        @d_sky
        La garnison. Soldat Dumitru. Ma mère, à Cluj. J'ai échangé mon pain contre cet appel.
        Maman, je l'ai dit aux autres. Pour le ciel.
        Et qu'est-ce qu'ils ont dit ?
        Rien. Mais aujourd'hui, au tir, personne n'a rien touché. Le sergent n'a jamais vu d'aussi mauvais soldats.
        Je suis si fière de vous tous.
        @d_florica
        Bloc A4. C'est Florica. Vous m'avez passé ma sœur.
        Vous n'aviez pas le droit. Je le sais.
        Elle est vivante. Elle est sous une table avec les voisins. Ils ont une radio, et la moitié d'un gâteau.
        Je voulais que vous l'ayez, vous aussi.
        @d_veal
        Le Comité du comté. Le Carpați.
        C'est à propos du veau.
        Quel veau ?
        Exact. Et à propos de l'anniversaire.
        L'anniversaire de qui ?
        Exact. Vous faites honneur à la restauration.
        """#
}
