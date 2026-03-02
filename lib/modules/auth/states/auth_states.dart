import 'package:firebase_auth/firebase_auth.dart';

sealed class AuthState {}

class AuthInitialState extends AuthState {}

class AuthenticatedState extends AuthState {
  final User user;

  AuthenticatedState({required this.user});
}

class UnauthenticatedState extends AuthState {}
