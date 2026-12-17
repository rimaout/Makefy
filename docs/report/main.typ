#import "@preview/ilm:2.1.1": *

#set text(lang: "it")
#show link: underline
#show link: set text(fill: blue)

#set text(font: "Roboto")

#show: ilm.with(
  title: [Makefy],
  authors: (
    "Alessio Marini",
    "Chiara Petrucci",
    "Cristina Porceddu",
    "Lorenzo Rufo",
    "Matteo Ricchiuto"
  ),
  figure-index: (enabled: true),
  table-index: (enabled: true),
  listing-index: (enabled: true),
  table-of-contents: [],
  chapter-pagebreak: false,
)

#set page(margin: (top: 3cm, bottom: 2cm, left: 2cm, right: 2.5cm))
#counter(page).update(1)
#set text(size: 11pt)

= Introduzione

Il tema assegnato per il progetto è *Gestione del ciclo di vita quotidiano degli oggetti personali: riciclo, riuso e riparazione*.

Al fine di definire il focus della nostra applicazione, abbiamo inizialmente condotto un'indagine (@sezione-needfinding) per identificare le necessità e le difficoltà riscontrate dalle persone nel riuso e riparazione di oggetti.

Successivamente, abbiamo sviluppato degli storyboards (@sezione-storyboards) per contestualizzare l'uso dell'applicazione nel mondo reale, immaginando come lo strumento potesse essere utilizzato per risolvere le problematiche emerse.

La progettazione (@sezione-progettazione) si è articolata in 5 iterazioni. Le prime due hanno previsto la creazione di prototipi a bassa fedeltà (paper prototype), mentre le ultime tre sono state dedicate ai prototipi ad alta fedeltà, con lo sviluppo di un'applicazione iOS scritta in Swift. Al termine di ogni iterazione, sono state condotte 5 sessioni di evaluation (valutazione utente) per identificare problemi di usabilità e risolverli nel ciclo successivo.

Questo approccio ha portato alla realizzazione di un'applicazione che permette agli utenti di trovare ispirazione su come riutilizzare oggetti e di condividere le proprie creazioni, alimentando una community di supporto reciproco basato sulla sostenibilità.

= Needfinding <sezione-needfinding>

In fase iniziale, il nostro progetto non prevedeva una soluzione già definita. L'unico obiettivo prestabilito era lo sviluppo di un'app dedicata al riutilizzo o alla riparazione di oggetti di uso domestico.

Ci siamo quindi avvalsi di una fase di need finding, per analizzare in profondità le reali difficoltà e i bisogni degli utenti.
In particolare, si compone di:
- Interviste (@sezione-interviste)
- Questionario (@sezione-questionario)
- Storyboards (@sezione-storyboards)

== Interviste <sezione-interviste>

Per quanto riguarda le interviste, abbiamo formulato delle domande utilizzando principalmente la tecnica del *process mapping*, ovvero chiedere agli intervistati l'intero processo necessario per compiere le varie attività.

Le interviste sono articolate in tre macro-sezioni: una fase conoscitiva (@sezione-interviste-conoscitiva), una dedicata riutilizzo (@sezione-interviste-riutilizzo-riparazione) e una alla riparazione (@sezione-interviste-riutilizzo-riparazione). Le domande relative al riuso e alla riparazione sono volutamente simili, permettendoci in questo modo di analizzare (@sezione-interviste-analisi) i due ambiti e far emergere con chiarezza le differenze.

=== Sezione conoscitiva <sezione-interviste-conoscitiva>

La prima sezione, di carattere conoscitivo, ha il duplice obiettivo di mettere a proprio agio l'intervistato e raccogliere dati di base (nome, età, occupazione, etc...). Durante questa fase preliminare è stata inoltre esplicitata la distinzione terminologica tra i due concetti cardine dell'indagine:
- *Riparazione*: ripristinare la funzionalità di un oggetto danneggiato
- *Riutilizzo*: conferire una nuova vita a un oggetto, assegnandogli uno scopo differente da quello originario 
  
=== Sezione Riutilizzo e Riparazione <sezione-interviste-riutilizzo-riparazione>

La lista di domande e il loro scopo possono essere trovate a: #link("https://drive.google.com/file/d/18YKOwyk8wulKWGF40j3eevOrclsjfu9g/view?usp=drive_link")[PDF Domande Riutilizzo e Riparazione - Interviste]

=== Analisi Risposte Interviste <sezione-interviste-analisi>

Dall'analisi delle interviste è stato possibile constatare che gli utenti tendono a non disfarsi degli oggetti per tre motivazioni principali:
- *Legame affettivo*: Un forte valore sentimentale rappresenta una un elevato incentivo che spinge gli utenti a tentare anche riparazioni complesse.
- *Sostenibilità*: Alcuni intervistati cercano di evitare gli sprechi soprattutto per ridurre i rifiuti e non alimentare dinamiche di "usa e getta".
- *Risparmio economico*: Gli intervistati sono propensi a riparare oggetti quando comporta un vantaggio economico rispetto all'acquisto di un prodotto nuovo. Come verrà illustrato in seguito, tuttavia, questo aspetto rappresenta parallelamente anche una delle principali barriere.

Come accennato, è possibile notare come il risparmio economico non sia applicabile a tutte le categorie di oggetti. Per alcuni prodotti, infatti, il costo dei componenti si avvicina o supera quello del prodotto nuovo, spingendo l'utente a preferire la sostituzione alla riparazione. Altri ostacoli rilevanti includono la *ridotta disponibilità di tempo*, la *carenza di competenze tecniche* (specialmente nell'ambito dei componenti elettronici) e il *timore di danneggiare l'oggetto* soprattutto se vi è un forte legame affettivo.

Per quanto riguarda la ricerca di guide, gli utenti tendono a preferire il digitale. _YouTube_ si attesta come la piattaforma di riferimento per le riparazioni, grazie all'efficacia dei video tutorial _"step-by-step"_. Al contario, social come _Instagram e Pinterest_ vengono utilizzati prevalentemente come fonti di ispirazione o per trovare idee di riutilizzo creativo.

Dalle domande riguardo le abitudini di condivisione, si evidenzia che gli utenti tendono a mostrare le proprie creazioni quasi esclusivamente a una cerchia ristretta di conoscenti (solitamente utilizzando app di messaggistica come _Whatsapp_). I progetti raramente vengono pubblicati sui social tradizionali. Questo comportamento è riconducibile alla percezione che i propri lavori non siano qualitativamente all'altezza o al presupposto che i propri followers non siano interessati a questo genere di contenuti.

== Questionario <sezione-questionario>

Analogamente a quanto fatto per le interviste, il questionario si suddivide in sezioni distinte tra domande relative alla riparazione e domande incentrate sul riutilizzo.

La lista completa con tutte le domande e il loro scopo può essere trovata a: #link("https://drive.google.com/file/d/1t9k71aHf_HQMguGh0Hm8g1Hi0jZwbDJt/view?usp=drive_link")[Lista domande questionario]

=== Analisi Riposte Questionario

Dai questionari viene evidenziato come la maggior parte degli utenti si definisce _alle prime armi_ con le riparazioni, tendendo a cimentarsi in tali attività solo se queste non rappresentano un'eccessiva complessità. Questo scenario si verifica nonostante gli utenti abbiano a disposizione in casa strumenti di base (cacciaviti, martelli, etc...). Al contrario, attrezzature più avanzate e specifiche (saldatori a stagno, stampanti 3D, etc...) risultano raramente possedute.

Tuttavia, i fattori chiave che hanno guidato le decisioni dell'app riguardano due dinamiche principali: da un lato, la *mancanza di idee o ispirazione* per il riutilizzo degli oggetti. Dall'altro la *carente voglia di scrivere guide* all'interno di piattaforme, nonostante la loro necessità di consultare tutorial dettagliati.

=== Conclusioni Needfinding 

1. *Bisogni Etici ed Economici*
  - Riduzione dell'impatto ambientale: esigenza di minimizzare la produzione di rifiuti, estendendo il ciclo di vita degli oggetti
  - Risparmio economico: volontà di contrarre le spese personali riducendo la frequenza di acquisti di nuovi prodotti
  - Legame Affettivo: desiderio di preservare e ripristinare oggetti a cui si è legati emotivamente

2. *Bisogni Creativi e di Ispirazione*
  - Superamento del blocco creativo: Molti utenti non riutilizzano oggetti a causa di carenza di idee.
  - Ispirazione basata sull'oggetto: Necessità di ricevere suggerimenti sulle possibilità di riutilizzo di uno specifico oggetto già in proprio possesso
  - Alternativa all'acquisto: Necessità di capire come ottenere un oggetto di cui si ha bisogno, riutilizzando ciò che si possiede.

3. *Bisogni Sociali e di Condivisione*
  - Semplificazione della documentazione: Esigenza di strumenti digitali che rendano la creazione di guide rapida e intuitiva, eliminando la fatica di scrivere procedimenti dettagliati o montare video complessi.
  - Piattaforme dedicate: Molti utenti evitano la condivisione sui social tradizionali (_Instagram_, _TikTok_, etc...) poiché non reputano i propri lavori "abbastanza rilevanti" o temono il giudizio altrui. Emerge quindi la necessità di uno spazio dedicato, dove la condivisione sia percepita come un valore utile per la community

4. *Bisogni relativi alle Riparazioni* 
  - Diagnostica del guasto: Gli utenti necessitano di supporto guidato per identificare l'origine del problema (specialmente nel caso di oggetti complessi).
  - Valutazione della convenienza: Bisogno di strumenti che aiutino a stimare se lo sforzo richiesto (in termini di tempo e denaro) sia effettivamente inferiore al costo di sostituzione del prodotto.
  - Valutazione Utensili: Necessità di istruzioni chiare sugli strumenti da utilizzare, così da valutare preventivamente se é possibile effettuare la riparazione in modo autonomo.
  
== Prima Revisione

In occasione della prima revisione, non avendo ancora ultimato gli storyboard, abbiamo presentato il nostro lavoro fermandoci alla fase di needfinding.

Dal confronto con il professore in merito ai risultati ottenuti da interviste e questionari, abbiamo deciso di focalizzarci sul riutilizzo, escludendo la riparazione. I need e le problematiche di questi due ambiti sono così differenti da rendere inefficace lo sviluppo di un'unica applicazione in grado di gestirli entrambi.

Inoltre questa riflessione ci ha portato a creare un'applicazione in cui gli utenti sono allo stesso tempo consumatori e produttori di contenuti, eliminando così la necessità di una generazione di materiali da parte degli sviluppatori.

== Task e Storyboard <sezione-storyboards>

Abbiamo ideato una serie di task il cui obiettivo è soddisfare i need individuati nella sezione precedente (need finding) e allo stesso tempo, accompagnare l'utente lungo l'intera esperienza di riutilizzo di un oggetto: dalla fase ideativa (ricerca ispirazione), a quella operativa (richiesta di consigli), fino alla fase di condivisione del risultato.

=== Richiesta di Aiuto

Questo storyboard illustra come l'applicazione consenta agli utenti di chiedere aiuto ai propri amici (tramite la funzione dedicata "helpme") per trovare, ad esempio, idee pratiche su come riutilizzare una tazza rotta.

#align(center, image("../storyboards/01-helpme-request.jpg", width: 70%))

Il task risponde ai seguenti need degli utenti:
- Riduzione dell'impatto ambientale
- Risparmio economico
- Superamento del blocco creativo
- Piattaforme dedicate

=== Condividere il risultato finale in modo semplice e breve

Questo storyboard mostra come l'applicazione permetta agli utenti di condividere i propri progetti di riutilizzo in modo rapido e intuitivo.

#align(center, image("../storyboards/02-upload-project.jpg", width: 70%))

Il task risponde ai seguenti need degli utenti:
- Semplificazione della documentazione
- Piattaforme dedicate

=== Ricerca ispirazione su come riutilizzare un oggetto

Questo storyboard illustra come l'applicazione agevoli la ricerca di ispirazione per il riutilizzo di oggetti inutilizzati. La funzionalità, infatti, consente di scoprire in che modo altre persone hanno trasformato lo stesso tipo di oggetto, aiutando così l'utente a superare la mancanza di idee.

#align(center, image("../storyboards/03-search-reuse.jpg", width: 70%))

Il task risponde ai seguenti need degli utenti:
- Riduzione dell'impatto ambientale
- Superamento del blocco creativo
- Legame Affettivo

=== Ricerca ispirazione per ottenere un oggetto riutilizzando ciò che si ha

Questo storyboard illustra come l'applicazione offra un'alternativa agli utenti che desiderano evitare l'acquisto di un nuovo prodotto, consentendo loro di scoprire come altri abbiano realizzato oggetti simili riutilizzando materiali già presenti in casa.

#align(center, image("../storyboards/04-search-build.png", width: 70%))

Il task risponde ai seguenti need degli utenti:
- Alternativa all'acquisto
- Risparmio economico

=== Commentare helpme per dare consigli

Questo storyboard illustra come gli utenti possano supportare i propri amici fornendo consigli e suggerimenti all'interno della sezione commenti dedicata ai post di richiesta di aiuto (funzionalità "helpme").

#align(center, image("../storyboards/05-comment-advice.jpg", width: 70%))

Il task risponde ai seguenti need degli utenti:
- Piattaforme dedicate
- Assistenza tecnica da amici e parenti

= Prototipi <sezione-progettazione>

== Evaluation

Per la valutazione dei prototipi, abbiamo condotto delle sessioni di test coinvolgendo sia utenti finali sia membri del team.

A ciascun utente sono stati sottoposti cinque scenari con i relativi task, adottando la tecnica del *Think Aloud*. Abbiamo quindi chiesto ai partecipanti di descrivere le azioni compiute e le aspettative sui risultati durante l'interazione. Durante queste sessioni, i membri del team hanno assunto tre ruoli: l'_human computer_ incaricato di manipolare fisicamente i componenti cartacei, _l'osservatore_ preposto a prendere appunti, e _il facilitatore_ con il compito di illustrare il task e assistere l'utente in caso di blocco o difficoltà.

Per quanto riguarda le valutazioni expert-based, abbiamo invece impiegato la tecnica della *Heuristic Evaluation.*

Di seguito si riporta l'elenco degli scenari e dei task proposti:

=== Task 1 (Richiesta di Aiuto):

*Scenario*: Sei molto affezionato a un paio di vecchi scarponi che non vuoi buttare, ma non hai idea di come riutilizzarli. Hai deciso di chiedere suggerimenti alla community dell'applicazione.

*Task*: Carica una richiesta di aiuto (un "helpme") dove chiedi agli utenti delle idee su come riutilizzare lo scarpone per dargli nuova vita.

*Azioni attese da parte dell'utente:*
1. Aprire l'app e andare nella sezione per caricare un "helpme"
2. Caricare almeno una foto dello scarpone dalla galleria
3. Inserire un titolo. L'obiettivo in questa fase è catturare l'attenzione: non è obbligatorio inserire una descrizione letterale dell'oggetto, ma si può optare per un approccio più creativo o ironico (ad esempio "Aiuto puzzolente")
4. Inserire la tipologia di oggetto da riutilizzare (ci aspettiamo "Scarpone")
5. Aggiungere una descrizione spiegando il problema
6. Postare la richiesta di aiuto

=== Task 2 (Condividere il risultato finale):

*Scenario*: Hai riutilizzato con successo una vecchia tazza a cui eri molto legato, trasformandola in un piccolo vaso per piante grasse. Per farlo, hai utilizzato un trapano per forare la tazza in modo da creare uno scolo per l'acqua. Essendo soddisfatto del risultato, desideri condividere il tuo lavoro per ispirare altri utenti interessati a un progetto simile.

*Task*: Carica il tuo progetto sull'app, compilando tutte le informazioni necessarie. Specifica l'importanza dell'uso del trapano per creare il foro di drenaggio, aiutando gli altri a capire la fattibilità del progetto.

*Azioni attese da parte dell'utente:*
1. Aprire l'app e andare nella sezione per caricare un "Progetto"
2. Caricare delle foto, possibilmente la prima foto deve essere il risultato finale in quanto verrà mostrata come anteprima
3. Inserire un titolo. L'obiettivo in questa fase è catturare l'attenzione: non è obbligatorio inserire una descrizione letterale dell'oggetto
4. Inserire la tipologia di oggetto creato (ci aspettiamo "Vaso")
5. Inserire una descizione del progetto (magari menzionando anche l'uso del trapano)
6. Inserire gli oggetti riutilizzati nell'apposita sezione (ci aspettiamo "Tazza")
7. Inserire gli strumenti utilizzati nell'apposita sezione (ci aspettiamo "Trapano")
8. Postare il progetto

=== Task 3 (Ricerca ispirazione su come riutilizzare un oggetto) 

*Scenario*: Hai appena svuotato una lattina di fagioli e, invece di buttarla, decidi di trasformarla in qualcosa di nuovo. Tuttavia, non hai alcuna idea di cosa poterne ricavare.

*Task*: Consulta l'applicazione per scoprire in che modo altri utenti abbiano riutilizzato una lattina per creare nuovi oggetti, in modo da trarne ispirazione per il tuo progetto.

*Azioni attese da parte dell'utente:*
1. Aprire l'app e andare nella sezione di ricerca
2. Selezionare l'opzione "Reuse"
3. Scrivere il nome dell'oggetto da riutilizzare (ci aspetiamo "lattina")
4. Aprire diversi post fino a quando non si sente ispirato

=== Task 4 (Ricerca ispirazione per ottenere un oggetto riutilizzando ciò che si ha):

*Scenario*: Ti servirebbe una nuova lampada per la tua camera, ma per risparmiare hai deciso di non comprarla e di provare a costruirla tu usando materiali che hai già in casa. Tuttavia, non sai bene da dove cominciare.

*Task*: Utilizza l'applicazione per cercare come gli utenti hanno costruito una lampada tramite il riutilizzo di vecchi oggetti, così da trovare l'ispirazione necessaria per il tuo lavoro. Per aiutarti nella ricerca, utilizza i filtri per ordinare il risultato per "Popolarità".

*Azioni attese da parte dell'utente:*
1. Aprire l'app e andare nella sezione di ricerca
2. Selezionare l'opzione "Build"
3. Scrivere il nome dell'oggetto da costruire (ci aspettiamo "lampada")
4. Filtrare il risultato per "Popolarità"
4. Aprire diversi post fino a quando non si sente ispirato

=== Task 5 (Commentare helpme per dare consigli):

*Scenario*: Sei in un momento di pausa e stai navigando nel feed dell'applicazione per passare il tempo. Noti che un tuo amico ha pubblicato una richiesta di aiuto (funzionalità "helpme").

*Task*: Utilizza l'applicazione per lasciare un commento sotto il post dell'utente, scrivendo un consiglio pratico per aiutarlo a proseguire il suo lavoro.

*Azioni attese da parte dell'utente:*
1. Aprire l'app e andare nella sezione "Friends" del feed
2. Scorrere i post finché non trova un post "Helpme" che cattura la sua attenzione
3. Aprire il post
4. Andare nella sezioni commenti, e lasciare un consiglio 

== Paper e High fidelity Prototype
Attraverso gli scenari e i task descritti in precedenza, abbiamo condotto cinque iterazioni di design per la realizzazione del prototipo. Le prime due si sono basate sui paper prototype, mentre le tre successive hanno previsto l'impiego degli high-fidelity prototype. Di seguito illustreremo i principali riscontri emersi dalle evaluation e le relative modifiche implementate in ciascuna iterazione.

=== Prototype 1 (Paper - Low Fidelity)
#align(center, image("../prototypes/v1-paper.jpg", width: 70%))

Dalle cinque evaluation condotte su questo primo prototipo sono emerse le seguenti criticità:
- Il bottone (+) per caricare i progetti risulta "nascosto", essendo collocato esclusivamente all'interno della schermata del profilo
- Confusione tra i termini "New Post" e "New Project"
- Troppa similarità tra la scermata "New Post" e "New Project"
- Difficoltà nell'interpretazione dei termini "Reuse" e "Build" nella schermata di ricerca
- Gli utenti inseriscono titoli generici o poco esplicativi (è un problema perché utilizzimo il titolo come campo per effetuare la ricerca)

Per risolvere questi problemi abbiamo implementato le seguenti modifiche:
- Il tasto (+) è stato posizionato sia nella schermata del profilo che nella scermata home
- Il termine "New Post" è stato cambiato in "New Helpme"
- Diversificate la schermate "New Project" e "New Helpme" aggiungendo in:
  - new helpme: il campo "cosa vorresti riutilizzare" 
  - new project: il campo "cosa hai creato" e la lista dei tool usati
- Utilizzo di empty state screen nella schermate di ricerca

Per l'analisi completa dei problemi e dei cambiamenti si rimanda a:

#link("https://docs.google.com/document/d/1LwwqI-d8BZclk4C1eQn1qiHkR0KmUbAU3ZMqbUFiX6I/edit?usp=sharing")[link al report completo]

=== Prototype 2 (Paper - Low Fidelity)

#align(center, image("../prototypes/v2-paper.jpg", height: 40%))

Dalle cinque evaluation condotte su questo primo prototipo sono emerse le seguenti criticità:
- Durante l'inserimento delle foto, gli utenti non intuiscono la necessità di rispettare una sequenza specifica (l'applicazione, infatti, richiede idealmente che la prima foto caricata mostri il risultato finale del progetto, fungendo così da anteprima)
- Difficoltà nell'individuare la categoria più appropriata per la ricerca degli oggetti con confusione tra le opzioni _Reuse_ e _Build_
- Difficoltà nel trovare la sezione commenti

Per risolvere questi problemi abbiamo implementato le seguenti modifiche:
- Inserito una scritta _"Project Cover"_ per far capire che la prima foto è quella di copertina
- Resa più chiara la pagina di ricerca soprattutto per quanto riguarda le due sezioni di "Reuse" e "Build"
- Ingrandito e riposizionato il tasto commenti

Per l'analisi completa dei problemi e dei cambiamenti si rimanda a:
#link("https://docs.google.com/document/d/1HHBpoEn_AMfOuB_5Q6bsEGhe-wagEl3H_d2IXWQgR8U/edit?usp=drive_link")[link al report completo]

=== Prototype 3 (App - High Fidelity)

#align(center, image("../prototypes/v3-swiftui.png", width: 70%))

Dalle cinque evaluation condotte su questo primo prototipo sono emerse le seguenti criticità:
- Difficoltà nel chiudere la tastiera
- Al termine di una pubblicazione, non risulta chiaro se l'operazione fosse effettivamente andata a buon fine
- Molti utenti dimenticano di premere il tasto (+) per confermare l'inserimento di un materiale
- Troppi pochi caratteri a disposizione per il titolo

Per risolvere questi problemi abbiamo implementato le seguenti modifiche:
- Aggiunta gesture per la chiusura della tastiera
- Aggiunto un avviso sulla _dynamic island_ per mostrare il completamento della pubblicazione
- Se l'utente dimentica di compilare un campo nelle pubblicazioni, viene mostrato in rosso
- Risolti vari bug della tastiera. È stata introdotta la chiusura automatica della tastiera ogni volta che l'utente interagisce con un'area esterna a essa
- La lunghezza massima consentita per l'inserimento dei titoli è stata incrementata, passando da 16 a 22 caratteri

Per l'analisi completa dei problemi e dei cambiamenti si rimanda a:
#link("https://docs.google.com/document/d/1Dla4CxXQ6yIBnTajajC-vFKmxRmMI5Z3-qTAHhRfr6s/edit?usp=drive_link")[link al report completo]

== Seconda Revisione

Nella seconda revisione abbiamo esposto gli storyboard che non avevamo mostrato nella prima revisione, inoltre abbiamo condiviso anche i primi 3 prototipi (2 low fidelity e 1 high fidelity).

Confrontandoci con il professore abbiamo in merito ai vari task, abbiamo notato una forte somiglianza con i task 3 e 4, essendo entrambi incentrati sulla ricerca. Abbiamo quindi deciso di differenziarli introducendo dei filtri per ordinare i risulati (ordina risulati ricerca per popolarità, etc...)

=== Prototype 4 (App - High Fidelity)

#align(center, image("../prototypes/v4-swiftui.png", width: 70%))

Dalle cinque evaluation condotte su questo primo prototipo sono emerse le seguenti criticità:
- Uscendo prematuramente dal form di creazione di un post, tutti i dati inseriti vanno persi senza che l'utente riceva alcun messaggio di avviso
- Gli utenti hanno tentato spontaneamente di riordinare le immagini trascinandola (interazione che non era stata implementata)
- Alcuni utenti digitano il nome del materiale ma non premono il tasto (+)
- Una volta avviata la ricerca, il selettore delle categorie (picker) diventava invisibile, impedendo agli utenti di cambiare categoria in corso d'opera


Per risolvere questi problemi abbiamo implementato le seguenti modifiche:
- La schermata di creazione di un post è stata divisa in 3 schermate: una per le foto, una per titolo e descrizione, e una per i tag (oggetto creato, oggetti utilizzati, strumenti necessari)
- Introdotta la possibilità di riordinare o modificare le foto durante la creazione del post tramite gesture di trascinamento
- Aggiunta barra di scorrimento che mostra la progressione durante la creazione di un post
- Aggiunta una richiesta di conferma quando si vuole annullare la creazione di un post, per evitare la perdita dei progressi
- Aggiunti warnings nella sezione dei tag. Per esempio se si scrive un tag ma non lo si aggiunge alla lista, viene mostrato un warning prima di postare
- Picker della ricerca reso sempre visibile

Per l'analisi completa dei problemi e dei cambiamenti si rimanda a: 
#link("https://docs.google.com/document/d/1be14wOe5E2-R-1l6saTeA-z7MAp6V9KH-awmtkBip2I/edit?usp=drive_link")[link al report completo]

=== Prototype 5 (App - High Fidelity)

#align(center, image("../prototypes/v5-swiftui.png", width: 70%))

Dalle cinque evaluation condotte su questo primo prototipo sono emerse le seguenti criticità:
- Limite caratteri del titolo ancora troppo restrittivo
- Alcuni utenti scambiano la lista dei tool con quella degli oggetti
- Per alcuni utenti non è ancora chiaro che la prima foto è quella di copertina

Per l'analisi completa dei problemi e dei cambiamenti si rimanda a:
#link("https://docs.google.com/document/d/1zGIrCdqGvQOdAALynFcuZS3zUvauIZQNK2vfXiF6p08/edit?usp=drive_link")[link al report completo]

= Human Interface Guidelines Utilizzate - iOS

- Adozione dei *colori di sistema* Apple, con supporto nativo alla Light e Dark Mode, per garantire un'elevata accessibilità e leggibilità
- Impiego di *componenti nativi SwiftUI*, con il materiale *Liquid Glass* (iOS 26)
- Utilizzo coerente della *Tab Bar* come navigazione primaria per le pagine principali
- Uso della *Toolbar* per il posizionamento di "floating action button"
- Collocazione dei bottoni di navigazione nelle posizione definite nelle guidelines appple (Back button in alto a sinistra, Done in alto a destra, Cancel in alto a sinistra) 
- Implementazione di *Empty State View* per fornire indicazioni chiare e guidare l'utente nelle schermate temporaneamente prive di contenuto.
- I bottoni vengono mostrati in *stato disabilitato* (grigio chiaro) quando le precondizioni non sono soddisfatte (es. form incompleto)
- In caso di errore vengono mostrati messaggi nella dynamic island (*Error handling*)
- Utilizzo di *Animazioni* e *Haptic Feedback* (es. coriandoli, animazione di invio) per fornire positivo al completamento di un'azione
- Per le azioni distruttive (es. annullare la creazione di un post) viene mostrato un alert con due opzioni, una per proseguire e una per annullare (*Safe cancel*)
- Utilizzo di componenti nativi per la ricerca tramite *`.searchable()`* / `UISearchController`

= Trasparenza sull'uso di strumenti di AI Generativa
Nel corso dello sviluppo del progetto, il team si è avvalso di strumenti di AI generativa in due specifiche fasi:
- Dopo aver raccolto e trascritto i dati derivanti da interviste, questionari e test dei prototipi, le informazioni sono state elaborate tramite _NotebookLM_. Questo ci ha permesso di estrarre schemi di sintesi e dati statistici funzionali alle fasi successive della ricerca
- È stato utilizzato _Gemini_ come supporto alla programmazione dell'interfaccia grafica in _SwiftUI_ per i prototipi high fidelity
