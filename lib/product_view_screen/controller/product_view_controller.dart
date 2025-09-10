import 'package:fake_store_app/cart_list_screen/model/cart_list_model.dart';
import 'package:fake_store_app/config.dart';
import 'package:fake_store_app/home_screen/model/product_details_model.dart';
import 'package:fake_store_app/home_screen/model/product_hive_model.dart';
import 'package:fake_store_app/http_controller.dart';
import 'package:fake_store_app/main_screen.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

enum Size {
  s,
  m,
  l,
  xl,
}

class ProductViewController {
  List<CartListModel> cartList = [];
  static void addCard(CartListModel products, BuildContext context) async {
    await Hive.openBox<CartListModel>(Config.cartlistBox);
    var box = Hive.box<CartListModel>(Config.cartlistBox);
    await box.add(products);
    if (box.values.any((e) => e.id == products.id)) {
      HttpController.snackBarService(
        isError: false,
        message: "Successfully cart  added",
        ctx: context,
      );
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const MainScreen(),
        ),
      );
    }
  }

  static Future<List<CartListModel>> getCartList() async {
    await Hive.openBox<CartListModel>(Config.cartlistBox);
    final box = Hive.box<CartListModel>(Config.cartlistBox);
    return box.values.toList();
  }
}
