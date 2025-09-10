import 'package:fake_store_app/cart_list_screen/model/cart_list_model.dart';
import 'package:fake_store_app/config.dart';
import 'package:fake_store_app/home_screen/model/product_hive_model.dart';
import 'package:fake_store_app/main_screen.dart';
import 'package:fake_store_app/product_provider_controller.dart';
import 'package:fake_store_app/setting_screen/controller/setting_screen_controller.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(ProductHiveModelAdapter());
  Hive.registerAdapter(CartListModelAdapter());
  await Hive.openBox<ProductHiveModel>(Config.wishlistBox);
  await Hive.openBox<CartListModel>(Config.cartlistBox);
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => SettingScreenController(),
        ),
        ChangeNotifierProvider(
          create: (context) => ProductProviderController(),
        ),
      ],
      child: const FakeStoreApp(),
    ),
  );
}

class FakeStoreApp extends StatelessWidget {
  const FakeStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: MainScreen(),
    );
  }
}
