import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../services/remote/firebase/firebase_service.dart';
import '../states/auth_states.dart';

final authProvider = NotifierProvider<_AuthStateProvider, AuthState>(
  _AuthStateProvider.new,
);

class _AuthStateProvider extends Notifier<AuthState> {
  StreamSubscription<User?>? _authSub;

  @override
  AuthState build() {
    state = AuthInitialState();
    _checkSession();
    _listenToAuthChanges();
    ref.onDispose(() {
      _authSub?.cancel();
    });
    return state;
  }

  String get getUserPhoto {
    if (state is AuthenticatedState) {
      return (state as AuthenticatedState).user.photoURL!;
    } else {
      return '';
    }
  }

  String get getUserEmail {
    if (state is AuthenticatedState) {
      return (state as AuthenticatedState).user.email!;
    } else {
      return '';
    }
  }

  void _checkSession() {
    final user = AuthService.getCurrentUser;
    if (user != null) {
      state = AuthenticatedState(user: user);
    } else {
      state = UnauthenticatedState();
    }
  }

  void _listenToAuthChanges() {
    _authSub = AuthService.getFirebaseAuth.authStateChanges().listen((
      User? user,
    ) {
      if (user != null) {
        state = AuthenticatedState(user: user);
      } else {
        state = UnauthenticatedState();
      }
    });
  }
}
