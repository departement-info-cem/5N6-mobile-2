import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;

/// ATTENTION : fausse configuration Firebase, pour les émulateurs locaux.
///
/// Le préfixe `demo-` du projet indique à Firebase qu'il n'existe pas en
/// ligne : aucun compte, aucun `firebase login` n'est nécessaire.
/// `projectId` doit correspondre au projet de `.firebaserc`.
const FirebaseOptions optionsEmulateur = FirebaseOptions(
  // Format imposé par le SDK Android (39 caractères débutant par « AIza »).
  apiKey: 'AIzaFausseCleEmulateurSeulement00000000',
  appId: '1:000000000000:android:0000000000000000000000',
  messagingSenderId: '000000000000',
  projectId: 'demo-functions',
);
