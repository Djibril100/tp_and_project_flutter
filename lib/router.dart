import 'package:go_router/go_router.dart';
import 'package:tp0/connexion/login_page.dart';
import 'restaurant_list_page.dart';
import 'restaurant_details_page.dart';

/// Instance de GoRouter pour gérer la navigation
final GoRouter router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: '/list',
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
