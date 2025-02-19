import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'bloc/auth_event.dart';

import 'bloc/auth_bloc.dart';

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
    final localizations = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.restaurant_list_title),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // Déconnexion
              context.read<AuthBloc>().add(LogoutButtonPressed());
              // Rediriger vers la page de login
              context.go('/login');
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
            title: Text(restaurant['name']!),
            subtitle: Text(restaurant['address']!),
            onTap: () {
              context.go(
                  '/details?name=${restaurant['name']}&address=${restaurant['address']}');
            },
          );
        },
      ),
    );
  }
}
