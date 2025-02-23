import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:opendatamusic/data/datasources/artist_remote_datasource.dart';
import 'package:opendatamusic/data/repositories/artist_repository_impl.dart';
import 'package:opendatamusic/domain/usecases/get_artists_usecase.dart'; 
import 'package:opendatamusic/presentation/blocs/artist_bloc.dart';
import 'package:opendatamusic/presentation/blocs/artist_event.dart';
import 'package:opendatamusic/presentation/blocs/authentification/auth_bloc.dart';
import 'package:opendatamusic/presentation/pages/signup_page.dart';
import 'package:opendatamusic/presentation/pages/artist_list_page.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Initialisation de Firebase Auth
  final FirebaseAuth auth = FirebaseAuth.instance;

  // Initialisation de l'API pour les artistes
  final artistRemoteDataSource = ArtistRemoteDataSourceImpl();
  final artistRepository =
      ArtistRepositoryImpl(remoteDataSource: artistRemoteDataSource);

  // Créer `GetArtistsUseCase` en utilisant `artistRepository`
  final getArtistsUseCase = GetArtistsUseCase(artistRepository);

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AuthBloc(auth: auth)),

        // Correction : On passe maintenant `GetArtistsUseCase` à `ArtistBloc`
        BlocProvider(
            create: (context) =>
                ArtistBloc(getArtistsUseCase)..add(FetchArtistsEvent())),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'OpenDataMusic',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),
      home: _getInitialScreen(),
    );
  }

  Widget _getInitialScreen() {
    final user = FirebaseAuth.instance.currentUser;
    return user == null ? SignUpPage() : const ArtistListPage();
  }
}
