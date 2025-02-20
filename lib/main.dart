import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:opendatamusic/core/data/datasources/artist_remote_datasource.dart';
import 'package:opendatamusic/core/data/repositories/artist_repository_impl.dart';
import 'package:opendatamusic/core/domain/entities/artist.dart';
import 'package:opendatamusic/core/domain/usecases/get_artists_usecase.dart';
import 'package:opendatamusic/core/presentation/blocs/artist_bloc.dart';
import 'package:opendatamusic/core/presentation/blocs/artist_event.dart';
import 'package:opendatamusic/core/presentation/pages/artist_list_page.dart';
import 'package:opendatamusic/core/presentation/pages/artists_map_page.dart';

void main() {
  final artistRepository = ArtistRepositoryImpl(
    remoteDataSource: ArtistRemoteDataSourceImpl(),
  );
  final getArtistsUseCase = GetArtistsUseCase(artistRepository);

  runApp(MyApp(getArtistsUseCase: getArtistsUseCase));
}

class MyApp extends StatelessWidget {
  final GetArtistsUseCase getArtistsUseCase;

  const MyApp({super.key, required this.getArtistsUseCase});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ArtistBloc(getArtistsUseCase)..add(FetchArtistsEvent()),
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'OpenData Transmusicales',
        theme: ThemeData(primarySwatch: Colors.blue),
        routerConfig: GoRouter(
          routes: [
            GoRoute(
                path: '/', builder: (context, state) => const ArtistListPage()),
            GoRoute(
              path: '/map',
              builder: (context, state) {
                final artists = state.extra as List<Artist>;
                return ArtistsMapPage(artists: artists);
              },
            ),
          ],
        ),
      ),
    );
  }
}
