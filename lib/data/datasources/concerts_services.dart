import 'dart:convert';
import 'package:http/http.dart' as http;

class ConcertsService {
  final String apiUrl =
      "https://data.rennesmetropole.fr/api/explore/v2.1/catalog/datasets/artistes_concerts_transmusicales/records";

  // Récupérer les concerts d'un artiste donné
  Future<List<Map<String, dynamic>>> fetchArtistConcertLocations(
      String artistName) async {
    final url = Uri.parse("$apiUrl?where=nom_artiste%20=%20%22$artistName%22");

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        List records = data["results"] ?? [];

        // Extraire les données utiles
        return records
            .map((record) {
              if (record["coordonnees_geographiques"] != null) {
                return {
                  "lat": record["coordonnees_geographiques"]["lat"],
                  "lng": record["coordonnees_geographiques"]["lon"],
                  "city": record["nom_lieu"] ?? "Lieu inconnu",
                  "date": record["edition_festival"] ?? "Date inconnue",
                  "venueName": record["nom_lieu"] ?? "Lieu inconnu",
                };
              }
              return null;
            })
            .whereType<Map<String, dynamic>>()
            .toList();
      }
    } catch (e) {
      print("Erreur lors du chargement des concerts : $e");
    }

    return []; // Retourne une liste vide en cas d'erreur
  }
}
