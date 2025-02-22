import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:opendatamusic/domain/entities/artist.dart';

class ArtistDetailPage extends StatelessWidget {
  final Artist artist;

  const ArtistDetailPage({super.key, required this.artist});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(artist.name),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 🎭 **Affichage de l'image de l'artiste avec fallback**
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: artist.imageUrl != null && artist.imageUrl!.isNotEmpty
                  ? Image.network(
                      artist.imageUrl!,
                      width: 250,
                      height: 250,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return _defaultArtistIcon();
                      },
                    )
                  : _defaultArtistIcon(),
            ),
            const SizedBox(height: 20),

            // 🎶 **Nom de l'artiste**
            Text(
              artist.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 20),

            // 🌍 **Informations sur l'artiste**
            if (artist.city != null && artist.city!.isNotEmpty)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.location_city, color: Colors.grey),
                  const SizedBox(width: 5),
                  Text(
                    artist.city!,
                    style: const TextStyle(fontSize: 16, color: Colors.black87),
                  ),
                ],
              ),

            const SizedBox(height: 20),

            // 🗺️ **Carte interactive Flutter Map**
            if (artist.latitude != null && artist.longitude != null)
              SizedBox(
                height: 250,
                child: FlutterMap(
                  options: MapOptions(
                    center: LatLng(artist.latitude!, artist.longitude!),
                    zoom: 12,
                  ),
                  children: [
                    TileLayer(
                      urlTemplate:
                          'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
                      subdomains: ['a', 'b', 'c'],
                    ),
                    MarkerLayer(
                      markers: [
                        Marker(
                          point: LatLng(artist.latitude!, artist.longitude!),
                          width: 40.0,
                          height: 40.0,
                          child: const Icon(
                            Icons.location_on,
                            color: Colors.red,
                            size: 40,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

            const SizedBox(height: 20),

            // 📅 **Historique des performances**
            if (artist.performanceHistory != null &&
                artist.performanceHistory!.isNotEmpty)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "📅 Historique des performances :",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  ...artist.performanceHistory!.map((performance) {
                    return ListTile(
                      leading:
                          const Icon(Icons.event, color: Colors.deepPurple),
                      title: Text(performance.date),
                      subtitle: Text(performance.location),
                    );
                  }).toList(),
                ],
              ),

            const SizedBox(height: 20),

            // 🔙 **Bouton retour**
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text("Retour"),
            ),
          ],
        ),
      ),
    );
  }

  // 🎵 **Icône par défaut si l’image est invalide ou absente**
  Widget _defaultArtistIcon() {
    return Container(
      width: 250,
      height: 250,
      decoration: BoxDecoration(
        color: Colors.deepPurple[100],
        borderRadius: BorderRadius.circular(15),
      ),
      child: const Icon(
        Icons.music_note,
        size: 100,
        color: Colors.deepPurple,
      ),
    );
  }
}
