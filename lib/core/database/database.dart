import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:key_change_entertainment/modules/auth/models/user_model.dart';

class Database {
  Database._();
  static Database? _instance;
  static Database get instance {
    _instance ??= Database._();
    return _instance!;
  }

  CollectionReference<UserModel> get users => FirebaseFirestore.instance.collection('users').withConverter(
    fromFirestore: (snapshot, _) => UserModel.fromJson(snapshot.data()!),
    toFirestore: (user, _) => user.toJson(),
  );
}