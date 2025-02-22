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
import 'package:opendatamusic/presentation/blocs/authentification/auth_event.dart';
import 'package:opendatamusic/presentation/blocs/authentification/auth_state.dart';
import 'package:opendatamusic/presentation/pages/artist_list_page.dart';
import 'package:opendatamusic/presentation/pages/login_page.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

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
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              AuthBloc(auth: FirebaseAuth.instance)..add(AppStarted()),
        ),
        BlocProvider(
          create: (context) => ArtistBloc(getArtistsUseCase)
            ..add(FetchArtistsEvent()), // ✅ Ajout global
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'OpenData Transmusicales',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            if (state is LoginSuccess || state is Authenticated) {
              return const ArtistListPage();
            } else {
              return const LoginPage();
            }
          },
        ),
      ),
    );
  }
}
