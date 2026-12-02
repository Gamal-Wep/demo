import 'package:demo/model/prodects_model.dart';
import 'package:demo/services/prodects_services.dart';
import 'package:flutter/material.dart';

class ProductProvider extends ChangeNotifier {
  ProductsModel? productModel;

  Future<void> getProductsProvider() async {
    productModel = await ProductServices.fetchData();

    notifyListeners();
  }
}
