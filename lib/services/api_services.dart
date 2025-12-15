import 'dart:convert';
// Pour convertir des données JSON en objets Dart

// ignore: depend_on_referenced_packages
import 'package:http/http.dart' as http;
// Pour effectuer des requêtes HTTP (GET, POST, etc.)

// Classe pour gérer les appels à l’API
class ApiServices {
  // Instance unique (Singleton)
  static final ApiServices _singleton = ApiServices._internal();

  // Constructeur privé pour empêcher la création d’autres instances
  ApiServices._internal();

  // Retourne toujours la même instance
  factory ApiServices() => _singleton;

  // Méthode pour récupérer des données depuis une URL
  Future<dynamic> getData(String url) async {
    try {
      final response = await http.get(Uri.parse(url)); // Requête GET

      if (response.statusCode == 200) {
        return jsonDecode(response.body); // Convertit JSON en objet Dart
      } else {
        // Lève une erreur si la requête échoue
        throw ("Erreur de chargement : code ${response.statusCode}, "
            "raison : ${response.reasonPhrase}");
      }
    } catch (e, stackTrace) {
      // Affiche l’erreur et la trace pour le debug
      print("$e ---- $stackTrace");
    }
  }
}
