import 'package:equatable/equatable.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

class LoginInitial extends AuthState {}

class LoginLoading extends AuthState {}

class LoginSuccess extends AuthState {}

class LoginFailure extends AuthState {
  final String error;

  const LoginFailure({required this.error});

  @override
  List<Object?> get props => [error];
}

class Authenticated extends AuthState {
  // ✅ Ajouté pour la gestion de l'utilisateur connecté
  final String userEmail;

  const Authenticated({required this.userEmail});

  @override
  List<Object?> get props => [userEmail];
}
