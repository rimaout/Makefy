import Foundation

struct ProjectMockData {
    
    static let objectesMockList = [
            // Oggetti utilizzati dai builtObject dei mock esistenti
            "Vaso", "Lampada", "Sottobicchiere", "Orecchini", "Porta Ombrellone",
            "Bracciale", "Contenitore Spaghetti", "Portaspazzolini", "Lampada da scrivania",
            "Lampada d'atmosfera", "Portapenne",
            
            // Altri Oggetti
            "Sedia", "Tavolino", "Sgabello", "Comodino", "Libreria", // Arredamento
            "Quadro", "Arazzo", "Specchio", "Ghirlanda", "Decorazione murale", // Decorazioni Parete
            "Collana", "Anello", "Spilla", "Ciondolo", "Tiara", // Gioielli
            "Scatola", "Cesta", "Portagioie", "Divisore cassetti", "Svuotatasche", // Organizzazione
            "Fioriera", "Annaffiatoio", "Mangiatoia uccelli", "Vaso sospeso", "Lampioncino", // Giardinaggio
            "Puzzle", "Marionetta", "Macchinina", "Casa delle bambole", "Trottola", // Giochi
            "Bicchiere", "Vassoio", "Piatto decorativo", "Portatovaglioli", "Tagliere", // Cucina
            "Borsa", "Cappello", "Sciarpa", "Cintura", "Portafoglio", // Moda
            "Cassa Bluetooth", "Supporto telefono", "Caricabatterie", "Mousepad", "Ventilatore USB", // Elettronica
            "Scultura", "Busto", "Pannello decorativo", "Installazione", "Calco", // Arte
            "Lampadario", "Applique", "Lanterna", "Plafoniera", "Luce notturna", // Illuminazione
            "Portachiavi da muro", "Portachiavi in pelle", "Portachiavi gioiello", "Moschettone", "Portachiavi smart", // Portachiavi
            "Cornice digitale", "Cornice vintage", "Portafoto multiplo", "Cornice barocca", "Cornice moderna", // Cornici
            "Mensola a scomparsa", "Scaffale", "Rappiana", "Mensola angolare", "Cubotto", // Mensole
            "Zaino", "Borsone", "Tote bag", "Marsupio", "Pochette", // Zaini
            "Cuccia per cani", "Tiragraffi", "Lettiera decorata", "Cesta per gatti", "Ciotola personalizzata", // Animali
            "Chitarra", "Tamburo", "Xilofono", "Flauto", "Maracas", // Strumenti
            "Quaderno", "Agenda", "Astuccio", "Fermalibri", "Segnalibro", // Cancelleria
            "Orologio a cucù", "Orologio da tavolo", "Orologio a pendolo", "Orologio solare", "Orologio minimal", // Orologi
            "Specchio sole", "Specchio trucco", "Specchio mosaico", "Specchio tondo", "Specchio ovale" // Specchi
        ]
    
    static let projectsMockList: [ProjectModel] = [
        
        // MARK: - HELPMES
        ProjectModel(
            id: 100,
            user: UsersMockData.brolore,
            title: "Troppo Vino",
            builtObject: nil,
            imagesNames: ["1_wine_help", "2_wine_help"],
            isHelp: true,
            likeCount: 99,
            description: "Ho molte bottiglie di vino (finite) e sono molto carine (lo so ho un problema), è un dispiacere buttarle ogni volta. Avete qualche idea su come riutilizzarle?",
            reuseList: [],
            toolList: [],
            age_in_minutes: 45, // Circa 45 minuti fa
            comments: [
                CommentModel(
                    autor: UsersMockData.rima,
                    age_in_minutes: 30,
                    text: "Puoi usarle come vasi per un singolo fiore a stelo lungo, sono elegantissime!"
                ),
                CommentModel(
                    autor: UsersMockData.alem,
                    age_in_minutes: 10,
                    text: "Se compri un kit per tagliare il vetro puoi farci dei bicchieri unici, ma occhio a levigare bene i bordi."
                )
            ]
        ),
        
        ProjectModel(
            id: 101,
            user: UsersMockData.chiaredaze,
            title: "Maravigliosi Cucchiai",
            builtObject: nil,
            imagesNames: ["spooos_help"],
            isHelp: true,
            likeCount: 27,
            description: "Buongiorno a tutti!!! Sto ristrutturando casa e i vari mobili e ripulendo il garage ho ritrovato della vecchia argenteria di mia nonna. Non vorrei utilizzarla a tavola perché tra lavaggi e utilizzi vari, ho paura che si rovini e sarebbe davvero un peccato. In particolare, vorrei riutilizzare questi meravigliosi cucchiai, cosa potrei farci?",
            reuseList: [],
            toolList: [],
            age_in_minutes: 1440, // 1 Giorno fa
            comments: [
                CommentModel(
                    autor: UsersMockData.rima,
                    age_in_minutes: 1200,
                    text: "Hai detto che stai ristrutturando i mobili, se hai necessità di rifare l'armadio puoi utilizzarli per fare le maniglie"
                ),
                CommentModel(
                    autor: UsersMockData.brolore,
                    age_in_minutes: 600,
                    text: "Io e mia moglie abbiamo utilizzato della vecchia argenteria per realizzare un attaccapanni. Abbiamo preso un pezzo di legno (va bene anche non squadrato, dipende dallo stile della casa e dal gusto personale) e lo abbiamo dipinto. Dopodiché, abbiamo piegato i manici dei cucchiai e abbiamo attaccato la coppa al pezzo di legno con dei chiodi."
                ),
                CommentModel(
                    autor: UsersMockData.alem,
                    age_in_minutes: 120,
                    text: "Se sono d'argento vero, potresti anche pensare di farne dei gioielli, ma serve l'attrezzatura per saldare."
                ),
                CommentModel(
                    autor: UsersMockData.brolore,
                    age_in_minutes: 150,
                    text: "skibidiboppi forza napoli"
                )
            ]
        ),
        
        ProjectModel(
            id: 102,
            user: UsersMockData.brolore,
            title: "Vecchia Tazza",
            builtObject: nil,
            imagesNames: ["orange_mug_help"],
            isHelp: true,
            likeCount: 89,
            description: "Ho questa tazza arancione che adoro ma si è scheggiata. Qualche idea per non buttarla?",
            reuseList: [],
            toolList: [],
            age_in_minutes: 15, // 15 minuti fa
            comments: [
                CommentModel(
                    autor: UsersMockData.chiaredaze,
                    age_in_minutes: 8,
                    text: "Schiacciala del tutto e usa i pezzi per fare un mosaico su una cornice!"
                ),
                CommentModel(
                    autor: UsersMockData.alem,
                    age_in_minutes: 2,
                    text: "Kintsugi! Incolla i pezzi con della colla mischiata a polvere dorata, diventa un'opera d'arte."
                )
            ]
        ),
        
        ProjectModel(
            id: 103,
            user: UsersMockData.crostata,
            title: "Bottoni da Buttare",
            builtObject: nil,
            imagesNames: ["buttons_help"],
            isHelp: true,
            likeCount: 4,
            description: "Ho questi bottoni che ho accumulato nel tempo da varie giacche e cardigan. Non vorrei buttarli perché sono molto carini, ma non so proprio cosa farci... cosa consigliate?",
            reuseList: [],
            toolList: [],
            age_in_minutes: 2880, // 2 Giorni fa
            comments: [
                CommentModel(
                    autor: UsersMockData.chiaredaze,
                    age_in_minutes: 2400,
                    text: "Potresti farci dei bracciali o delle collane. Basta che prendi un filo di qualsiasi colore/materiali e magari qualche perlina per alternare un pochino!!"
                ),
                CommentModel(
                    autor: UsersMockData.rima,
                    age_in_minutes: 1800,
                    text: "Se hai un cardigan senza bottoni potresti cucirli lì. Non ha importanza se sono tutti diversi, dà un tocco vintage!!"
                ),
                CommentModel(
                    autor: UsersMockData.alem,
                    age_in_minutes: 12,
                    text: "Una cover per il telefono!! Mia sorella qualche tempo fa ha comprato una cover trasparente per il suo cellulare e con la colla a caldo ci ha attaccato i bottoni di una sua vecchia giacca"
                ),
                CommentModel(
                    autor: UsersMockData.brolore,
                    age_in_minutes: 150,
                    text: "skibidiboppi forza napoli"
                )
            ]
        ),
        
        // MARK: - PROJECTS
        
        //ProjectModel(
        //    id: 1,
        //    user: UsersMockData.rima,
        //    title: "Tazza Vaso",
        //    builtObject: "Vaso",
        //    imagesNames: [ "1_mug_pot", "2_mug_pot" ],
        //    isHelp: false,
        //    likeCount: 24,
        //    description: "Ho trasformato una vecchia tazza che non usavo da un po' di tempo in un vaso per piccole piante. Io ci ho messo una pianta grassa 🌵.\n\nL'unico step un pochino più complicato è stato creare un foro sul fondo della tazza per lo scolo dell'acqua. Per farlo ho usato un avvitatore con una punta per vetro (va bene anche per la ceramica), mi raccomando fate attenzione a non rompere tutto.\n\nSe qualcuno ha intenzione di ricreare il progetto e ha difficoltà scrivete pure un commento, sarò felice di aiutarvi, e non dimenticate di condividere il risultato nei commenti",
        //    reuseList: [ "Tazza", "Pianta", "Terra"],
        //    toolList: [ "Trapano" ],
        //    age_in_minutes: 520, // Circa 8 ore fa
        //    comments: [
        //        CommentModel(
        //           autor: UsersMockData.chiaredaze,
        //            age_in_minutes: 300,
        //            text: "Molto figo, grazie per i consigli nella descrizione, mi hanno regalato da poco una pianta grassa penso proprio che ci proverò anche io."
        //        ),
        //        CommentModel(
        //            autor: UsersMockData.alem,
        //            age_in_minutes: 10,
        //            text: "Attenzione a non spingere troppo col trapano o la ceramica si spacca a metà. Punta sempre bagnata!"
        //        )
        //    ]
        //),

        ProjectModel(
            id: 2,
            user: UsersMockData.chiaredaze,
            title: "Tin Lamp",
            builtObject: "Lampada",
            imagesNames: [ "1_tin_lamp", "2_tin_lamp", "3_tin_lamp" ],
            isHelp: false,
            likeCount: 32,
            description: "Avevo bisogno di un paio di lampade per abbellire la mia scrivania, e mi è venuta l'idea di riutilizzare delle lattine che stavo per buttare. Prima di tutto vi serve:\n- Lattina\n- Lampadina\n- Cavo\n- Attacco per lampada\n- Pittura acrilica (se volete dare un tocco di colore)\n\nIl procedimento non è troppo difficile:\n1) Prendi la lattina e fai un buco per far passare il cavo\n2) Connetti il cavo all'attacco per lampadine\n3) Incolla l'attacco per la lampada al fondo della lattina\n4) Avvita la lampadina\n\nOvviamente se vuoi pitturare la lattina ricordati di farlo prima di montare tutto.",
            reuseList: [ "Lattina", "Lampadina", "Porta Lampadina", "Cavo" ],
            toolList: [ "Trapano", "Cacciavite", "Strumenti da Elettricista", "Colla Attack" ],
            age_in_minutes: 180, // 3 ore fa
            comments: [
                CommentModel(
                   autor: UsersMockData.rima,
                   age_in_minutes: 120,
                   text: "L'effetto industriale è pazzesco, se le facessi di un bronzo opaco sarebbero perfette per il mio studio!"
                ),
                CommentModel(
                    autor: UsersMockData.brolore,
                    age_in_minutes: 5,
                    text: "Se ci lasci dentro un po' di sugo di pomodoro fa anche una luce rossa soffusa? 😂"
                )
            ]
        ),

        ProjectModel(
            id: 3,
            user: UsersMockData.rima,
            title: "Domino Sottobicchiere",
            builtObject: "Sottobicchiere",
            imagesNames: [ "1_sotto_domino" ],
            isHelp: false,
            likeCount: 23,
            description: "Salve, volevo condividere con voi un piccolo progetto su cui ho speso la mia mattinata. Da piccolo giocavo un sacco a domino e ora ho diversi set che non uso, per questo mi sono impegnato a trovare delle idee per riutilizzarli. Questa mattina ho preso un vecchio sottobicchiere in legno e sopra ci ho incollato con l'attack le tessere di domino. Ora ho un sottobicchiere bello e resistente.",
            reuseList: ["Tessere Domino", "Legno"],
            toolList: [ "Colla Attack" ],
            age_in_minutes: 7200, // 5 Giorni fa
            comments: [
                CommentModel(
                   autor: UsersMockData.chiaredaze,
                   age_in_minutes: 20,
                   text: "Che idea originale! Ne ho un set spaiato che non sapevo come usare, grazie Brolore!"
                ),
                CommentModel(
                    autor: UsersMockData.rima,
                    age_in_minutes: 15,
                    text: "Semplice ma di grande impatto visivo. Mi piace molto il contrasto bianco e nero."
                )
            ]
        ),

        ProjectModel(
            id: 4,
            user: UsersMockData.crostata,
            title: "Orecchini Lattina",
            builtObject: "Orecchini",
            imagesNames: ["1_orecchino_lattina", "2_orecchino_lattina"],
            isHelp: false,
            likeCount: 23,
            description: "Ciaoo, vi mostro un piccolo progettino che ho fatto. Onestamente non c'è molto da dire ho preso le linguette di alcune lattine e le ho trasformate in degli orecchini alternativi. Per quanto riguarda il \"gancio\" (non so qual è il nome ufficiale) l'ho comprato ad un negozio di merceria (gli stessi che vendono le cose per cucire).",
            reuseList: [ "Lattina", "Gancio Orecchino"],
            toolList: [ ],
            age_in_minutes: 40,
            comments: [
                CommentModel(
                   autor: UsersMockData.chiaredaze,
                   age_in_minutes: 20,
                   text: "Sono super punk! Li adoro, ne farò un paio per il concerto di sabato!"
                ),
                CommentModel(
                    autor: UsersMockData.alem,
                    age_in_minutes: 10,
                    text: "Controlla che le linguette non siano taglienti, magari passale con un po' di carta abrasiva fine."
                )
            ]
        ),

        ProjectModel(
            id: 5,
            user: UsersMockData.alem,
            title: "Jeans Porta Ombrellone",
            builtObject: "Porta Ombrellone",
            imagesNames: ["1_jeans_umbrella", "2_jeans_umbrella"],
            isHelp: false,
            likeCount: 40,
            description: "Ciao a tutt*! Con l'arrivo dell'estate ho ricominciato ad andare al mare, rigorosamente con il mio fedele ombrellone sempre a portata di mano, peccato che il mio porta Ombrellone si sia rotto proprio all'inizio della stagione. Visto che non avevo voglia di ricomprare l'intero ombrellone solo perché si era rotto il suo contenitore, mi sono ingegnato e sfruttando la mia macchina da cucire e un vecchio paio di jeans che non usavo più, ne ho creato uno nuovo! Sono molto soddisfatto del risultato, voi fatemi sapere cosa ne pensate!",
            reuseList: [ "Jeans", "Ombrellone" ],
            toolList: [ "Macchina da Cucire", "Ago e Filo", "Metro" ],
            age_in_minutes: 4320, // 3 Giorni fa
            comments: [
                CommentModel(
                   autor: UsersMockData.rima,
                   age_in_minutes: 18,
                   text: "Il denim è perfetto per la spiaggia, resiste a tutto! Ottimo lavoro di cucito."
                ),
                CommentModel(
                    autor: UsersMockData.brolore,
                    age_in_minutes: 5,
                    text: "Prossimo passo: ombrellone fatto interamente di calzini spaiati?"
                )
            ]
        ),

        ProjectModel(
            id: 6,
            user: UsersMockData.rima,
            title: "Liquor Lights",
            builtObject: "Lampada",
            imagesNames: ["1_liquor_light"],
            isHelp: false,
            likeCount: 145,
            description: "Chi l'ha detto che una serata finisce quando la bottiglia è vuota? 🥂 Ho trasformato le mie bottiglie preferite (Bombay per il blu, Kraken per il design vintage) in lampade d'atmosfera. \n\nIl trucco è usare delle 'fairy lights' a batteria o USB con il filo di rame. Le ho inserite dal collo della bottiglia aiutandomi con uno stecchino lungo per distribuirle bene. Se volete un lavoro da professionisti, potete forare il retro della bottiglia con una punta diamantata per nascondere il pacco batteria, ma anche così fanno un figurone sul mobile bar!",
            reuseList: ["Bottiglie di vetro vuote", "Fili di luci LED (Fairy Lights)"],
            toolList: ["Trapano con punta per vetro (opzionale)", "Pazienza"],
            age_in_minutes: 6,
            comments: [
                CommentModel(
                    autor: UsersMockData.brolore,
                    age_in_minutes: 10,
                    text: "Finalmente un modo per giustificare tutto quel Gin in dispensa. Geniale!"
                ),
                CommentModel(
                    autor: UsersMockData.chiaredaze,
                    age_in_minutes: 5,
                    text: "Quella del Kraken è bellissima, dove hai preso le luci?"
                )
            ]
        ),
        
        ProjectModel(
            id: 7,
            user: UsersMockData.brolore,
            title: "Tazza Portapenne",
            builtObject: "Portapenne",
            imagesNames: ["1_blu_mug", "2_blu_mug"],
            isHelp: false,
            likeCount: 20,
            description: "Hola todos! Visto che a natale c'è sempre quel parente che mi regala una tazza oramai ho una collezione infinita, e sto cercando metodi creativi per dargli uno scopo. Finora l'idea più semplice è questa, usarla semplicemente come porta penne. Seguitemi per altre idee geniali.",
            reuseList: [ "Tazza", "Cancelleria" ],
            toolList: [ ],
            age_in_minutes: 78,
            comments: [
                CommentModel(
                   autor: UsersMockData.alem,
                   age_in_minutes: 15,
                   text: "Brolore, il tuo livello di 'fai da te' è preoccupante... ma la tazza è bella."
                ),
                CommentModel(
                    autor: UsersMockData.rima,
                    age_in_minutes: 5,
                    text: "Se ci disegni sopra con dei pennarelli per ceramica diventa un pezzo unico!"
                )
            ]
        ),
        
        ProjectModel(
            id: 8,
            user: UsersMockData.chiaredaze,
            title: "Portapenne Legnoso",
            builtObject: "Portapenne",
            imagesNames: ["1_wood_pen_holder", "2_wood_pen_holder", "3_wood_pen_holder"],
            isHelp: false,
            likeCount: 20,
            description: "Mangio molti legumi, e per comodità li compro sempre già cotti in lattina, e dato che avevo bisogno di un porta penne ho deciso di crearne uno molto carino usando proprio una lattina. Prima di tutto abbiamo bisogno della lattina, poi nel mio caso ho deciso di decorarle con dei bastoncini di legno, per capirci gli stessi usati per fare gli stecchi dei ghiaccioli, poi serve anche della colla a caldo per attaccare tutto.\n\nIl procedimento è abbastanza semplice basta prendere la lattina e ricoprirla con i bastoncini incollandoli uno a uno. Il risultato vi piacerà sicuramente.\n\n P.S. se non mangiate molti ghiaccioli come me e quindi non avete abbastanza stecchi potete usare delle mollette in legno",
            reuseList: [ "Lattina", "Stecco Ghiacciolo", "Mollette" ],
            toolList: [ "Colla a caldo" ],
            age_in_minutes: 200,
            comments: [
                CommentModel(
                   autor: UsersMockData.chiaredaze,
                   age_in_minutes: 20,
                   text: "Non mi serve un porta penne, ma è così carino che quasi quasi ci provo anche iooo!"
                ),
                CommentModel(
                    autor: UsersMockData.alem,
                    age_in_minutes: 10,
                    text: "La colla a caldo tiene bene sul metallo? Io di solito graffio un po' la superficie prima."
                )
            ]
        ),
        
        ProjectModel(
            id: 9,
            user: UsersMockData.brolore,
            title: "Lattina Portapenne",
            builtObject: "Portapenne",
            imagesNames: [ "1_tin_pen_holder" ],
            isHelp: false,
            likeCount: 20,
            description: "Non buttate le lattine ci si possono fare un sacco di cose, io ci ho fatto un porta penne / porta pennelli, è estremamente semplice prendi una lattina e mettici dentro delle penne.\nLo so sono un genio.",
            reuseList: [ "Lattina" ],
            toolList: [ ],
            age_in_minutes: 4,
            comments: [
                CommentModel(
                   autor: UsersMockData.chiaredaze,
                   age_in_minutes: 20,
                   text: "Confermo sei un genio, ti paragonerei a Einstein."
                ),
                CommentModel(
                    autor: UsersMockData.rima,
                    age_in_minutes: 5,
                    text: "Almeno togli l'etichetta del pomodoro, dai!"
                )
            ]
        ),
        
        ProjectModel(
            id: 10,
            user: UsersMockData.brolore,
            title: "Portapenne Colorato",
            builtObject: "Portapenne",
            imagesNames: [ "1_colored_pen_holder" ],
            isHelp: false,
            likeCount: 20,
            description: "L'altro giorno ho visto un utente che aveva creato un porta penne partendo da una lattina, ho deciso di fare la mia versione semplificando un pochino il processo. Nel mio progetto basta prendere una lattina di alluminio e pitturarla con della pittura acrilica, nel mio caso ho scelto un bellissimo turchese. Spero vi piaccia.",
            reuseList: [ "Lattina", "Pittura acrilica" ],
            toolList: [ "Colla a caldo", "Pennelli" ],
            age_in_minutes: 2000,
            comments: [
                CommentModel(
                   autor: UsersMockData.chiaredaze,
                   age_in_minutes: 20,
                   text: "La semplicità prima di tutto, il turchese spacca!"
                ),
                CommentModel(
                    autor: UsersMockData.alem,
                    age_in_minutes: 15,
                    text: "Hai dato una mano di primer? L'acrilico sul metallo tende a scrostarsi facilmente."
                )
            ]
        ),
        
        ProjectModel(
            id: 11,
            user: UsersMockData.rima,
            title: "Lattina Vaso",
            builtObject: "Vaso",
            imagesNames: [ "1_tin_pot" ],
            isHelp: false,
            likeCount: 20,
            description: "Continuiamo a vedere come riutilizzare le lattine, oggi ho fatto una cosa abbastanza semplice ma simpatica. Basta prendere una lattina fare dei fori nel fondo, e pitturarla nei colori che vi piacciono di più, e se avete voglia provate a fare un bel disegno. Metteteci dentro un po' di terra e una piantina grassa, e avete fatto un vaso bellissimo e alternativo.",
            reuseList: [ "Lattina", "Pittura acrilica", "Terra", "Pianta" ],
            toolList: [ "Trapano", "Pennelli" ],
            age_in_minutes: 69,
            comments: [
                CommentModel(
                   autor: UsersMockData.rima,
                   age_in_minutes: 20,
                   text: "Se le appendi con uno spago crei un giardino verticale super moderno!"
                ),
                CommentModel(
                    autor: UsersMockData.brolore,
                    age_in_minutes: 5,
                    text: "Di questo passo diventerai una lattina anche tu."
                )
            ]
        ),
        
        ProjectModel(
            id: 12,
            user: UsersMockData.crostata,
            title: "Bracciale di bottoni",
            builtObject: "Bracciale",
            imagesNames: ["1_buttons_bracelet", "2_buttons_bracelet"],
            isHelp: false,
            likeCount: 60,
            description: "Ciao! Stavo rovistando nelle vecchie scatole che tengo abbandonate in cantina, e ne ho trovata una piena di bottoni di vario tipo. Visto che erano troppo belli per essere buttati, ho usato il filo che ho trovato nella scatola accanto per crearne dei braccialetti! Ho cominciato a regalarli in giro e sono stati molto apprezzati, spero che piacciano anche a voi :D\n\nP.S. se scorrete le foto trovate come collegare i bottoni tra loro.",
            reuseList: [ "Bottoni", "Filo" ],
            toolList: [ "Forbici", "Ago" ],
            age_in_minutes: 156,
            comments: [
                CommentModel(
                    autor: UsersMockData.rima,
                    age_in_minutes: 20,
                    text: "Che stile! Quelli in madreperla sono stupendi."
                ),
                CommentModel(
                    autor: UsersMockData.alem,
                    age_in_minutes: 10,
                    text: "Usa del filo di nylon se vuoi che durino di più, quello di cotone si usura."
                )
            ]
        ),
        
        ProjectModel(
            id: 13,
            user: UsersMockData.alem,
            title: "Vino Lamp",
            builtObject: "Lampada",
            imagesNames: ["1_bottle_lamp", "2_bottle_lamp"],
            isHelp: false,
            likeCount: 42,
            description: "Salve a tutti, non ho molte passioni nella vita, ma il vino è sicuramente una di queste. Quindi per onorarlo ho deciso di accumulare qualche bottiglia di vino per creare delle opere d'arte a loro dedicate da tenere a casa. Oggi ho un progetto un po' più complicato dove necessitiamo una bottiglia di vino, un filo elettrico, un interruttore da filo, una presa maschio, un portalampada e una lampadina. Poi servirà anche un trapano per fare un foro nella bottiglia e una punta adatta a bucare il vetro. Io per prima cosa ho fatto il foro nella bottiglia (fate attenzione a non far esplodere tutto) poi ho passato il filo e collegato tutto. Una volta finito mettete la lampadina nel portalampada, e incastrate in cima alla bottiglia. Il risultato mi piace un sacco e sta benissimo nella mia casa, spero che vi sia di ispirazione.",
            reuseList: [ "Bottiglia" ],
            toolList: [ "Trapano", "Attrezzi da elettricista" ],
            age_in_minutes: 19,
            comments: [
                CommentModel(
                    autor: UsersMockData.chiaredaze,
                    age_in_minutes: 20,
                    text: "Che figata! Devo iniziare a bere di più per averne una così."
                ),
                CommentModel(
                    autor: UsersMockData.brolore,
                    age_in_minutes: 5,
                    text: "Basta che non la accendi quando hai già bevuto troppo, o vedi le stelle doppie!"
                )
            ]
        ),
        
        ProjectModel(
            id: 14,
            user: UsersMockData.chiaredaze,
            title: "Tubo Spaghetti",
            builtObject: "Contenitore Spaghetti",
            imagesNames: ["1_spaghetti_tube", "2_spaghetti_tube"],
            isHelp: false,
            likeCount: 1450,
            description: "Come tutti sono un amante delle Pringles e settimana scorsa mentre ne stavo mangiando giusto un paio mi è venuto in mente come riutilizzare il resistente tubo che le contiene: crearci un contenitore per gli spaghetti.\n\nCi ho messo veramente poco a crearlo, ho preso il tubo e ci ho messo dentro gli spaghetti e in un attimo ho reso la credenza 10 volte più ordinata.\n\nPoi visto che mi piace disegnare e mi sentivo particolarmente ispirato ho deciso di abbellirlo dandogli una mano di bianco e poi ci ho disegnato sopra.\n\nSe vi piacciono le pringles e gli spaghetti questo è un must have.",
            reuseList: [ "Tubo Pringles" ],
            toolList: [ "Pennelli", "Pittura" ],
            age_in_minutes: 14,
            comments: [
                CommentModel(
                    autor: UsersMockData.rima,
                    age_in_minutes: 20,
                    text: "Ottima idea, probabilmente è un buon modo per avere la pasta al gusto Pringles 😅"
                ),
                CommentModel(
                    autor: UsersMockData.chiaredaze,
                    age_in_minutes: 10,
                    text: "L'ho fatto anche io ma l'ho ricoperto di carta regalo colorata!"
                )
            ]
        ),
        
        ProjectModel(
            id: 15,
            user: UsersMockData.brolore,
            title: "Tazza per Spazzolini",
            builtObject: "Portaspazzolini",
            imagesNames: ["1_white_mug", "2_white_mug"],
            isHelp: false,
            likeCount: 20,
            description: "Anche a voi capita di avere la credenza piena di tazze? Se la risposta è sì ho una soluzione per voi: trasformatela in un porta spazzolini. Il processo di trasformazione è altamente avanzato, ma se seguirete attentamente i passaggi che sto per darvi sono sicuro che ci riuscirete anche voi.\n\nPassaggi:\n 1) Metti una tazza in bagno\n2) Metti gli spazzolini nella tazza\n3) Fine.\n\nSeguitemi per altre idee geniali!",
            reuseList: [ "Tazza", "Spazzolini" ],
            toolList: [ ],
            age_in_minutes: 15,
            comments: [
                CommentModel(
                    autor: UsersMockData.alem,
                    age_in_minutes: 20,
                    text: "Guarda che se non fai un buco sul fondo ristagna l'acqua e diventa uno schifo... tutorial incompleto!"
                ),
                CommentModel(
                    autor: UsersMockData.chiaredaze,
                    age_in_minutes: 10,
                    text: "Brolore sei unico, riesci a far sembrare tutto un'impresa epica!"
                )
            ]
        ),
        
        ProjectModel(
            id: 16,
            user: UsersMockData.alem,
            title: "Industrial Pipe Lamp",
            builtObject: "Lampada da scrivania",
            imagesNames: ["1_pipe_lamp", "2_pipe_lamp", "3_pipe_lamp", "4_pipe_lamp"],
            isHelp: false,
            likeCount: 88,
            description: "Chi l'avrebbe mai detto che un tubo idraulico potesse diventare un pezzo di design? 💡\n\nPer questo progetto ho usato dei raccordi a gomito in PVC che ho trovato in garage. Dopo averli puliti e verniciati con colori vivaci (rosso e giallo), ho praticato un piccolo foro sul retro per far passare il cavo elettrico. Il segreto è usare una lampadina LED che non scalda molto, incastrandola perfettamente nel diametro del tubo. È super semplice e dà un tocco tech alla scrivania!",
            reuseList: ["Tubo PVC a gomito", "Cavo tessile con interruttore", "Portalampada E27", "Lampadina LED"],
            toolList: ["Cacciavite", "Trapano", "Vernice spray"],
            age_in_minutes: 25, // 25 minuti fa
            comments: [
                CommentModel(
                    autor: UsersMockData.rima,
                    age_in_minutes: 15,
                    text: "Adoro il colore giallo! Sembra un periscopio, troppo divertente."
                ),
                CommentModel(
                    autor: UsersMockData.chiaredaze,
                    age_in_minutes: 5,
                    text: "Hai usato una colla particolare per fissare il portalampada o sta fermo da solo?"
                )
            ]
        ),
        
        ProjectModel(
            id: 17,
            user: UsersMockData.crostata,
            title: "Tanica Lamp",
            builtObject: "Lampada d'atmosfera",
            imagesNames: ["1_tanica_lamp"],
            isHelp: false,
            likeCount: 878,
            description: "Avete presente quelle vecchie taniche per l'acqua distillata o il detergente? Invece di buttarle nel riciclo della plastica, le ho trasformate in lampade minimal. \n\nL'effetto della luce che attraversa la plastica opaca è pazzesco, crea un'atmosfera soffusa perfetta per la camera da letto. Il trucco è forare il tappo della tanica per incastrare il portalampada. Mi raccomando: usate SOLO lampadine LED che non scaldano, altrimenti la plastica della tanica si scioglie e facciamo un pasticcio! 🔥",
            reuseList: ["Tanichetta di plastica", "Portalampada con ghiera", "Cavo con interruttore"],
            toolList: ["Taglierino", "Trapano (o una forbice robusta)", "Lampadina LED"],
            age_in_minutes: 1200, // Circa 20 ore fa
            comments: [
                CommentModel(
                    autor: UsersMockData.alem,
                    age_in_minutes: 30,
                    text: "Ma è geniale! Ne ho una in garage che puzza ancora di sgrassatore, dici che se la lavo bene l'odore sparisce o mi profuma tutta la stanza quando la accendo? 😂"
                ),
                CommentModel(
                    autor: UsersMockData.rima,
                    age_in_minutes: 5,
                    text: "Bellissima! Se ne metti tre di dimensioni diverse vicine viene fuori un angolo super moderno."
                )
            ]
        )
    ]
}
