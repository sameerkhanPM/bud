import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  AuthService._();
  static AuthService? _instance;
  static AuthService get instance {
    _instance ??= AuthService._();
    return _instance!;
  }

  static FirebaseAuth get _auth => FirebaseAuth.instance;
  static GoogleSignIn get _googleSignIn => GoogleSignIn.instance;

  bool get isLoggedIn => _auth.currentUser != null;

  Future<bool> get isLoggedInAsync async {
    final user = await _auth.authStateChanges().first;
    return user != null;
  }

  bool get isGoogleUser {
    final user = _auth.currentUser;
    if (user == null) return false;
    for (final providerProfile in user.providerData) {
      if (providerProfile.providerId == 'google.com') {
        return true;
      }
    }
    return false;
  }

  Future<void> changePassword(String oldPassword, String newPassword) async {
    final user = _auth.currentUser;
    if (user == null) throw 'User not logged in';

    // Re-authenticate user
    final cred = EmailAuthProvider.credential(
      email: user.email!,
      password: oldPassword,
    );
    await user.reauthenticateWithCredential(cred);

    // Update password
    await user.updatePassword(newPassword);
  }

  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'invalid-email':
          throw 'The email address is not valid.';
        case 'user-not-found':
          throw 'No user found with this email address.';
        default:
          throw e.message ?? 'An unknown error occurred';
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<void> signUp(String email, String password) async {
    try {
      await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'email-already-in-use':
          throw 'An account already exists with this email address.';
        case 'invalid-email':
          throw 'The email address is not valid.';
        case 'operation-not-allowed':
          throw 'Email/password accounts are not enabled. Please contact support.';
        case 'weak-password':
          throw 'The password is too weak. Please choose a stronger password.';
        case 'too-many-requests':
          throw 'Too many requests. Please wait and try again later.';
        case 'user-token-expired':
          throw 'Your session has expired. Please sign in again.';
        case 'network-request-failed':
          throw 'Network error. Please check your internet connection and try again.';
        default:
          throw e.message ?? 'An unknown error occurred';
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<UserCredential?> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final UserCredential userCredential = await _auth
          .signInWithEmailAndPassword(email: email, password: password);
      return userCredential;
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'invalid-email':
          throw 'The email address you have entered is not valid. Please check and try again.';
        case 'user-disabled':
          throw 'This user account has been disabled. Please contact support for assistance.';
        case 'user-not-found':
          throw 'No user found with this email address. Please check and try again or sign up for a new account.';
        case 'wrong-password':
          throw 'The password you entered is incorrect. Please try again or use "Forgot Password" to recover your account.';
        case 'too-many-requests':
          throw 'You have made too many requests in a short period. Please wait a while before trying again.';
        case 'user-token-expired':
          throw 'Your session has expired. Please sign in again to continue.';
        case 'network-request-failed':
          throw 'Network error: Please check your internet connection and try again.';
        case 'INVALID_LOGIN_CREDENTIALS':
        case 'invalid-credential':
          throw 'Invalid login credentials. Please make sure your email and password are correct.';
        case 'operation-not-allowed':
          throw 'Email/password logins are not enabled. Please contact support or try another login method.';
        default:
          throw e.message ??
              'An unknown error occurred. Please try again later.';
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<UserCredential?> signInWithGoogle() async {
    try {
      // Must await initialize before calling other methods.
      await _googleSignIn.initialize();

      // 1. Trigger the Google Authentication flow
      final GoogleSignInAccount? googleUser =
          _googleSignIn.supportsAuthenticate()
          ? await _googleSignIn.authenticate()
          : await _googleSignIn.attemptLightweightAuthentication();

      // If the user closes the modal without signing in, return null
      if (googleUser == null) {
        debugPrint('Google Sign-In aborted by user.');
        return null;
      }

      // 2. Obtain the auth details from the request
      final GoogleSignInAuthentication googleAuth = googleUser.authentication;
      final authHeaders = await googleUser.authorizationClient
          .authorizationForScopes(['email', 'profile']);
      final String? accessToken = authHeaders?.accessToken;

      // 3. Create a new Firebase credential using the tokens
      final OAuthCredential credential = GoogleAuthProvider.credential(
        accessToken: accessToken,
        idToken: googleAuth.idToken,
      );

      // 4. Sign in to Firebase with the generated credential
      final UserCredential userCredential = await _auth.signInWithCredential(
        credential,
      );
      return userCredential;
    } on FirebaseAuthException catch (e) {
      // Catch specific Firebase exceptions (e.g., account exists with different credentials)
      debugPrint('FirebaseAuthException: ${e.code} - ${e.message}');
      rethrow;
    } catch (e) {
      // Catch generic errors (e.g., network issues)
      debugPrint('Unhandled error during Google Sign-In: $e');
      rethrow;
    }
  }

  Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
      await _auth.signOut();
    } catch (e) {
      rethrow;
    }
  }
}
