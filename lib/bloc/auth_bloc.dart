import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final FirebaseAuth _auth;

  AuthBloc({required FirebaseAuth auth})
      : _auth = auth,
        super(LoginInitial()) {
    on<LoginButtonPressed>((event, emit) async {
      emit(LoginLoading());

      try {
        await _auth.signInWithEmailAndPassword(
          email: event.username.trim(),
          password: event.password,
        );
        emit(LoginSuccess());
      } on FirebaseAuthException catch (e) {
        emit(LoginFailure(error: _mapFirebaseError(e)));
      }
    });

    on<LogoutButtonPressed>((event, emit) {
      emit(LoginInitial());
    });
  }

  String _mapFirebaseError(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return "Aucun utilisateur trouvé avec cet email.";
      case 'wrong-password':
        return "Mot de passe incorrect.";
      case 'invalid-email':
        return "Format d'email invalide.";
      case 'too-many-requests':
        return "Trop de tentatives. Réessaie plus tard.";
      case 'network-request-failed':
        return "Vérifie ta connexion Internet.";
      default:
        return "Erreur inconnue : ${e.message}";
    }
  }
}
