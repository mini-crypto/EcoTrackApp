import 'package:cloud_firestore/cloud_firestore.dart';

import '../../model/user_model.dart';

class UserRemoteService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _usersCollection =>
      _firestore.collection('user');

  Future<String?> addUser(String name, int age) async {
    try {
      final user = UserModel(id: '', name: name, age: age);
      await _usersCollection.add(user.toMap());
      return null;
    } catch (e) {
      return e.toString();
    }
  }

  Stream<List<UserEntity>> getUsers() {
    return _usersCollection.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => UserModel.fromFirestore(doc)).toList();
    });
  }

  Future<String?> deleteUser(String id) async {
    try {
      await _usersCollection.doc(id).delete();
      return null;
    } catch (e) {
      return e.toString();
    }
  }
}
