import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'restaurant_list_page.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

void main() {
  runApp(const MyApp());// Démarrage de l'application
}

/// Classe principale qui initialise l'application avec `MaterialApp.router`
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'TP Flutter',
      routerConfig: _router, // Configuration des routes avec GoRouter
      supportedLocales: const [
        Locale('en', 'US'), // Anglais
        Locale('fr', 'FR'), // Français
      ],
      localizationsDelegates: const [
        AppLocalizations.delegate, // Gestion des traductions
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
    );
  }
}

// Instance de GoRouter pour gérer les routes
final GoRouter _router = GoRouter(
  routes: [
    // Route principale affichant la liste des restaurants
    GoRoute(
      path: '/',
      builder: (context, state) => const RestaurantListPage(),
    ),

    // RRoute affichant les détails d’un restaurant avec transmission de paramètres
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


// Classe gérant l'affichage des détails d'un restaurant.
// Cette classe affiche le nom, l'adresse, une image, un système de "like",
// ainsi que des boutons d'action (Appeler, Itinéraire, Partager).
class RestaurantDetailsPage extends StatefulWidget {
  final String name;
  final String address;

  const RestaurantDetailsPage(
      {super.key, required this.name, required this.address});

  @override
  _RestaurantDetailsPageState createState() => _RestaurantDetailsPageState();
}

class _RestaurantDetailsPageState extends State<RestaurantDetailsPage> {
  int likes = 156; // Nombre de likes initial
  bool isLiked = false; // État du bouton "like"


  // Fonction permettant de basculer l'état du "like".
  // Lorsque l'utilisateur clique sur l'icône, le nombre de likes augmente
  // ou diminue en fonction de l'état actuel.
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
