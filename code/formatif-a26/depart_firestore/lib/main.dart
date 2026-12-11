import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';

import 'ecran_principal.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: optionsEmulateur);
  await connecterEmulateurs();
  runApp(const MyApp());
}

/// Branche l'application sur les émulateurs Firebase locaux (à lancer avec
/// `firebase emulators:start`).
/// 10.0.2.2 correspond à la machine hôte depuis un émulateur Android.
Future<void> connecterEmulateurs() async {
  const hote = '10.0.2.2';
  FirebaseFirestore.instance.useFirestoreEmulator(hote, 8080);
  await FirebaseStorage.instance.useStorageEmulator(hote, 9199);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Examen final',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const EcranPrincipal(),
    );
  }
}
