// Importe les packages et les fichiers nécessaires.
import 'package:flutter/material.dart';
import '../ecrans/ecran_alertes_predictions.dart';
import '../ecrans/ecran_historique_crises.dart';
import '../ecrans/ecran_profil.dart';

// Un widget réutilisable pour notre barre de navigation.
class BarreNavigation extends StatelessWidget {
  // `currentIndex` nous indique quel onglet doit être mis en surbrillance.
  final int currentIndex;

  const BarreNavigation({super.key, required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex, // Met en surbrillance l'icône de la page actuelle.
      onTap: (index) {
        // Ne fait rien si on clique sur l'onglet déjà actif.
        if (index == currentIndex) return;

        // Navigue vers la nouvelle page en fonction de l'index cliqué.
        switch (index) {
          case 0: // Accueil
            // Navigator.pushReplacementNamed(context, '/accueil'); // A faire plus tard
            break;
          case 1: // Environnement
            // Navigator.pushReplacementNamed(context, '/environnement'); // A faire plus tard
            break;
          case 2: // Crises
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const EcranHistoriqueCrises()),
            );
            break;
          case 3: // Alertes
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const EcranAlertesPredictions()),
            );
            break;
          case 4: // Profil
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const EcranProfil()),
            );
            break;
        }
      },
      selectedItemColor: Colors.blue[800],
      unselectedItemColor: Colors.grey,
      showUnselectedLabels: true,
      type: BottomNavigationBarType.fixed,
      items: const <BottomNavigationBarItem>[
        BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Accueil'),
        BottomNavigationBarItem(icon: Icon(Icons.air_outlined), label: 'Environnement'),
        BottomNavigationBarItem(icon: Icon(Icons.show_chart_outlined), label: 'Crises'),
        BottomNavigationBarItem(icon: Icon(Icons.error_outline), label: 'Alertes'),
        BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profil'),
      ],
    );
  }
}
