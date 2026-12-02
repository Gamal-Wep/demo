import 'package:demo/model/cart_model.dart';
import 'package:demo/services/cart_services.dart';
import 'package:flutter/foundation.dart';

class CartProvider extends ChangeNotifier {
  CartModel? model;
  Future<void> getCart() async {
    model = await CartService.getCart();
    notifyListeners();
  }

  Future<void> addToCartProvider({
    required int productId,
    required int quantity,
  }) async {
    await CartService.addToCart(productId: productId, quantity: quantity);

    await getCart();
  }

  Future<void> updateCartProvider({
    required int cartItemId,
    required int quantity,
  }) async {
    await CartService.updateCart(id: cartItemId, quantity: quantity);

    await getCart();
  }

  Future<void> deleteCartProvider(int cartItemId) async {
    await CartService.deleteCart(cartItemId);

    await getCart();
  }
}
