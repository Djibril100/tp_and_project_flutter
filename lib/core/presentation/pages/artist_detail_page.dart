import 'package:flutter/material.dart';
import 'package:opendatamusic/core/domain/entities/artist.dart';
import 'package:url_launcher/url_launcher.dart';

class ArtistDetailPage extends StatelessWidget {
  final Artist artist;

  const ArtistDetailPage({super.key, required this.artist});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(artist.name)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(
                artist.imageUrl,
                height: 200,
                width: 200,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),
            Text("🎵 Genre: ${artist.genre}",
                style: const TextStyle(fontSize: 18)),
            Text("🌍 Ville: ${artist.city}",
                style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 16),
            const Text("📅 Historique des performances :",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ...artist.performanceHistory.map(
              (performance) => ListTile(
                leading: const Icon(Icons.event),
                title: Text(performance.date),
                subtitle: Text(performance.location),
              ),
            ),
            const SizedBox(height: 16),

            // Ajout des boutons Spotify et Deezer
            const Text("🎧 Écouter sur :",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                if (artist.spotifyUrl.isNotEmpty)
                  ElevatedButton.icon(
                    onPressed: () => _launchURL(artist.spotifyUrl),
                    icon: const Icon(Icons.music_note),
                    label: const Text("Spotify"),
                    style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  ),
                if (artist.deezerUrl.isNotEmpty)
                  ElevatedButton.icon(
                    onPressed: () => _launchURL(artist.deezerUrl),
                    icon: const Icon(Icons.audiotrack),
                    label: const Text("Deezer"),
                    style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  ),
              ],
            ),

            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Retour"),
            ),
          ],
        ),
      ),
    );
  }
}

// ✅ Correction de la fonction _launchURL
void _launchURL(String url) async {
  final Uri? uri = Uri.tryParse(url);
  if (uri != null && await canLaunchUrl(uri)) {
    await launchUrl(uri);
  } else {
    debugPrint('Impossible d\'ouvrir l\'URL : $url');
  }
}
