import 'package:flutter_bloc/flutter_bloc.dart';

import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(LoginInitial()) {
    on<LoginButtonPressed>((event, emit) async {
      emit(LoginLoading());

      await Future.delayed(
          const Duration(seconds: 2)); // Simulation d'une requête API

      if (event.username == "barry" && event.password == "barry") {
        emit(LoginSuccess());
      } else {
        emit(LoginFailure("Nom d'utilisateur ou mot de passe incorrect."));
      }
    });

    on<LogoutButtonPressed>((event, emit) {
      emit(LoginInitial());
    });
  }
}
