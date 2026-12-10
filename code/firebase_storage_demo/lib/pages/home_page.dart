import 'dart:io';
import 'dart:io' as io;

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ImagePicker _picker = ImagePicker();
  XFile? _selectedImage;
  String? _imageUrl; // URL de l'image stockée sur le serveur

  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image == null) return;

    setState(() {
      _selectedImage = image;
    });
  }

  Future<void> _sendImage() async {
    if (_selectedImage != null) {
      final Reference ref = FirebaseStorage.instance
          .ref()
          .child(
            "id_utilisateur",
          ) // Remplacer par l'id de l'utilisateur connecté
          .child(
            "photos_profile",
          ) // On pourrait avoir plusieurs "dossiers" par type d'image à stocker.
          .child(_selectedImage!.name); // Nom du fichier stocké

      // On attend la fin de l'envoi avant de demander l'URL.
      await ref.putFile(io.File(_selectedImage!.path));

      // URL qui permet de télécharger l'image depuis le serveur.
      final String url = await ref.getDownloadURL();

      setState(() {
        _imageUrl = url;
      });
    } else {
      const snackBar = SnackBar(
        content: Text("Vous devez d'abord sélectionner une image!"),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Firebase storage demo"),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: .center,
            children: [
              ElevatedButton(
                onPressed: () => _pickImage(),
                child: Text('Choisir une image'),
              ),
              SizedBox(height: 16),
              _image(),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => _sendImage(),
                child: Text("Envoyer l'image"),
              ),
              SizedBox(height: 16),
              _imageServeur(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _image() {
    if (_selectedImage != null) {
      return Image.file(
        File(_selectedImage!.path),
        width: 220,
        height: 220,
        fit: BoxFit.cover,
      );
    } else {
      return const Text(
        'Aucune image sélectionnée',
        style: TextStyle(fontSize: 16),
      );
    }
  }

  // Image téléchargée depuis le serveur avec son URL.
  Widget _imageServeur() {
    if (_imageUrl != null) {
      return Column(
        children: [
          const Text('Image sur le serveur', style: TextStyle(fontSize: 16)),
          SizedBox(height: 8),
          Image.network(_imageUrl!, width: 220, height: 220, fit: BoxFit.cover),
        ],
      );
    } else {
      return const Text('Aucune image envoyée', style: TextStyle(fontSize: 16));
    }
  }
}
