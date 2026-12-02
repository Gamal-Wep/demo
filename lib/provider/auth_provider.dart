import 'package:demo/model/auth_model.dart';
import 'package:demo/services/auth_services.dart';
import 'package:flutter/foundation.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? auth;

  Future<bool> userLogin({
    required String email,
    required String password,
  }) async {
    final temp = await AuthServices.login(email: email, password: password);
    auth = temp;
    return temp.status;
  }

  Future<bool> userRegister({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    final response = await AuthServices.register(
      name: name,
      email: email,
      phone: phone,
      password: password,
    );
    auth = response;
    return response.status;
  }
}
