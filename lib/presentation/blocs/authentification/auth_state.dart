import 'package:equatable/equatable.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class Authenticated extends AuthState {}

class AuthFailure extends AuthState {
  final String error;

  const AuthFailure({required this.error});

  @override
  List<Object?> get props => [error];
}

class SignUpSuccess extends AuthState {}

class SignUpFailure extends AuthState {
  final String error;

  const SignUpFailure({required this.error});

  @override
  List<Object?> get props => [error];
}
