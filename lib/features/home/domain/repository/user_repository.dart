import '../entity/user_entity.dart';

abstract class UserRepository {
  Future<String?> addUser(String name, int age);

  Stream<List<UserEntity>> getUsers();

  Future<String?> deleteUser(String id);
}
