import 'package:fake_store_app/home_screen/model/product_details_model.dart';
import 'package:flutter/material.dart';

class ProductProviderController extends ChangeNotifier {
  List<ProductDetailsModel> allProducts = [];
  void addProducts(List<ProductDetailsModel> list) {
    allProducts.addAll(list);
    notifyListeners();
  }
}
