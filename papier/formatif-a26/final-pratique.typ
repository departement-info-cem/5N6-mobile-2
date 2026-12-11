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
#let points(n) = {
  let pluriel = if n == 1 or n == 0.5 { "" } else { "s" }
  [*#n point#pluriel*]
}

// Image à gauche, consignes à droite
#let image-consignes(gauche, droite) = table(
  columns: (1fr, 1fr),
  inset: 10pt,
  align: left,
  gauche, droite,
)

= Examen final pratique (formatif)

#table(
  columns: (2fr, 10fr),
  inset: 10pt,
  align: center,
  [Nom Prénom                     ], [              ],
)

== Synthèse : Interface graphique, Firestore et Storage

- Le projet de départ `depart_firestore` est fourni.
- installer Android 34 : `sdkmanager "platforms;android-34" "build-tools;34.0.0"`
- démarrer les émulateurs : `firebase emulators:start`
- La console des émulateurs est disponible à #link("http://127.0.0.1:4000/")[http://127.0.0.1:4000/].

#image-consignes[
  #align(center)[
    #image("./ecran-fr.png", height: 9.5cm, alt: "Téléphone en français")
  ]
][
  #align(center)[
    #image("./ecran-en.png", height: 9.5cm, alt: "Téléphone en anglais, tiroir ouvert après le choix d'une image")
  ]
]

L'application doit avoir les éléments suivants :
- *1 point* le floating action button se trouve en bas à droite, son texte est un `+`
- *1 point* ce bouton permet de choisir une image et de la sauver dans un fichier à la racine du bucket, nommé `nom-prenom` (remplacez par vos nom et prénom).
- *1 point* l'image choisie apparaît dans le tiroir de navigation
- *1 point* un champ texte pour entrer un nombre entier, un bouton qui permet de créer un document dans la collection `nombres` de Firestore avec le champ `valeur` contenant le nombre entré
- *2 points* la mise en page correspond aux images fournies

#pagebreak()

== Cloud Functions

Le projet de départ `depart_functions` est fourni.

=== Rappel : installer Android 34

`sdkmanager "platforms;android-34" "build-tools;34.0.0"`

=== Rappel : fermez les émulateurs de l'exercice précédent

=== Rappel : démarrer le compilateur des Cloud Functions

Dans le dossier `functions` : `npm install`, puis `npm run build:watch`

=== Rappel : démarrer les émulateurs

`firebase emulators:start`

La console des émulateurs est disponible à #link("http://127.0.0.1:4000/")[http://127.0.0.1:4000/].


*2 points* Mettez en place une fonction cloud qui prend un entier en entrée et retourne le double de cet entier.
- Vous devez rendre le projet incluant le code de la fonction.
- La fonction doit également afficher un log avec la valeur fournie et la valeur calculée.

*1 point* Mettez en place une application Flutter simple qui :
- appelle la fonction précédente avec votre matricule et affiche le résultat de l'appel dans le format de votre choix (mais dans l'interface visible par l'utilisateur).

Vous devez remettre un projet complet avec :
- le projet flutter
- le dossier de la Cloud function
- le tout fonctionnel en démarrant les émulateurs avec `firebase emulators:start`
- une pénalité d'un point pourra être appliquée si la configuration de l'émulateur doit être modifiée

== Remise

- Si vous travaillez sur le bureau, les outils du prof collectent automatiquement votre remise.
- N'éteignez pas la machine.
- Venez en avant vérifier que tout est beau.

