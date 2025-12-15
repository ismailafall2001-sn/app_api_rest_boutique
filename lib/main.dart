// Import de la page principale affichée au lancement de l’application
import 'package:app_api_rest_boutique/pages/page_acceuil.dart';

// Import des constantes globales de l’application (nom, clés, etc.)
import 'package:app_api_rest_boutique/utils/app_constants.dart';

// Import du routeur centralisé pour la navigation entre les écrans
import 'package:app_api_rest_boutique/utils/routeur.dart';

// Import des thèmes personnalisés (clair et sombre)
import 'package:app_api_rest_boutique/utils/theme_perso.dart';

// Import du framework Flutter pour les widgets Material Design
import 'package:flutter/material.dart';

void main() {
  // Fonction principale : point de départ de l’application Flutter
  // Elle initialise et lance l’interface utilisateur
  runApp(const MonAppli());
}

// Widget racine de l’application
// Il définit la configuration globale : thème, routes et navigation
class MonAppli extends StatelessWidget {
  // Constructeur du widget, la clé permet l’identification dans l’arbre des widgets
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp encapsule toute l’application Flutter
    return MaterialApp(
      // Nom officiel de l’application utilisé par le système
      title: AppConstants.nomDeApplication,

      // Désactivation du bandeau "DEBUG" en mode développement
      debugShowCheckedModeBanner: false,

      // Sélection automatique du thème selon les paramètres du système
      themeMode: ThemeMode.system,

      // Définition du thème clair personnalisé
      theme: ThemePerso.modeclair,

      // Définition du thème sombre personnalisé
      darkTheme: ThemePerso.modesombre,

      // Route affichée au démarrage de l’application
      initialRoute: Routeur.routeInitiale,

      // Gestion des routes inexistantes ou incorrectes
      onUnknownRoute: (settings) =>
          MaterialPageRoute(builder: (context) => PageAcceuil()),

      // Table de routage centralisée pour la navigation nommée
      routes: Routeur.routes,
    );
  }
}
