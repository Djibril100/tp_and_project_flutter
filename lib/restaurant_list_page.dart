import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

// Page affichant une liste de restaurants sous forme de `ListView`
class RestaurantListPage extends StatelessWidget {
  const RestaurantListPage({super.key});

  // Liste statique des restaurants avec leurs adresses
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
    final localizations = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
          title: Text(AppLocalizations.of(context)!.restaurant_list_title)),
      body: ListView.builder(
        itemCount: restaurants.length,
        itemBuilder: (context, index) {
          final restaurant = restaurants[index];

          return ListTile(
            leading: const Icon(Icons.restaurant), // Icône de restaurant
            title: Text(restaurant['name']!), // Nom du restaurant
            subtitle: Text(restaurant['address']!), // Adresse
            onTap: () {
              // Navigation vers la page de détails en passant les paramètres
              context.go(
                  '/details?name=${restaurant['name']}&address=${restaurant['address']}');
            },
          );
        },
      ),
    );
  }
}
