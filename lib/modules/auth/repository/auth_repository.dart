import 'package:firebase_auth/firebase_auth.dart';
import 'package:key_change_entertainment/core/constants/constants.dart';
import 'package:key_change_entertainment/core/database/database.dart';
import 'package:key_change_entertainment/core/managers/cache_manager.dart';
import 'package:key_change_entertainment/core/services/auth_service.dart';
import 'package:key_change_entertainment/modules/auth/models/user_model.dart';

class AuthRepository {
  AuthRepository._();
  static AuthRepository? _instance;
  static AuthRepository get instance {
    _instance ??= AuthRepository._();
    return _instance!;
  }

  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await AuthService.instance.sendPasswordResetEmail(email);
    } catch (e) {
      rethrow;
    }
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

      CacheManager.instance.saveData(AppConstants.userId, user.id);
      CacheManager.instance.saveData(AppConstants.username, user.fullName);
      CacheManager.instance.saveData(AppConstants.email, user.email);
    } catch (e) {
      rethrow;
    }
  }

  Future<UserCredential?> signInWithGoogle() async {
    try {
      final credential = await AuthService.instance.signInWithGoogle();
      if (credential != null && credential.user != null) {
        final existingUser = await Database.instance.getUserById(
          credential.user!.uid,
        );
        if (existingUser == null) {
          UserModel user = UserModel(
            id: credential.user!.uid,
            email: credential.user!.email ?? '',
            fullName: credential.user!.displayName ?? 'Google User',
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          );
          await Database.instance.users.doc(user.id).set(user);
          CacheManager.instance.saveData(AppConstants.userId, user.id);
          CacheManager.instance.saveData(AppConstants.username, user.fullName);
          CacheManager.instance.saveData(AppConstants.email, user.email);
        } else {
          CacheManager.instance.saveData(AppConstants.userId, existingUser.id);
          CacheManager.instance.saveData(
            AppConstants.username,
            existingUser.fullName,
          );
          CacheManager.instance.saveData(
            AppConstants.email,
            existingUser.email,
          );
        }
      }
      return credential;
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
