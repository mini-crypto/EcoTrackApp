import '../../data/repositoryImp/user_repository_imp.dart';
import '../entity/user_entity.dart';
import '../repository/user_repository.dart';

class GetUsersUseCase {
  GetUsersUseCase();

  final UserRepository _repository = UserRepositoryImpl();

  Stream<List<UserEntity>> call() {
    return _repository.getUsers();
  }
}
