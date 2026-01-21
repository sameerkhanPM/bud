import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  AuthService._();
  static AuthService? _instance;
  static AuthService get instance {
    _instance ??= AuthService._();
    return _instance!;
  }

  static FirebaseAuth get _auth => FirebaseAuth.instance;

  bool get isLoggedIn => _auth.currentUser != null;

    Future<void> signUp(String email, String password) async {
    try {
    await  _auth.createUserWithEmailAndPassword(email: email, password: password);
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
    }catch (e) {
      rethrow;
    } 
  }

  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
    } on FirebaseAuthException  catch (e) {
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
          throw e.message ?? 'An unknown error occurred. Please try again later.';
      }

    }
    catch (e) {
      rethrow;
    }
  }

 Future<UserCredential> signInWithGoogle() async {
try {
  GoogleAuthProvider googleAuthProvider = GoogleAuthProvider();

    return await _auth.signInWithProvider(GoogleAuthProvider());
} catch (e) {
  rethrow;
}
}

  Future<void> signOut() async {
    try {
      await _auth.signOut();

    } catch (e) {
      rethrow;
    }
  }
}