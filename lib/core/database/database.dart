import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:key_change_entertainment/modules/auth/models/user_model.dart';

class Database {
  Database._();
  static Database? _instance;
  static Database get instance {
    _instance ??= Database._();
    return _instance!;
  }

  CollectionReference<UserModel> get users => FirebaseFirestore.instance
      .collection('users')
      .withConverter(
        fromFirestore: (snapshot, _) {
          final data = snapshot.data();
          if (data == null) {
            throw StateError('missing data');
          }
          return UserModel.fromJson(data);
        },
        toFirestore: (user, _) => user.toJson(),
      );

  Future<UserModel?> getUserById(String id) async {
    try {
      DocumentSnapshot<UserModel> snapshot = await users.doc(id).get();
      return snapshot.data();
    } catch (e) {
      // If fromJson fails due to missing fields (e.g. type 'Null' is not a subtype of type 'String')
      // it might throw inside get() rather than data(). We catch it here and return null.
      if (e is TypeError ||
          e is StateError ||
          e.toString().contains("type 'Null' is not a subtype")) {
        return null;
      }
      rethrow;
    }
  }

  Future<void> updateUser(UserModel user) async {
    await users.doc(user.id).update(user.toJson());
  }
}
