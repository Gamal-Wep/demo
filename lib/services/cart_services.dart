import 'package:demo/model/cart_model.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartService {
  static Dio dio = Dio();
  static Future<CartModel> getCart() async {
    SharedPreferences pref = await SharedPreferences.getInstance();

    String? token = pref.getString("token");

    Response response = await dio.get(
      "https://e-shoppingapi.runasp.net/api/Cart",
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
    return CartModel.fromJson(response.data);
  }

  static Future<void> addToCart({
    required int productId,
    required int quantity,
  }) async {
    SharedPreferences pref = await SharedPreferences.getInstance();

    String? token = pref.getString("token");

    await dio.post(
      "https://e-shoppingapi.runasp.net/api/Cart",
      data: {"ProductId": productId, "Quantity": quantity},
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
  }

  static Future<void> updateCart({
    required int id,
    required int quantity,
  }) async {
    SharedPreferences pref = await SharedPreferences.getInstance();

    String? token = pref.getString("token");

    await dio.put(
      "https://e-shoppingapi.runasp.net/api/Cart/$id",
      data: {"Quantity": quantity},
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
  }

  static Future<void> deleteCart(int id) async {
    SharedPreferences pref = await SharedPreferences.getInstance();

    String? token = pref.getString("token");

    await dio.delete(
      "https://e-shoppingapi.runasp.net/api/Cart/$id",
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
  }
}
