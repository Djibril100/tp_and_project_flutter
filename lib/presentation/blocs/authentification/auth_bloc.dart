import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final FirebaseAuth _auth;

  AuthBloc({required FirebaseAuth auth})
      : _auth = auth,
        super(AuthInitial()) {
    
    // Gestion de l'inscription
    on<SignUpButtonPressed>((event, emit) async {
      emit(AuthLoading());
      try {
        await _auth.createUserWithEmailAndPassword(
          email: event.email,
          password: event.password,
        );
        emit(SignUpSuccess());
      } on FirebaseAuthException catch (e) {
        emit(SignUpFailure(error: _mapFirebaseError(e)));
      }
    });

    // Gestion de la connexion
    on<LoginButtonPressed>((event, emit) async {
      emit(AuthLoading());
      try {
        await _auth.signInWithEmailAndPassword(
          email: event.email,
          password: event.password,
        );
        emit(Authenticated());
      } on FirebaseAuthException catch (e) {
        emit(AuthFailure(error: _mapFirebaseError(e)));
      }
    });
  }

  String _mapFirebaseError(FirebaseAuthException e) {
    switch (e.code) {
      case 'email-already-in-use':
        return "Cet email est déjà utilisé.";
      case 'weak-password':
        return "Mot de passe trop faible.";
      case 'invalid-email':
        return "Email invalide.";
      default:
        return "Erreur : ${e.message}";
    }
  }
}
