import 'dart:convert';
import 'package:http/http.dart' as http;

class SpotifyService {
  final String clientId = "a674a3222815493c98320b4bc0f05244";
  final String clientSecret = "63368b1d77654cfc9a5773cac739b9dd";
  String? accessToken;

  // 🔹 Récupérer un token d'accès Spotify
  Future<void> getAccessToken() async {
    final response = await http.post(
      Uri.parse("https://accounts.spotify.com/api/token"),
      headers: {
        "Content-Type": "application/x-www-form-urlencoded",
      },
      body: {
        "grant_type": "client_credentials",
        "client_id": clientId,
        "client_secret": clientSecret,
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      accessToken = data["access_token"];
    } else {
      throw Exception("Impossible d'obtenir le token d'accès Spotify.");
    }
  }

  // 🔹 Rechercher un artiste par son nom
  Future<Map<String, dynamic>?> searchArtist(String artistName) async {
    if (accessToken == null) {
      await getAccessToken(); // Récupérer le token si pas encore défini
    }

    final response = await http.get(
      Uri.parse("https://api.spotify.com/v1/search?q=$artistName&type=artist"),
      headers: {
        "Authorization": "Bearer $accessToken",
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data["artists"]["items"].isNotEmpty
          ? data["artists"]["items"][0]
          : null;
    } else {
      throw Exception("Erreur lors de la récupération de l'artiste.");
    }
  }

  // 🔹 Récupérer les albums d'un artiste Spotify
  Future<List<dynamic>> getArtistAlbums(String artistId) async {
    final response = await http.get(
      Uri.parse("https://api.spotify.com/v1/artists/$artistId/albums"),
      headers: {
        "Authorization": "Bearer $accessToken",
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data["items"];
    } else {
      throw Exception("Erreur lors de la récupération des albums.");
    }
  }
}
