import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:opendatamusic/core/presentation/blocs/artist_bloc.dart';
import 'package:opendatamusic/core/presentation/blocs/artist_state.dart';
import 'package:opendatamusic/core/presentation/widgets/artist_card.dart';

class ArtistListPage extends StatelessWidget {
  const ArtistListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Artistes des Transmusicales"),
        actions: [
          IconButton(
            icon: const Icon(Icons.map),
            onPressed: () {
              final artists = context.read<ArtistBloc>().state is ArtistLoaded
                  ? (context.read<ArtistBloc>().state as ArtistLoaded).artists
                  : [];

              context.push('/map', extra: artists);
            },
          ),
        ],
      ),
      body: BlocBuilder<ArtistBloc, ArtistState>(
        builder: (context, state) {
          if (state is ArtistLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ArtistLoaded) {
            return ListView.builder(
              itemCount: state.artists.length,
              itemBuilder: (context, index) {
                return ArtistCard(artist: state.artists[index]);
              },
            );
          } else if (state is ArtistError) {
            return Center(child: Text(state.message));
          }
          return const Center(child: Text("Aucun artiste trouvé"));
        },
      ),
    );
  }
}
