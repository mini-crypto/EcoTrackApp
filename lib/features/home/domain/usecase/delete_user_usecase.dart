import '../../data/repositoryImp/user_repository_imp.dart';
import '../repository/user_repository.dart';

class DeleteUserUseCase {
  DeleteUserUseCase();

  final UserRepository _repository = UserRepositoryImpl();

  Future<String?> call(String id) {
    return _repository.deleteUser(id);
  }
}
