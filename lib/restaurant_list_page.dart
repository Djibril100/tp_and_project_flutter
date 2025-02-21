import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class RestaurantListPage extends StatelessWidget {
  const RestaurantListPage({super.key});

  final List<Map<String, String>> restaurants = const [
    {
      'name': 'Désordre',
      'address': '18 rue Georges Charpak, 35000 Rennes',
    },
    {
      'name': 'La Belle Époque',
      'address': '10 rue du Chapitre, 35000 Rennes',
    },
    {
      'name': 'Le Carré',
      'address': '34 Place des Lices, 35000 Rennes',
    },
  ];

  @override
  Widget build(BuildContext context) {
    // Vérification pour éviter les erreurs de `null`
    final String title = AppLocalizations.of(context)?.restaurant_list_title ??
        "Liste des restaurants";

    // Vérifie si la liste est vide ou nulle
    if (restaurants.isEmpty) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(), // Loader si vide
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // Déconnexion et retour à la page de login
              context.go('/');
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: restaurants.length,
        itemBuilder: (context, index) {
          final restaurant = restaurants[index];

          return ListTile(
            leading: const Icon(Icons.restaurant),
            title: Text(restaurant['name'] ?? ""), 
            subtitle: Text(
                restaurant['address'] ?? ""), 
            onTap: () {
              context.go(
                '/details?name=${restaurant['name'] ?? "Nom inconnu"}&address=${restaurant['address'] ?? "Adresse inconnue"}',
              );
            },
          );
        },
      ),
    );
  }
}
