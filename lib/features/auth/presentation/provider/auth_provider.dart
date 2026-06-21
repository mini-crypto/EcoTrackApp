
import 'package:class_1/features/auth/data/model/LoginModel.dart';
import 'package:flutter/foundation.dart';

import '../../domain/usecase/send_password_reset_usecase.dart';
import '../../domain/usecase/signin_usecase.dart';
import '../../domain/usecase/signup_usecase.dart';

class AuthNotifier extends ChangeNotifier {
  AuthNotifier();

  final SignInUseCase _signIn = SignInUseCase();
  final SignUpUseCase _signUp = SignUpUseCase();
  final SendPasswordResetUseCase _sendPasswordReset = SendPasswordResetUseCase();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  String? _infoMessage;
  String? get infoMessage => _infoMessage;

  void clearMessages() {
    _errorMessage = null;
    _infoMessage = null;
    notifyListeners();
  }

  Future<bool> signIn(String email, String password) async {
    _errorMessage = null;
    _infoMessage = null;
    _isLoading = true;
    notifyListeners();

    LoginModel loginModel=LoginModel(email: email.trim(), password: password);

    final err = await _signIn.call(loginModel);

    _isLoading = false;
    if (err == null) {
      notifyListeners();
      return true;
    }
    _errorMessage = err;
    notifyListeners();
    return false;
  }

  Future<bool> signUp(String email, String password) async {
    _errorMessage = null;
    _infoMessage = null;
    _isLoading = true;
    notifyListeners();

    final err = await _signUp.call(email.trim(), password);

    _isLoading = false;
    if (err == null) {
      notifyListeners();
      return true;
    }
    _errorMessage = err;
    notifyListeners();
    return false;
  }

  Future<bool> sendPasswordReset(String email) async {
    _errorMessage = null;
    _infoMessage = null;
    _isLoading = true;
    notifyListeners();

    final err = await _sendPasswordReset.call(email.trim());

    _isLoading = false;
    if (err == null) {
      _infoMessage = 'Password reset email has been sent.';
      notifyListeners();
      return true;
    }
    _errorMessage = err;
    notifyListeners();
    return false;
  }
}