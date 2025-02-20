class Artist {
  final String id;
  final String name;
  final String genre;
  final String city;
  final String imageUrl;
  final double latitude;
  final double longitude;
  final List<Performance> performanceHistory;
  final String spotifyUrl;
  final String deezerUrl;

  const Artist({
    required this.id,
    required this.name,
    required this.genre,
    required this.city,
    required this.imageUrl,
    required this.latitude,
    required this.longitude,
    required this.performanceHistory,
    required this.spotifyUrl,
    required this.deezerUrl,
  });
}

class Performance {
  final String date;
  final String location;

  const Performance({required this.date, required this.location});
}
