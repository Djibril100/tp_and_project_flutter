import 'package:flutter/material.dart';
import 'package:opendatamusic/domain/entities/artist.dart';
import 'package:opendatamusic/presentation/pages/artist_detail_page.dart';

class ArtistCard extends StatelessWidget {
  final Artist artist;

  const ArtistCard({super.key, required this.artist});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // ✅ Navigation vers la page des détails
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ArtistDetailPage(artist: artist),
          ),
        );
      },
      child: Card(
        elevation: 3,
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.all(12),

          // 🎭 **Icône ou image améliorée**
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(40),
            child: artist.imageUrl != null && artist.imageUrl!.isNotEmpty
                ? Image.network(
                    artist.imageUrl!,
                    width: 55,
                    height: 55,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return _defaultArtistIcon(); // ✅ Remplacement en cas d’erreur
                    },
                  )
                : _defaultArtistIcon(), // ✅ Icône si pas d’image
          ),

          // 📝 **Nom de l’artiste uniquement (PAS DE GENRE)**
          title: Text(
            artist.name,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),

          // ➡️ **Icône de navigation**
          trailing: const Icon(
            Icons.arrow_forward_ios,
            color: Colors.grey,
            size: 20,
          ),
        ),
      ),
    );
  }

  // 🎵 **Icône par défaut si l’image est invalide ou absente**
  Widget _defaultArtistIcon() {
    return Container(
      width: 55,
      height: 55,
      decoration: BoxDecoration(
        color: Colors.deepPurple[100],
        shape: BoxShape.circle,
      ),
      child: const Icon(
        Icons.music_note, // ✅ Icône musicale à la place de l'erreur
        color: Colors.deepPurple,
        size: 30,
      ),
    );
  }
}
