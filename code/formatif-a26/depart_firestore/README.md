# depart_final

Projet de départ de l'examen final A26 (formatif et sommatif) : Flutter (Android),
Firestore et Storage, sur émulateurs Firebase locaux. Aucun compte Firebase requis.

## Démarrer

1. Dans un terminal, à la racine du projet (Java 21 ou plus requis) :

   ```bash
   firebase emulators:start
   ```

2. Dans un autre terminal, avec un émulateur Android ouvert :

   ```bash
   flutter pub get
   flutter run
   ```

3. Appuyer sur « Tester Firestore » et « Tester Storage », puis vérifier les données
   dans l'interface des émulateurs : <http://localhost:4000>

| Service | Port |
|---|---|
| Interface des émulateurs | 4000 |
| Firestore | 8080 |
| Storage | 9199 |

Les données sont perdues à l'arrêt des émulateurs. Pour les conserver :

```bash
firebase emulators:start --import=donnees --export-on-exit=donnees
```

Sur un téléphone physique, remplacer `10.0.2.2` dans `lib/main.dart` par l'adresse IP
de l'ordinateur et ajouter `"host": "0.0.0.0"` à `firestore` et `storage` dans `firebase.json`.
