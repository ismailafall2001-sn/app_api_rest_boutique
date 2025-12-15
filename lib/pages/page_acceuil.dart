import 'dart:convert';
// Pour convertir des données JSON en objets Dart

import 'package:app_api_rest_boutique/components/end_drawer_perso.dart';
// Menu latéral personnalisé

import 'package:app_api_rest_boutique/services/api_services.dart';
// Service pour appeler l’API

import 'package:flutter/material.dart';
// Widgets Material de Flutter

// Page d’accueil avec état
class PageAcceuil extends StatefulWidget {
  const PageAcceuil({super.key});

  @override
  State<PageAcceuil> createState() => _PageAcceuilState();
}

// État de la page d’accueil
class _PageAcceuilState extends State<PageAcceuil> {
  // Liste des utilisateurs récupérés depuis l’API
  List<Map<String, dynamic>> data = [];

  // Indique si les données sont en cours de chargement
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();

    // Création du service API
    ApiServices apiServices = ApiServices();

    // Début du chargement
    _isLoading = true;

    // Appel à l’API pour récupérer les utilisateurs
    apiServices.getData("https://jsonplaceholder.typicode.com/users").then((
      result,
    ) {
      print(jsonEncode(result)); // Affiche les données pour debug

      setState(() {
        _isLoading = false; // Fin du chargement
        data = List<Map<String, dynamic>>.from(result); // Stocke les données
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Menu latéral à droite
      endDrawer: EndDrawerPerso(),

      // Barre de navigation
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        foregroundColor: Theme.of(context).appBarTheme.foregroundColor,
        title: Text("Page Acceuil"),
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
              borderRadius: BorderRadius.circular(10),
            ),

            // Affichage selon l’état
            child: _isLoading
                ? CircularProgressIndicator() // Affiche le chargement
                : ((data.isNotEmpty)
                      ? ListView.separated(
                          // Affiche la liste si elle n’est pas vide
                          itemBuilder: (context, index) {
                            return ListTile(
                              leading: CircleAvatar(
                                backgroundImage: NetworkImage(
                                  "https://i.pravatar.cc/150?img=${data[index]["id"]}",
                                ),
                                radius: 60,
                              ),
                              title: Text(data[index]["name"]),
                              subtitle: Text(data[index]["email"]),
                            );
                          },
                          separatorBuilder: (context, index) => Divider(
                            color: Theme.of(context).colorScheme.tertiary,
                            thickness: 4,
                          ),
                          itemCount: data.length,
                        )
                      : Text(
                          // Message si la liste est vide
                          "Liste vide !",
                          style: Theme.of(context).textTheme.headlineMedium,
                        )),
          ),
        ),
      ),
    );
  }
}
