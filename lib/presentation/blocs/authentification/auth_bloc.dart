import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final FirebaseAuth _auth;

  AuthBloc({required FirebaseAuth auth})
      : _auth = auth,
        super(LoginInitial()) {
    // ✅ Vérifie si un utilisateur est déjà connecté
    on<AppStarted>((event, emit) async {
      final user = _auth.currentUser;
      if (user != null) {
        emit(Authenticated(userEmail: user.email ?? ""));
      } else {
        emit(LoginInitial());
      }
    });

    // ✅ Gestion de la connexion
    on<LoginButtonPressed>((event, emit) async {
      emit(LoginLoading());
      try {
        await _auth.signInWithEmailAndPassword(
          email: event.username,
          password: event.password,
        );
        emit(Authenticated(userEmail: event.username));
      } on FirebaseAuthException catch (e) {
        emit(LoginFailure(error: _mapFirebaseError(e)));
      }
    });

    // ✅ Gestion de la déconnexion
    on<LogoutButtonPressed>((event, emit) async {
      await _auth.signOut();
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
