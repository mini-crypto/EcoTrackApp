import '../../domain/entity/user_entity.dart';
import '../../domain/repository/user_repository.dart';
import '../service/remote/user_remote_service.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemoteService _remoteService = UserRemoteService();

  @override
  Future<String?> addUser(String name, int age) {
    return _remoteService.addUser(name, age);
  }

  @override
  Stream<List<UserEntity>> getUsers() {
    return _remoteService.getUsers();
  }

  @override
  Future<String?> deleteUser(String id) {
    return _remoteService.deleteUser(id);
  }
}
