import 'package:app_api_rest_boutique/components/end_drawer_perso.dart';
// Menu latéral personnalisé

import 'package:flutter/material.dart';
// Widgets Material de Flutter

// Page compteur avec état (StatefulWidget)
class PageCompteur extends StatefulWidget {
  const PageCompteur({super.key});

  @override
  State<PageCompteur> createState() => _PageCompteurState();
}

// État de la page compteur
class _PageCompteurState extends State<PageCompteur> {
  // Valeur du compteur
  int _compteur = 0;

  @override
  Widget build(BuildContext context) {
    print("Construction de la page compteur");

    return Scaffold(
      // Menu latéral à droite
      endDrawer: EndDrawerPerso(),

      // Barre de navigation en haut
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        foregroundColor: Theme.of(context).appBarTheme.foregroundColor,
        title: Text("Page Compteur"),
        centerTitle: Theme.of(context).appBarTheme.centerTitle,
      ),

      // Corps de la page
      body: Center(
        child: SafeArea(
          bottom: true,
          child: Container(
            margin: EdgeInsets.all(10),
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              border: Border.all(
                color: Theme.of(context).colorScheme.primary,
                width: 3,
              ),
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.max,
              children: [
                Text("Valeur :", style: Theme.of(context).textTheme.titleLarge),
                Text(
                  "$_compteur",
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                Text(
                  "Cliquer sur le bouton en bas pour incrémenter",
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ),
      ),

      // Bouton pour incrémenter le compteur
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            _compteur++;
          });
          print("La valeur de compteur est : $_compteur");
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
