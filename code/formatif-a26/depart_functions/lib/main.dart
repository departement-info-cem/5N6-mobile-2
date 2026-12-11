import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'ecran_principal.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: optionsEmulateur);
  connecterEmulateurs();
  runApp(const MyApp());
}

void connecterEmulateurs() {
  const hote = '10.0.2.2';
  FirebaseFunctions.instance.useFunctionsEmulator(hote, 5001);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cloud Functions',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const EcranPrincipal(),
    );
  }
}
