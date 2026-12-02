import 'package:demo/model/auth_model.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthServices {
  static Dio dio = Dio();
  static Future<AuthModel> login({
    required String email,
    required String password,
  }) async {
    Response response = await dio.post(
      "https://e-shoppingapi.runasp.net/api/auth/login",
      data: {"email": email, "password": password},
    );
    AuthModel model = AuthModel.fromJSon(response.data);
    SharedPreferences pref = await SharedPreferences.getInstance();

    await pref.setString("token", model.data!["token"]);
    return model;
  }

  static Future<AuthModel> register({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) async {
    Response response = await dio.post(
      "https://e-shoppingapi.runasp.net/api/auth/register",
      data: {
        "name": name,
        "phone": phone,
        "email": email,
        "password": password,
      },
    );
    return AuthModel.fromJSon(response.data);
  }
}
