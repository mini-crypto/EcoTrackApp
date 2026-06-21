

import 'package:class_1/features/auth/domain/entity/login_entity.dart';

class LoginModel implements LoginEntity{

  @override
  String email;

  @override
  String password;

  LoginModel({required this.email,required this.password});



}