import 'package:flutter/material.dart';

// Classe abstraite servant à centraliser les thèmes de l’application
// Elle ne sera jamais instanciée directement
abstract class ThemePerso {
  // Thème clair de l’application
  static final modeclair = ThemeData(
    // Définition du schéma de couleurs à partir d’une couleur de base
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.white, // Couleur de base pour générer le thème
      primary: Colors.deepPurple, // Couleur principale
      secondary: Colors.pink.shade800, // Couleur secondaire
      tertiary: Colors.amber, // Couleur tertiaire (accent)
      error: Colors.red, // Couleur utilisée pour les erreurs
    ),

    // Activation de Material Design 3
    useMaterial3: true,

    // Thème spécifique à l’AppBar
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.green, // Couleur de fond de l’AppBar
      foregroundColor: Colors.white, // Couleur du texte et des icônes
      centerTitle: true, // Centrage du titre
    ),

    // Définition des styles de texte pour le thème clair
    textTheme: TextTheme(
      // Style pour les grands titres
      titleLarge: TextStyle(
        color: Colors.black,
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),

      // Style pour les titres moyens
      titleMedium: TextStyle(
        color: Colors.black,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),

      // Style pour les petits titres
      titleSmall: TextStyle(
        color: Colors.black,
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),

      // Style pour les très grands titres
      headlineLarge: TextStyle(
        color: Colors.black,
        fontSize: 26,
        fontWeight: FontWeight.bold,
      ),

      // Style pour les titres importants
      headlineMedium: TextStyle(
        color: Colors.black,
        fontSize: 22,
        fontWeight: FontWeight.bold,
      ),

      // Style pour les titres secondaires
      headlineSmall: TextStyle(
        color: Colors.black,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),

      // Style pour le texte principal
      bodyLarge: TextStyle(
        color: Colors.black,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),

      // Style pour le texte normal
      bodyMedium: TextStyle(
        color: Colors.black,
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),

      // Style pour le texte secondaire
      bodySmall: TextStyle(
        color: Colors.black,
        fontSize: 14,
        fontWeight: FontWeight.bold,
      ),
    ),
  );

  // Thème sombre de l’application
  static final modesombre = ThemeData(
    // Schéma de couleurs pour le mode sombre
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.grey.shade900, // Couleur de base sombre
      primary: Colors.pink, // Couleur principale
      secondary: Colors.pink.shade800, // Couleur secondaire
      tertiary: Colors.amber, // Couleur tertiaire
      error: Colors.red, // Couleur d’erreur
    ),

    // Activation de Material Design 3
    useMaterial3: true,

    // Thème de l’AppBar pour le mode sombre
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.green,
      foregroundColor: Colors.white,
      centerTitle: true,
    ),

    // Styles de texte pour le thème sombre
    textTheme: TextTheme(
      titleLarge: TextStyle(
        color: Colors.white,
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),

      titleMedium: TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),

      titleSmall: TextStyle(
        color: Colors.white,
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),

      headlineLarge: TextStyle(
        color: Colors.white,
        fontSize: 26,
        fontWeight: FontWeight.bold,
      ),

      headlineMedium: TextStyle(
        color: Colors.white,
        fontSize: 22,
        fontWeight: FontWeight.bold,
      ),

      headlineSmall: TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),

      bodyLarge: TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),

      bodyMedium: TextStyle(
        color: Colors.white,
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),

      bodySmall: TextStyle(
        color: Colors.white,
        fontSize: 14,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}
