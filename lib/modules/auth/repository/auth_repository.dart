import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../../../core/utils/app_logger.dart';

class AuthRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  Stream<User?> authStateChanges() => _auth.authStateChanges();

  Future<UserCredential> login(String email, String password) async {
    appLogger.i('AuthRepository.login start', error: {'email': email});
    try {
      final cred = await _auth.signInWithEmailAndPassword(email: email, password: password);
      appLogger.i('AuthRepository.login success', error: {'uid': cred.user?.uid});
      return cred;
    } catch (e, st) {
      appLogger.e('AuthRepository.login error', error: e, stackTrace: st);
      rethrow;
    }
  }

  Future<UserCredential> signup(String email, String password) async {
    appLogger.i('AuthRepository.signup start', error: {'email': email});
    try {
      final cred = await _auth.createUserWithEmailAndPassword(email: email, password: password);
      appLogger.i('AuthRepository.signup success', error: {'uid': cred.user?.uid});
      return cred;
    } catch (e, st) {
      appLogger.e('AuthRepository.signup error', error: e, stackTrace: st);
      rethrow;
    }
  }

  Future<UserCredential> signInWithGoogle() async {
    appLogger.i('AuthRepository.googleSignIn start');
    if (!_googleSignIn.supportsAuthenticate()) {
      throw FirebaseAuthException(
        code: 'unsupported',
        message: 'GoogleSignIn.authenticate() is not supported on this platform',
      );
    }

    try {
      try {
        await _googleSignIn.initialize();
      } catch (_) {
        // Safe to ignore; initialize is idempotent but may throw if already initialized.
      }

      final completer = Completer<UserCredential>();
      late final StreamSubscription<GoogleSignInAuthenticationEvent> sub;
      sub = _googleSignIn.authenticationEvents.listen((event) async {
        switch (event) {
          case GoogleSignInAuthenticationEventSignIn():
            final GoogleSignInAccount user = event.user;
            try {
              final GoogleSignInAuthentication googleAuth = await user.authentication;
              final OAuthCredential credential = GoogleAuthProvider.credential(
                idToken: googleAuth.idToken,
              );
              final UserCredential userCredential = await _auth.signInWithCredential(credential);
              appLogger.i('AuthRepository.googleSignIn success', error: {'uid': userCredential.user?.uid});
              if (!completer.isCompleted) {
                completer.complete(userCredential);
              }
            } catch (e) {
              appLogger.e('AuthRepository.googleSignIn inner error', error: e);
              if (!completer.isCompleted) {
                completer.completeError(e);
              }
            } finally {
              unawaited(sub.cancel());
            }
          case GoogleSignInAuthenticationEventSignOut():
            appLogger.w('AuthRepository.googleSignIn canceled by user');
            if (!completer.isCompleted) {
              completer.completeError(FirebaseAuthException(code: 'canceled', message: 'Google sign-in canceled'));
            }
            unawaited(sub.cancel());
        }
      }, onError: (e) {
        appLogger.e('AuthRepository.googleSignIn stream error', error: e);
        if (!completer.isCompleted) {
          completer.completeError(e);
        }
        unawaited(sub.cancel());
      });

      await _googleSignIn.authenticate();
      return await completer.future.timeout(const Duration(seconds: 60));
    } catch (e) {
      appLogger.e('AuthRepository.googleSignIn error', error: e);
      if (e is FirebaseAuthException) rethrow;
      throw FirebaseAuthException(code: 'google_sign_in_failed', message: e.toString());
    }
  }

  Future<void> logout() async {
    appLogger.i('AuthRepository.logout');
    await _auth.signOut();
  }
}

