import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';

class EcranPrincipal extends StatefulWidget {
  const EcranPrincipal({super.key});

  @override
  State<EcranPrincipal> createState() => _EcranPrincipalState();
}

class _EcranPrincipalState extends State<EcranPrincipal> {
  String _message = 'Aucun test effectué.';

  // Les deux méthodes suivantes servent seulement à vérifier que les
  // émulateurs répondent. À remplacer par ce qui est demandé dans l'énoncé.

  Future<void> _testerFirestore() async {
    await _tester('Firestore', () async {
      final doc = await FirebaseFirestore.instance.collection('trash').add({
        'heure': DateTime.now().toIso8601String(),
      });
      return 'document ${doc.path}';
    });
  }

  Future<void> _testerStorage() async {
    await _tester('Storage', () async {
      final nom = DateTime.now().millisecondsSinceEpoch;
      final ref = FirebaseStorage.instance.ref('trash/$nom.txt');
      await ref.putString('Bonjour Storage');
      return 'fichier ${ref.fullPath}';
    });
  }

  Future<void> _tester(String service, Future<String> Function() test) async {
    _afficher('$service : en cours...');
    try {
      // Sans émulateur, Firebase réessaie en silence : on limite l'attente.
      final resultat = await test().timeout(const Duration(seconds: 10));
      _afficher('$service OK : $resultat');
    } catch (e) {
      _afficher('$service ERREUR (les émulateurs sont-ils démarrés ?) : $e');
    }
  }

  void _afficher(String message) {
    if (!mounted) return;
    setState(() {
      _message = message;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Examen final'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(
              onPressed: _testerFirestore,
              child: const Text('Tester Firestore'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _testerStorage,
              child: const Text('Tester Storage'),
            ),
            const SizedBox(height: 16),
            Text(_message),
          ],
        ),
      ),
    );
  }
}
