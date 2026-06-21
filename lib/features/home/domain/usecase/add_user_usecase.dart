import '../../data/repositoryImp/user_repository_imp.dart';
import '../repository/user_repository.dart';

class AddUserUseCase {
  AddUserUseCase();

  final UserRepository _repository = UserRepositoryImpl();

  Future<String?> call(String name, int age) {
    return _repository.addUser(name, age);
  }
}
