# depart_functions

Projet de départ Flutter (Android) avec Cloud Functions préconfigurées, sur
l'émulateur Firebase local. Aucun compte Firebase requis.

- `functions/src/index.ts` : la fonction `direBonjour` (TypeScript)
- `lib/ecran_principal.dart` : l'appel de la fonction et l'affichage du résultat
- `lib/main.dart` : le branchement sur l'émulateur

## Démarrer

1. Dans un terminal, à la racine du projet (Node.js 22 ou plus requis) :

   ```bash
   npm --prefix functions install
   firebase emulators:start
   ```

   L'installation compile aussi le TypeScript de `functions/src/` vers
   `functions/lib/`, le dossier que l'émulateur exécute.

2. Dans un autre terminal, avec un émulateur Android ouvert :

   ```bash
   flutter pub get
   flutter run
   ```

3. Appuyer sur « Appeler direBonjour » : l'écran affiche `Réponse : Bonjour Flutter !`.
   Le log de la fonction apparaît dans le terminal des émulateurs et dans l'onglet
   Logs de l'interface des émulateurs : <http://localhost:4000/logs>

| Service | Port |
|---|---|
| Interface des émulateurs | 4000 |
| Functions | 5001 |

L'émulateur ne recharge que le JavaScript compilé dans `functions/lib/`. Pour que
les modifications à `functions/src/index.ts` soient prises en compte sans le
redémarrer, laisser la compilation continue rouler dans un troisième terminal :

```bash
npm --prefix functions run build:watch
```

Les erreurs de compilation TypeScript apparaissent dans ce terminal : les corriger
avant de tester, car `tsc` produit quand même le JavaScript et l'émulateur le charge.

Tester la fonction sans l'application :

```bash
curl -X POST -H "Content-Type: application/json" -d '{"data":{"nom":"curl"}}' \
  http://localhost:5001/demo-functions/us-central1/direBonjour
```

Si les émulateurs d'un autre projet roulent déjà, les arrêter d'abord : le port 4000
de l'interface est partagé.

Sur un téléphone physique, remplacer `10.0.2.2` dans `lib/main.dart` par l'adresse IP
de l'ordinateur et ajouter `"host": "0.0.0.0"` à `functions` dans `firebase.json`.
