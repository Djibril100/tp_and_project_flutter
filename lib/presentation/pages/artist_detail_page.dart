import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:opendatamusic/data/datasources/spotify_service.dart';
import 'package:opendatamusic/domain/entities/artist.dart';

class ArtistDetailPage extends StatefulWidget {
  final Artist artist;

  const ArtistDetailPage({super.key, required this.artist});

  @override
  State<ArtistDetailPage> createState() => _ArtistDetailPageState();
}

class _ArtistDetailPageState extends State<ArtistDetailPage> {
  final SpotifyService spotifyService = SpotifyService();
  Map<String, dynamic>? spotifyArtist;
  List<dynamic> artistAlbums = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchSpotifyData();
  }

  // 🔹 Récupérer les infos Spotify de l’artiste
  Future<void> fetchSpotifyData() async {
    try {
      final artistData = await spotifyService.searchArtist(widget.artist.name);
      if (artistData != null) {
        final albums = await spotifyService.getArtistAlbums(artistData["id"]);

        setState(() {
          spotifyArtist = artistData;
          artistAlbums = albums;
          isLoading = false;
        });
      }
    } catch (e) {
      print("Erreur Spotify: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.artist.name),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 🔄 Indicateur de chargement
            if (isLoading) const CircularProgressIndicator(),

            // 🎭 Image Spotify si disponible
            if (!isLoading &&
                spotifyArtist != null &&
                spotifyArtist!["images"].isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.network(
                  spotifyArtist!["images"][0]["url"],
                  width: 250,
                  height: 250,
                  fit: BoxFit.cover,
                ),
              ),
            const SizedBox(height: 20),

            // 🎶 Nom et popularité de l’artiste
            Text(
              widget.artist.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            if (spotifyArtist != null)
              Text(
                "Popularité : ${spotifyArtist!["popularity"]}/100",
                style: const TextStyle(fontSize: 16, color: Colors.grey),
              ),

            const SizedBox(height: 20),

            // 📀 Liste des albums Spotify
            if (!isLoading && artistAlbums.isNotEmpty)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "📀 Albums Spotify :",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  ...artistAlbums.map((album) {
                    return ListTile(
                      leading: album["images"].isNotEmpty
                          ? Image.network(album["images"][0]["url"],
                              width: 50, height: 50)
                          : const Icon(Icons.album,
                              size: 50, color: Colors.grey),
                      title: Text(album["name"]),
                      subtitle: Text(
                          "Sorti en : ${album["release_date"].split('-')[0]}"),
                      trailing: IconButton(
                        icon: const Icon(Icons.play_circle_fill,
                            color: Colors.green),
                        onPressed: () {
                          final url = album["external_urls"]["spotify"];
                          if (url != null) {
                            launchUrl(Uri.parse(url));
                          }
                        },
                      ),
                    );
                  }).toList(),
                ],
              ),

            const SizedBox(height: 20),

            // 🔙 Retour
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
              ),
              child: const Text("Retour"),
            ),
          ],
        ),
      ),
    );
  }
}
