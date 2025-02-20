import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'bloc/auth_bloc.dart';
import 'connexion/login_page.dart';
import 'restaurant_list_page.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';

const FirebaseOptions web = FirebaseOptions(
  apiKey: 'AIzaSyAsuPezHmEkawY0HU9IqfkBExk8FOJo1_4',
  appId: '1:160084484635:web:7a525e95753c3702de4ebe',
  messagingSenderId: '160084484635',
  projectId: 'projet-flutter-5a969',
  authDomain: 'projet-flutter-5a969.firebaseapp.com',
  storageBucket: 'projet-flutter-5a969.firebasestorage.app',
  measurementId: 'G-V9S09GRRND',
);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    // 🔍 Vérifie si Firebase est déjà initialisé
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(options: web);
      debugPrint("✅ Firebase Web a bien été initialisé !");
    }
  } catch (e) {
    debugPrint("❌ Erreur Firebase: $e");
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthBloc(),
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'TP Flutter',
        routerConfig: _router, // Configuration de GoRouter
        supportedLocales: const [
          Locale('en', 'US'), // Anglais
          Locale('fr', 'FR'), // Français
        ],
        localizationsDelegates: const [
          AppLocalizations.delegate, // Ajout du delegate personnalisé
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
      ),
    );
  }
}

// Instance de GoRouter pour gérer les routes
final GoRouter _router = GoRouter(
  initialLocation: '/login', // Page de connexion par défaut
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: '/',
      builder: (context, state) => const RestaurantListPage(),
    ),
    GoRoute(
      path: '/details',
      builder: (context, state) {
        final Map<String, String> params = state.uri.queryParameters;
        return RestaurantDetailsPage(
          name: params['name'] ?? 'Nom inconnu',
          address: params['address'] ?? 'Adresse inconnue',
        );
      },
    ),
  ],
);

class RestaurantDetailsPage extends StatefulWidget {
  final String name;
  final String address;

  const RestaurantDetailsPage(
      {super.key, required this.name, required this.address});

  @override
  _RestaurantDetailsPageState createState() => _RestaurantDetailsPageState();
}

class _RestaurantDetailsPageState extends State<RestaurantDetailsPage> {
  int likes = 156;
  bool isLiked = false;

  void toggleLike() {
    setState(() {
      isLiked = !isLiked;
      likes += isLiked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.name),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.go('/'); // Retourner à la liste des restaurants
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset('assets/restaurant.jpg'), // Image en haut
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.name,
                            style: const TextStyle(
                                fontSize: 24, fontWeight: FontWeight.bold),
                          ),
                          Text(widget.address),
                        ],
                      ),
                      Row(
                        children: [
                          IconButton(
                            icon: Icon(
                              isLiked ? Icons.star : Icons.star_border,
                              color: isLiked ? Colors.red : Colors.grey,
                            ),
                            onPressed: toggleLike,
                          ),
                          Text('$likes'),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Column(
                        children: const [
                          Icon(Icons.phone, color: Colors.blue),
                          Text('Appeler', style: TextStyle(color: Colors.blue)),
                        ],
                      ),
                      Column(
                        children: const [
                          Icon(Icons.map, color: Colors.blue),
                          Text('Itinéraire',
                              style: TextStyle(color: Colors.blue)),
                        ],
                      ),
                      Column(
                        children: const [
                          Icon(Icons.share, color: Colors.blue),
                          Text('Partager',
                              style: TextStyle(color: Colors.blue)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Dans le quartier de la plaine de Baud, direction Désordre pour profiter du bar du restaurant..."
                    " Ce lieu de vie offre diverses facettes selon l’heure ou le jour où l’on vient.",
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
