import 'dart:convert';

import 'package:opendatamusic/core/data/Models/artist_model.dart';
import 'package:http/http.dart' as http;

abstract class ArtistRemoteDataSource {
  Future<List<ArtistModel>> getArtists();
}

class ArtistRemoteDataSourceImpl implements ArtistRemoteDataSource {
  final String apiUrl =
      "https://data.rennesmetropole.fr/api/explore/v2.1/catalog/datasets/artistes_concerts_transmusicales/records?limit=100";

  @override
  Future<List<ArtistModel>> getArtists() async {
    try {
      print("📡 Envoi de la requête API...");
      final response = await http.get(Uri.parse(apiUrl));

      print("🔍 Statut de l'API : ${response.statusCode}");
      print("🔍 Réponse brute : ${response.body}");

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);

        // Ajout de logs pour inspecter les résultats
        print("🔍 JSON Décodé : $jsonData");

        if (jsonData["results"] == null) {
          throw Exception("Aucun artiste trouvé.");
        }

        final List<dynamic> data = jsonData["results"];
        return data.map((json) => ArtistModel.fromJson(json)).toList();
      } else {
        throw Exception("Erreur serveur : ${response.statusCode}");
      }
    } catch (e) {
      print("❌ Erreur lors de la récupération des artistes : $e");
      throw Exception("Erreur de récupération des artistes");
    }
  }
}
