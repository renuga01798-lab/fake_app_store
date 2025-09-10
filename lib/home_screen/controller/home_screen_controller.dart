import 'package:fake_store_app/config.dart';
import 'package:fake_store_app/home_screen/model/product_hive_model.dart';
import 'package:fake_store_app/http_controller.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

enum Categories {
  all,
  men,
  women,
  jeweller,
  electronics,
}

class HomeScreenController {
  static Future<List<ProductHiveModel>> getWishlist() async {
    var box = await Hive.openBox<ProductHiveModel>(Config.wishlistBox);
    Hive.box<ProductHiveModel>(Config.wishlistBox);

    return box.values.toList();
  }

  static void addWishlist(
      ProductHiveModel product, BuildContext content) async {
    var box = await Hive.openBox<ProductHiveModel>(Config.wishlistBox);
    Hive.box<ProductHiveModel>(Config.wishlistBox);
    await box.add(product);
    if (box.values.any((e) => e.id == product.id)) {
      HttpController.snackBarService(
        isError: false,
        message: "Added wishlist",
        ctx: content,
      );
    }
  }

  static void removeWishlist(int id, BuildContext context) async {
    var box = await Hive.openBox<ProductHiveModel>(Config.wishlistBox);

    final key = box.keys.firstWhere(
      (k) => box.get(k)?.id == id,
      orElse: () => null,
    );

    if (key != null) {
      await box.delete(key); // ✅ delete by key
      HttpController.snackBarService(
        isError: false,
        message: "Removed from wishlist",
        ctx: context,
      );
    } else {
      HttpController.snackBarService(
        isError: true,
        message: "Not found in wishlist",
        ctx: context,
      );
    }
  }
}
