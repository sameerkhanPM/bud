import 'package:firebase_auth/firebase_auth.dart';
import 'package:key_change_entertainment/core/database/database.dart';
import 'package:key_change_entertainment/core/services/auth_service.dart';
import 'package:key_change_entertainment/modules/auth/models/user_model.dart';

class AuthRepository {
  AuthRepository._();
  static AuthRepository? _instance;
  static AuthRepository get instance {
    _instance ??= AuthRepository._();
    return _instance!;
  }

  Future<void> signUp({
    required String email,
    required String password,
    required String fullName,
  }) async {
    try {
      await AuthService.instance.signUp(email, password);
      UserModel user = UserModel(
        id: FirebaseAuth.instance.currentUser!.uid,
        email: email,
        fullName: fullName,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      await Database.instance.users.doc(user.id).set(user);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> signInWithGoogle() async {
    try {
      await AuthService.instance.signInWithGoogle();
    } catch (e) {
      rethrow;
    }
  }

  Future<UserCredential?> signIn({
    required String email,
    required String password,
  }) async {
    try {
      return await AuthService.instance.signIn(
        email: email,
        password: password,
      );
    } catch (e) {
      rethrow;
    }
  }
}
