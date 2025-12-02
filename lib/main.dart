// Importe le package de base de Flutter.
import 'package:flutter/material.dart';
// Importe l'écran de profil, qui sera notre nouvelle page de démarrage.
import 'ecrans/ecran_profil.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RespirIA',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      // Définit l'écran de profil comme étant la page d'accueil de l'application.
      home: const EcranProfil(),
    );
  }
}
