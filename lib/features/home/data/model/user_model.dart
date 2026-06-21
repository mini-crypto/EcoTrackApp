import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entity/user_entity.dart';

class UserModel extends UserEntity {
  UserModel({required super.id, required super.name, required super.age});


  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    final dynamic rawAge = data['age'];

    int parsedAge = 0;
    if (rawAge is int) {
      parsedAge = rawAge;
    } else if (rawAge is String) {
      parsedAge = int.tryParse(rawAge) ?? 0;
    }

    return UserModel(
      id: doc.id,
      name: data['name']?.toString() ?? '',
      age: parsedAge,
    );
  }

  Map<String, dynamic> toMap() {
    return {'name': name, 'age': age};
  }
}
