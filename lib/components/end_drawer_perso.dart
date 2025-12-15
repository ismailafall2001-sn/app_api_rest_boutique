// Import du framework Flutter pour utiliser les widgets Material Design
import 'package:flutter/material.dart';

// Widget avec état, utilisé ici pour permettre une évolution future du menu
// (ex : affichage dynamique, gestion de connexion, notifications, etc.)
class EndDrawerPerso extends StatefulWidget {
  // Constructeur du widget avec une clé optionnelle
  const EndDrawerPerso({super.key});

  @override
  // Association du widget à son état
  State<EndDrawerPerso> createState() => _EndDrawerPersoState();
}

// Classe représentant l’état du drawer personnalisé
class _EndDrawerPersoState extends State<EndDrawerPerso> {
  @override
  Widget build(BuildContext context) {
    // Drawer : menu latéral affiché depuis le côté droit de l’écran
    return Drawer(
      child: ListView(
        // ListView permet un défilement vertical si le contenu dépasse l’écran
        children: [
          // En-tête du menu avec une hauteur fixe
          SizedBox(
            height: 120,
            child: DrawerHeader(
              // Style visuel du header (couleur issue du thème actif)
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
              ),

              // Contenu du header
              child: Text("Menu"),
            ),
          ),

          // Option du menu : Accueil
          ListTile(
            leading: Icon(Icons.home),
            tileColor: Theme.of(context).colorScheme.tertiary,
            title: Text("Accueil"),
            onTap: () {
              // Navigation vers la page d’accueil
              // Toutes les pages précédentes sont supprimées de la pile
              Navigator.pushNamedAndRemoveUntil(
                context,
                "/page-acceuil",
                (predicate) => false,
              );
            },
          ),

          // Séparateur visuel entre les éléments du menu
          Divider(color: Theme.of(context).colorScheme.tertiary, thickness: 2),

          // Option du menu : Compteur
          ListTile(
            leading: Icon(Icons.countertops),
            tileColor: Theme.of(context).colorScheme.tertiary,
            title: Text("Compteur"),
            onTap: () {
              // Redirection vers la page compteur
              Navigator.pushNamedAndRemoveUntil(
                context,
                "/page-compteur",
                (predicate) => false,
              );
            },
          ),

          // Séparateur
          Divider(color: Theme.of(context).colorScheme.tertiary, thickness: 2),

          // Option du menu : Détails du profil utilisateur
          ListTile(
            leading: Icon(Icons.person),
            tileColor: Theme.of(context).colorScheme.tertiary,
            title: Text("Détails profil"),
            onTap: () {
              // Navigation vers la page de détails du profil
              Navigator.pushNamedAndRemoveUntil(
                context,
                "/page-details-profil",
                (predicate) => false,
              );
            },
          ),

          // Séparateur
          Divider(color: Theme.of(context).colorScheme.tertiary, thickness: 2),

          // Option du menu : Boutique
          ListTile(
            leading: Icon(Icons.shop),
            tileColor: Theme.of(context).colorScheme.tertiary,
            title: Text("Boutique"),
            onTap: () {
              // Navigation vers la page boutique
              Navigator.pushNamedAndRemoveUntil(
                context,
                "/page-boutique",
                (predicate) => false,
              );
            },
          ),

          // Dernier séparateur pour une meilleure lisibilité
          Divider(color: Theme.of(context).colorScheme.tertiary, thickness: 2),
        ],
      ),
    );
  }
}
