import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:opendatamusic/presentation/blocs/artist_bloc.dart';
import 'package:opendatamusic/presentation/blocs/artist_state.dart';
import 'package:opendatamusic/presentation/widgets/artist_card.dart';

class ArtistListPage extends StatefulWidget {
  const ArtistListPage({super.key});

  @override
  State<ArtistListPage> createState() => _ArtistListPageState();
}

class _ArtistListPageState extends State<ArtistListPage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          "Artistes des Transmusicales",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Champ de recherche pour filtrer les artistes
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: TextField(
              controller: _searchController,
              onChanged: (query) {
                setState(() {
                  _searchQuery = query.toLowerCase();
                });
              },
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search, color: Colors.deepPurple),
                hintText: "Rechercher un artiste...",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // Liste des artistes récupérée et filtrée
          Expanded(
            child: BlocBuilder<ArtistBloc, ArtistState>(
              builder: (context, state) {
                if (state is ArtistLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is ArtistLoaded) {
                  // Filtrage des artistes en fonction de la recherche
                  final filteredArtists = state.artists
                      .where((artist) =>
                          artist.name.toLowerCase().contains(_searchQuery))
                      .toList();

                  if (filteredArtists.isEmpty) {
                    return const Center(
                      child: Text(
                        "Aucun artiste trouvé",
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    );
                  }

                  // Affichage de la liste des artistes sous forme de cartes
                  return ListView.separated(
                    itemCount: filteredArtists.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 10),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 10),
                    itemBuilder: (context, index) {
                      return ArtistCard(artist: filteredArtists[index]);
                    },
                  );
                } else if (state is ArtistError) {
                  // Gestion des erreurs en affichant un message
                  return Center(
                    child: Text(
                      state.message,
                      style: const TextStyle(color: Colors.red, fontSize: 16),
                    ),
                  );
                }
                // Cas par défaut si aucun artiste n'est trouvé
                return const Center(
                  child: Text("Aucun artiste trouvé"),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
