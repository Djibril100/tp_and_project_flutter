import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:tp0/bloc/auth_bloc.dart';
import 'package:tp0/firebase_options.dart';
import 'package:tp0/router.dart';

void main() async {
  // Assure que les widgets Flutter sont bien initialisés
  WidgetsFlutterBinding.ensureInitialized();

  try {
    // Initialisation de Firebase
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,    
    );

    debugPrint("Firebase a été initialisé avec succès !");

    // Lancement de l'application avec le BlocProvider pour `AuthBloc`
    runApp(
      BlocProvider(
        create: (context) => AuthBloc(auth: FirebaseAuth.instance),
        child: const MyApp(),
      ),
    );
  } catch (e) {
    // Affiche une erreur si Firebase ne s'initialise pas correctement
    debugPrint("Erreur lors de l'initialisation de Firebase : $e");
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'TP Flutter',
      routerConfig:
          router, // Utilisation de GoRouter configuré dans router.dart

      // Localisation (Traductions)
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale("en"), // Anglais
        Locale("fr"), // Français
      ],

      // Thème de l'application
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
    );
  }
}
