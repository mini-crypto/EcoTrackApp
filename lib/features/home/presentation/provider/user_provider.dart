import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../domain/entity/user_entity.dart';
import '../../domain/usecase/add_user_usecase.dart';
import '../../domain/usecase/delete_user_usecase.dart';
import '../../domain/usecase/get_users_usecase.dart';

class UserNotifier extends ChangeNotifier {
  UserNotifier() {
    _listenToUsers();
  }

  final AddUserUseCase _addUser = AddUserUseCase();
  final DeleteUserUseCase _deleteUser = DeleteUserUseCase();
  final GetUsersUseCase _getUsers = GetUsersUseCase();

  final List<UserEntity> _users = [];
  List<UserEntity> get users => List.unmodifiable(_users);

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  StreamSubscription<List<UserEntity>>? _usersSubscription;

  void _listenToUsers() {
    _usersSubscription?.cancel();
    _usersSubscription = _getUsers.call().listen(
      (usersData) {
        _users
          ..clear()
          ..addAll(usersData);
        notifyListeners();
      },
      onError: (error) {
        _errorMessage = error.toString();
        notifyListeners();
      },
    );
  }

  Future<bool> addUser(String name, String ageText) async {
    final trimmedName = name.trim();
    final parsedAge = int.tryParse(ageText.trim());

    if (trimmedName.isEmpty || parsedAge == null || parsedAge <= 0) {
      _errorMessage = 'Please enter valid name and age.';
      notifyListeners();
      return false;
    }

    _setLoading(true);
    _errorMessage = null;

    final err = await _addUser.call(trimmedName, parsedAge);

    _setLoading(false);
    if (err == null) {
      return true;
    }

    _errorMessage = err;
    notifyListeners();
    return false;
  }

  Future<bool> deleteUser(String id) async {
    _setLoading(true);
    _errorMessage = null;

    final err = await _deleteUser.call(id);

    _setLoading(false);
    if (err == null) {
      return true;
    }

    _errorMessage = err;
    notifyListeners();
    return false;
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  @override
  void dispose() {
    _usersSubscription?.cancel();
    super.dispose();
  }
}
