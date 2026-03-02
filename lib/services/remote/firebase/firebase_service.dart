import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../../common/utils/platform.dart';
import '../../../common/utils/snack_bars/custom_snack_bar.dart';

class AuthService {
  static final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  static final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  static FirebaseAuth get getFirebaseAuth => _firebaseAuth;

  static User? get getCurrentUser => _firebaseAuth.currentUser;
  static GoogleSignIn get googleSignIn => _googleSignIn;

  static Future<String?> get getIdToken async {
    try {
      return await _firebaseAuth.currentUser?.getIdToken();
    } on FirebaseAuthException catch (firebaseError) {
      if (firebaseError.code == 'network-request-failed') {
        return Future.error(
          'Session Expired!\nCheck Internet Connection and Try Again.',
        );
      } else {
        return Future.error(firebaseError.code);
      }
    }
  }

  static Future<void> signIn() async {
    try {
      if (CurrentPlatform.type == PlatFormType.web) {
        final googleProvider = GoogleAuthProvider();
        googleProvider.addScope('email');

        await _firebaseAuth.signInWithPopup(googleProvider);
        return;
      } else {
        await _googleSignIn.initialize(
          clientId:
              '247196743392-shrgvbv3mrfhjuuuciahndhi1bsq2e9o.apps.googleusercontent.com',
        );

        final GoogleSignInAccount googleUser = await _googleSignIn
            .authenticate();

        final GoogleSignInAuthentication googleAuth = googleUser.authentication;

        final OAuthCredential credential = GoogleAuthProvider.credential(
          accessToken: googleAuth.idToken,
          idToken: googleAuth.idToken,
        );

        await _firebaseAuth.signInWithCredential(credential);
      }
    } on PlatformException catch (platformError) {
      log('GoogleAuthService PlatformException $platformError');

      if (platformError.code == 'network_error') {
        Snack.error('No Internet Connection');
      } else {
        Snack.error(platformError.message ?? platformError.code);
      }
    } on FirebaseAuthException catch (firebaseError) {
      log('GoogleAuthService FirebaseAuthException $firebaseError');
      Snack.error(firebaseError.message ?? firebaseError.code);
    } catch (e) {
      log('GoogleAuthService Exception $e');
      Snack.error(e.toString());
    }
  }

  static Future<void> signOut() async {
    await _firebaseAuth.signOut();

    if (CurrentPlatform.type != PlatFormType.web) {
      await _googleSignIn.signOut();
    }
  }
}
