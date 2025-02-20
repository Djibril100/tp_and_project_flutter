import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:opendatamusic/core/domain/entities/artist.dart';

class ArtistsMapPage extends StatelessWidget {
  final List<Artist> artists; // Liste des artistes avec leurs coordonnées

  const ArtistsMapPage({super.key, required this.artists});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Carte des Artistes")),
      body: FlutterMap(
        options: MapOptions(
          center: LatLng(48.1173, -1.6778), // 📍 Centre de Rennes
          zoom: 12.0, // Zoom initial
        ),
        children: [
          // 🗺️ Fond de carte OpenStreetMap
          TileLayer(
            urlTemplate: 'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
            subdomains: ['a', 'b', 'c'],
          ),
          // 📍 Marqueurs des artistes
          MarkerLayer(
            markers: artists
                .where((artist) =>
                    artist.latitude != null && artist.longitude != null)
                .map(
                  (artist) => Marker(
                    width: 40.0,
                    height: 40.0,
                    point: LatLng(artist.latitude!, artist.longitude!),
                    child: GestureDetector(
                      onTap: () {
                        _showArtistInfo(context, artist);
                      },
                      child: const Icon(
                        Icons.location_on,
                        color: Colors.red,
                        size: 35,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }

  // 🎤 Affiche une boîte de dialogue avec les détails de l’artiste
  void _showArtistInfo(BuildContext context, Artist artist) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(artist.name),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Genre : ${artist.genre ?? 'Inconnu'}"),
              Text("Ville : ${artist.city ?? 'Non spécifiée'}"),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Fermer"),
            ),
          ],
        );
      },
    );
  }
}
