#set page(paper: "us-letter", margin: 12mm)

// Boîte réponse (hauteur paramétrable)
#let answer-box(height) = block(
  width: 100%,
  height: height,
  stroke: 0.9pt + black,
  fill: luma(250),
  inset: 5pt,
  [
    *Réponse :* \
    #v(0.5em)
  ]
)

// Pondération : #points(2) donne « 2 points », #points("X") tant que ce n'est pas fixé


// Bloc de code avec numéros de ligne
#let code-numerote(body) = {
  show raw.line: it => {
    text(fill: gray)[#it.number]
    h(1em)
    it.body
  }
  body
}

// Code à gauche, questions à droite
#let deux-colonnes(gauche, droite) = grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  gauche, droite,
)

= Examen final papier (formatif)

- Quand vous avez fini, remettez la copie papier et commencez la partie pratique.

#table(
  columns: (2fr, 10fr),
  inset: 10pt,
  align: center,
  [Nom Prénom                     ], [              ],
)

== Firestore

Une application de rencontre a un modèle Firestore avec la structure suivante :
- utilisateurs/{uid} contient un document avec les données de l'utilisateur
- utilisateurs/{uid}/matchs/{uid-autre} contient un document dont l'ID est l'UID de la personne du match
- convos/{id} contient les conversations, chaque document contient les champs suivants :
    - `participants` qui contient les uid des participants
    - `messages` qui contient les messages échangés, plutôt privés

*1 point* Complétez la requête suivante pour qu'elle permette d'accéder aux `matchs` de l'utilisateur courant :
```dart
final uid = FirebaseAuth.instance.currentUser!.uid;

FirebaseFirestore.instance.collection(___________________________)

    .doc(___________________________)

    .collection(___________________________)

    .___________________________()
```

*1 point* Étant donné les règles d'accès suivantes, identifiez un problème (en indiquant les numéros de lignes) et expliquez ce qu'un utilisateur pourrait faire ou ne pas faire à cause de lui.
#code-numerote[
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /utilisateurs/{uid} {
      allow read, write: if request.auth.uid == uid;
    }
    match /convos/{convoId} {
      allow read: if request.auth.uid in resource.data.participants;
      allow write: if request.auth != null;
    }
  }
}
```
]

#answer-box(4cm)

#pagebreak()

== Questions à développement

*2 points* Dans une application qui reçoit des notifications de type `push`, comment s'assurer qu'un utilisateur va recevoir les notifications sur tous ses appareils ?
Détaillez ce que le code de l'application doit faire :
- on ne demande pas comment se fait l'envoi de la notification en tant que tel
- sur quelle action dans l'application cela se fait
- quelle partie de Firebase est impliquée (Firestore, Storage, FCM, Auth)
- vous pouvez répondre avec du texte et/ou un schéma

#answer-box(14.5cm)

