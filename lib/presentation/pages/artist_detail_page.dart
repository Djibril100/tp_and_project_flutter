import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:opendatamusic/data/datasources/concerts_services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:opendatamusic/data/datasources/firestore_service.dart';
import 'package:opendatamusic/data/datasources/spotify_service.dart';
import 'package:opendatamusic/domain/entities/artist.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class ArtistDetailPage extends StatefulWidget {
  final Artist artist;

  const ArtistDetailPage({super.key, required this.artist});

  @override
  State<ArtistDetailPage> createState() => _ArtistDetailPageState();
}

class _ArtistDetailPageState extends State<ArtistDetailPage> {
  final FirestoreService firestoreService = FirestoreService();
  final SpotifyService spotifyService = SpotifyService();
  final ConcertsService concertsService = ConcertsService();
  final TextEditingController _commentController = TextEditingController();
  double _rating = 3.0;

  Map<String, dynamic>? spotifyArtist;
  List<dynamic> artistAlbums = [];
  List<Map<String, dynamic>> artistConcerts = [];
  bool isLoadingSpotify = true;
  bool isLoadingConcerts = true;

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  // Récupérer les données de Spotify et des concerts
  Future<void> fetchData() async {
    await fetchSpotifyData();
    await fetchConcertsLocation();
  }

  // Récupérer les infos Spotify
  Future<void> fetchSpotifyData() async {
    try {
      final artistData = await spotifyService.searchArtist(widget.artist.name);
      if (artistData != null) {
        final albums = await spotifyService.getArtistAlbums(artistData["id"]);

        setState(() {
          spotifyArtist = artistData;
          artistAlbums = albums;
          isLoadingSpotify = false;
        });
      }
    } catch (e) {
      print("Erreur Spotify: $e");
      setState(() {
        isLoadingSpotify = false;
      });
    }
  }

  // Récupérer les concerts de l’artiste
  Future<void> fetchConcertsLocation() async {
    try {
      final locations = await concertsService
          .fetchArtistConcertLocations(widget.artist.id)
          .timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          return [];
        },
      );

      setState(() {
        artistConcerts = locations;
        isLoadingConcerts = false;
      });
    } catch (e) {
      print("Erreur Concerts: $e");
      setState(() {
        isLoadingConcerts = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.artist.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔹 Image de l’artiste
            if (!isLoadingSpotify &&
                spotifyArtist != null &&
                spotifyArtist!["images"].isNotEmpty)
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.network(
                    spotifyArtist!["images"][0]["url"],
                    width: 250,
                    height: 250,
                    fit: BoxFit.cover,
                  ),
                ),
              ),

            const SizedBox(height: 20),

            // 🎶 Nom et popularité
            Text(
              widget.artist.name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            if (spotifyArtist != null)
              Text(
                "Popularité : ${spotifyArtist!["popularity"]}/100",
                style: const TextStyle(fontSize: 16, color: Colors.grey),
              ),

            const SizedBox(height: 20),

            // Liste des albums Spotify
            if (!isLoadingSpotify && artistAlbums.isNotEmpty)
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

            //  Carte des concerts
            if (!isLoadingConcerts && artistConcerts.isNotEmpty)
              SizedBox(
                height: 300,
                child: FlutterMap(
                  options: MapOptions(
                    center: LatLng(
                        artistConcerts[0]["lat"], artistConcerts[0]["lng"]),
                    zoom: 5,
                  ),
                  children: [
                    TileLayer(
                      urlTemplate:
                          "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                      subdomains: ['a', 'b', 'c'],
                    ),
                    MarkerLayer(
                      markers: artistConcerts.map((concert) {
                        return Marker(
                          width: 40,
                          height: 40,
                          point: LatLng(concert["lat"], concert["lng"]),
                          child: const Icon(Icons.location_on,
                              color: Colors.red, size: 40),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),

            const SizedBox(height: 20),

            //  Système de notation
            Row(
              children: [
                const Text("Notez cet artiste : "),
                for (int i = 1; i <= 5; i++)
                  IconButton(
                    icon: Icon(
                      i <= _rating ? Icons.star : Icons.star_border,
                      color: Colors.amber,
                    ),
                    onPressed: () {
                      setState(() {
                        _rating = i.toDouble();
                      });
                    },
                  ),
              ],
            ),

//  Champ de commentaire
            TextField(
              controller: _commentController,
              decoration: const InputDecoration(
                labelText: "Laissez un commentaire...",
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),

            const SizedBox(height: 10),

//  Bouton d'ajout de commentaire
            ElevatedButton(
              onPressed: () async {
                if (_commentController.text.isNotEmpty) {
                  final user = FirebaseAuth.instance.currentUser;
                  if (user != null) {
                    await firestoreService.addReview(
                      widget.artist.id,
                      user.uid,
                      _commentController.text.trim(),
                      _rating,
                    );

                    _commentController
                        .clear(); // Réinitialise le champ après envoi
                    setState(
                        () {}); // Rafraîchit l'UI pour éviter la disparition du commentaire
                  }
                }
              },
              child: const Text("Publier"),
            ),

            const SizedBox(height: 20),

//  Liste des commentaires
            const Text("Commentaires :",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

            StreamBuilder<QuerySnapshot>(
              stream: firestoreService.getArtistReviews(widget.artist.id),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return const Text(
                    "Erreur de chargement des commentaires.",
                    style: TextStyle(color: Colors.red),
                  );
                }

                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      "Aucun commentaire disponible.",
                      style: TextStyle(color: Colors.grey),
                    ),
                  );
                }

                final reviews = snapshot.data!.docs;

                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: reviews.length,
                  itemBuilder: (context, index) {
                    final review =
                        reviews[index].data() as Map<String, dynamic>;
                    final rating = review["rating"];
                    final comment = review["comment"] ?? "Aucun commentaire.";

                    return Card(
                      elevation: 3,
                      margin: const EdgeInsets.symmetric(vertical: 5),
                      child: ListTile(
                        leading: const Icon(Icons.person,
                            color: Colors.blue, size: 30), // Icône utilisateur
                        title: Text(comment),
                        subtitle: Row(
                          children: [
                            const Text("Note : "),
                            for (int i = 1; i <= 5; i++)
                              Icon(
                                i <= rating ? Icons.star : Icons.star_border,
                                color: Colors.amber,
                                size: 18,
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
