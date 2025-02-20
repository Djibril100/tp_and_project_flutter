import 'package:opendatamusic/core/domain/entities/artist.dart';

class ArtistModel extends Artist {
  const ArtistModel(
      {required super.id,
      required super.name,
      required super.genre,
      required super.city,
      required super.imageUrl,
      required super.latitude,
      required super.longitude,
      required super.performanceHistory,
      required super.deezerUrl,
      required super.spotifyUrl});

  //final List<Performance> performanceHistory;

  // 🔍 Factory pour créer un `ArtistModel` à partir d'un JSON
  factory ArtistModel.fromJson(Map<String, dynamic> json) {
    List<Performance> performances = [];
    if (json['1ere_date'] != null && json['1ere_salle'] != null) {
      performances.add(Performance(
        date: json['1ere_date'] ?? 'Date inconnue',
        location: json['1ere_salle'] ?? 'Lieu inconnu',
      ));
    }

    return ArtistModel(
      id: json['id']?.toString() ?? '0',
      name: json['artistes'] ?? 'Artiste inconnu',
      genre: json['nom_spectacle_ou_soiree'] ?? 'Genre inconnu',
      city: json['origines_ville_1'] ?? 'Ville non spécifiée',
      imageUrl: json['image'] ?? 'https://via.placeholder.com/150',
      latitude: json['geo_shape']?['coordinates'][1] ?? 0.0,
      longitude: json['geo_shape']?['coordinates'][0] ?? 0.0,
      performanceHistory: performances, // ✅ Ajout de l'historique
      spotifyUrl: json['spotify_url'] ?? '',
      deezerUrl: json['deezer_url'] ?? '',
    );
  }
}
