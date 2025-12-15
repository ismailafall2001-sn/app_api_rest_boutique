// TODO Implement this library.
import 'package:app_api_rest_boutique/pages/page_acceuil.dart';
import 'package:app_api_rest_boutique/pages/page_compteur.dart';
import 'package:flutter/material.dart';

// Classe pour centraliser les routes de l’application
abstract class Routeur {
  // Route initiale affichée au démarrage de l’application
  static const String routeInitiale = '/page-compteur';

  // Liste des routes disponibles et leurs pages correspondantes
  static final Map<String, WidgetBuilder> routes = {
    "/page-compteur": (context) => PageCompteur(),
    "/page-acceuil": (context) => PageAcceuil(),
  };
}
