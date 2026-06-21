

import '../../domain/repository/auth_repository.dart';
import '../model/LoginModel.dart';
import '../service/remote/auth_services.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteService _remoteService = AuthRemoteService();

  @override
  Future<String?> signInWithEmailAndPassword(LoginModel loginModel) {
    return _remoteService.signInWithEmailAndPassword(loginModel);
  }

  @override
  Future<String?> createUserWithEmailAndPassword(String email, String password) {
    return _remoteService.createUserWithEmailAndPassword(email, password);
  }

  @override
  Future<String?> sendPasswordResetEmail(String email) {
    return _remoteService.sendPasswordResetEmail(email);
  }
}