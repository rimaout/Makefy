*Sezione Riutilizzo:*

Per prima cosa abbiamo chiesto all'intervsiato di *pensare all'ultimo oggetto a cui è riuscito a dare una nuova vita, trovandogli un utilizzo alternativo*. 

#align(center, table(
  columns: (auto, auto),
  align: horizon,
  
  table.header(
    [*Domanda*], [*Scopo*],
  ),
  
  "Cosa ti ha spinto a riutilizzarlo?",
  "Capire cosa ha incentivato l'utente a riutilizzare l'oggeto in questione",
  
  "Puoi descrivermi passo passo il procedimento?",
  "Capire come l'utente affronta il task e quali strumenti o pratiche utilizza",
  
  "Quali sono state le principali difficoltà? Come le hai affrontate?",
  "Identificare le barriere che l'utente incontra e per far emergere eventuali workaround",
  
  "Come ti è venuta l'idea per riutilizzare quest'ogetto?",
  "Identificare le fonti di ispirazione e per individuare eventuali difficoltà legate alla mancanza di idee",

  "Se hai cercato guide/tutorial online, cosa hai trovato utile e cosa mancava?",
  "Capire quali sono i principali problemi delle guide presenti online consultate degli utenti",
))

Al fine di ottenere informazioni anche da coloro che hanno dichiarato di non aver mai praticato il riutilizzo, è stato chiesto:

#align(center, table(
  columns: (auto, auto),
  align: horizon,
  
  table.header(
    [*Domanda*], [*Scopo*],
  ),

    "Pensa a un oggetto che stai conservando con l'intenzione di riutilizzarlo. Cosa ti impedisce di iniziare ora?",
    "Capire i motivi per cui l'utente non vuole o può riutilizzare oggetti",
))


Infine, sono state poste delle domande volte a comprendere se il riutilizzo sia considerato un’attività prettamente individuale o se esista il desiderio di mostrare i propri risultati con gli altri.

#align(center, table(
  columns: (auto, auto),
  align: horizon,
  
  table.header(
    [*Domanda*], [*Scopo*],
  ),

  "L'ultima volta che hai finito di riusare un oggetto: hai pensato di mostrarlo a qualcuno o di pubblicarlo sui social? Cosa è successo?",
  "Utile per capire se c'é bisogno di collaborazione fra utenti",

  "Ricordi un'occasione in cui volevi pubblicare un tuo lavoro ma alla fine hai rinunciato? Cosa ti ha bloccato o fatto cambiare idea?",
  "Identificare le principali limitazione e gli ostacoli in cui si imbatte l'utente quando vuole condividere un progetto",
))

=== Sezione Riparazione <sezione-interviste-riparazzione>

Per prima cosa abbiamo chiesto all'intervsiato di *pensare all'ultimo oggetto che è riuscito a riparare*. Sucessivamenre sono state poste le seguenti domande:

#align(center, table(
  columns: (auto, auto),
  align: horizon,
  
  table.header(
    [*Domanda*], [*Scopo*],
  ),
  
  "Cosa ti ha spinto a ripararlo?",
  "Capire cosa ha portato l'utente a riparare l'oggetto in questione.",
  
  "Puoi descrivermi passo passo il procedimento?",
  "Capire come l'utente affronta il task e quali strumenti o pratiche utilizza",

  "Quali sono state le principali difficoltà? Come le hai affrontate?",
  "Capire i principali problemi e come l'utente li ha affrontati.",
))

*Parte come hai capito come si fa:*

#align(center, table(
  columns: (auto, auto),
  align: horizon,
  
  table.header(
    [*Domanda*], [*Scopo*],
  ),

    "Quale è stato il processo che ti ha portato a capire come riparare questo oggetto?",
    "Ricostruire i passaggi della riparazione dell'oggetto in questione.",

    "Se hai cercato guide/tutorial online, cosa hai trovato utile e cosa mancava?",
    "Individuare i principali problemi delle guide presenti online trovate dall'utente.",
    
))

*Parte per chi non ha mai riparato:*

#align(center, table(
  columns: (auto, auto),
  align: horizon,
  
  table.header(
    [*Domanda*], [*Scopo*],
  ),

    "Pensa a un oggetto rotto che conservi in casa. Cosa ti ha impedito di ripararlo fino ad ora?",
    "Capire i principali motivi per i quali gli utenti non vogliono/possono riparare oggetti.",
))


*Parte Condivisione:*

#align(center, table(
  columns: (auto, auto),
  align: horizon,
  
  table.header(
    [*Domanda*], [*Scopo*],
  ),

  "Ti è mai capitato di aiutare qualcuno a riparare un oggetto? Come è andata? Con che mezzo l’hai fatto?",
  "Individuare se c'é il bisogno di collaborazione fra utenti.",

  // --- SEPARATORE CASO SÌ ---
  table.cell(
    colspan: 2, 
    fill: luma(240), // Aggiunge uno sfondo grigio chiaro per staccare visivamente
    align: center
  )[*Se l'intervistato HA aiutato qualcuno*],

  "Cosa ti ha spinto a farlo?\nQuali sono state le difficoltà?",
  "Individuare ostacoli e motivazioni nella collaborazione tra utenti.",

  // --- SEPARATORE CASO NO ---
  table.cell(
    colspan: 2, 
    fill: luma(240), 
    align: center
  )[*Se NON HA aiutato qualcuno*],

  "Cosa ti ha fermato?",
  "Capire perchè gli utenti non vogliono/possono aiutare gli altri.",
))
