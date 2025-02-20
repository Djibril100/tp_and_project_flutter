import 'package:flutter/material.dart';
import 'package:opendatamusic/core/domain/entities/artist.dart';
import 'package:opendatamusic/core/presentation/pages/artist_detail_page.dart';

class ArtistCard extends StatelessWidget {
  final Artist artist;

  const ArtistCard({super.key, required this.artist});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: ListTile(
        leading: Image.network(
          artist.imageUrl,
          width: 50,
          height: 50,
          fit: BoxFit.cover,
        ),
        title: Text(
          artist.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(artist.genre ?? "Genre inconnu"),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => ArtistDetailPage(artist: artist)),
          );
        },
      ),
    );
  }
}
