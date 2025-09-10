import 'dart:convert';

import 'package:fake_store_app/cart_list_screen/view/cart_screen.dart';
import 'package:fake_store_app/config.dart';
import 'package:fake_store_app/home_screen/model/product_details_list_model.dart';
import 'package:fake_store_app/home_screen/model/product_details_model.dart';
import 'package:fake_store_app/home_screen/view/home_screen.dart';
import 'package:fake_store_app/http_controller.dart';
import 'package:fake_store_app/product_provider_controller.dart';
import 'package:fake_store_app/setting_screen/controller/setting_screen_controller.dart';
import 'package:fake_store_app/setting_screen/view/setting_screen.dart';
import 'package:fake_store_app/theme_controller.dart';
import 'package:fake_store_app/whish_list_screen/view/wishlist_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;
  List<ProductDetailsModel>? productDetails;

  @override
  void initState() {
    fetchProductDetails();

    super.initState();
  }

  void fetchProductDetails() async {
    var response = await HttpController.getApi(url: Config.productDetailsUrl);
    List<dynamic> data = jsonDecode(response.body);
    final products = data
        .map((e) => ProductDetailsModel.fromJson(e as Map<String, dynamic>))
        .toList();
    setState(() {
      productDetails = products;
    });
    final productProvider = Provider.of<ProductProviderController>(
      context,
      listen: false,
    );
    if (productDetails != null) {
      productProvider.addProducts(productDetails!);
    }
  }

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    List<Widget> screens = [
      HomeScreen(
        scaffoldKey: _scaffoldKey,
      ),
      const WishlistScreen(),
      const CartScreen(),
      const SettingScreen(),
    ];
    final provider = Provider.of<SettingScreenController>(context);
    double minPrice = 100;
    double maxPrice = 500;
    double cuttentValue = 0;
    return Scaffold(
      backgroundColor: provider.isLightMode ? Colors.white : Colors.black12,
      // key: _scaffoldKey,
      // endDrawer: Drawer(
      //   child: SafeArea(
      //     child: Padding(
      //       padding: const EdgeInsets.all(16.0),
      //       child: StatefulBuilder(builder: (context, setstate) {
      //         return Column(
      //           crossAxisAlignment: CrossAxisAlignment.start,
      //           children: [
      //             const Text("Filter",
      //                 style:
      //                     TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      //             const Divider(),

      //             const Text("Price Range"),
      //             RangeSlider(
      //               values: RangeValues(minPrice, maxPrice),
      //               min: 0,
      //               max: 1000,
      //               divisions: 20,
      //               labels: RangeLabels(
      //                 minPrice.toStringAsFixed(0),
      //                 maxPrice.toStringAsFixed(0),
      //               ),
      //               onChanged: (values) {
      //                 setState(() {
      //                   print("value:${values}");
      //                   minPrice = values.start;
      //                   maxPrice = values.end;
      //                 });
      //                 setstate;
      //               },
      //             ),

      //             const SizedBox(height: 20),

      //             const Text("Category"),
      //             Wrap(
      //               spacing: 8,
      //               children: [
      //                 FilterChip(
      //                   label: const Text("Clothes"),
      //                   selected: true,
      //                   onSelected: (_) {},
      //                 ),
      //                 FilterChip(
      //                   label: const Text("Shoes"),
      //                   selected: false,
      //                   onSelected: (_) {},
      //                 ),
      //                 FilterChip(
      //                   label: const Text("Electronics"),
      //                   selected: false,
      //                   onSelected: (_) {},
      //                 ),
      //               ],
      //             ),

      //             const Spacer(),

      //             // Apply Button
      //             SizedBox(
      //               width: double.infinity,
      //               child: ElevatedButton(
      //                 onPressed: () {
      //                   Navigator.pop(context); // close drawer
      //                   // apply filter logic here
      //                 },
      //                 child: const Text("Apply Filters"),
      //               ),
      //             )
      //           ],
      //         );
      //       }),
      //     ),
      //   ),
      // ),

      body: productDetails != null
          ? screens[currentIndex]
          : const Center(
              child: CircularProgressIndicator(
                color: ThemeController.primaryColor,
              ),
            ),
      bottomNavigationBar: Container(
        height: 60,
        color: provider.isLightMode ? Colors.white : Colors.black,
        child: Column(
          children: [
            const SizedBox(
              height: 10,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                bottomNavigationWidget(
                  0,
                  Icon(
                    Icons.home,
                    color: currentIndex == 0
                        ? ThemeController.primaryColor
                        : provider.isLightMode
                            ? Colors.black
                            : Colors.white,
                  ),
                  "Home",
                  currentIndex == 0
                      ? ThemeController.primaryColor
                      : provider.isLightMode
                          ? Colors.black
                          : Colors.white,
                ),
                bottomNavigationWidget(
                  1,
                  Icon(
                    Icons.list,
                    color: currentIndex == 1
                        ? ThemeController.primaryColor
                        : provider.isLightMode
                            ? Colors.black
                            : Colors.white,
                  ),
                  "Wishlist",
                  currentIndex == 1
                      ? ThemeController.primaryColor
                      : provider.isLightMode
                          ? Colors.black
                          : Colors.white,
                ),
                bottomNavigationWidget(
                  2,
                  Icon(
                    Icons.card_travel,
                    color: currentIndex == 2
                        ? ThemeController.primaryColor
                        : provider.isLightMode
                            ? Colors.black
                            : Colors.white,
                  ),
                  "Cart",
                  currentIndex == 2
                      ? ThemeController.primaryColor
                      : provider.isLightMode
                          ? Colors.black
                          : Colors.white,
                ),
                bottomNavigationWidget(
                  3,
                  Icon(
                    Icons.settings,
                    color: currentIndex == 3
                        ? ThemeController.primaryColor
                        : provider.isLightMode
                            ? Colors.black
                            : Colors.white,
                  ),
                  "Setting",
                  currentIndex == 3
                      ? ThemeController.primaryColor
                      : provider.isLightMode
                          ? Colors.black
                          : Colors.white,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget bottomNavigationWidget(
      int index, Widget icons, String label, Color color) {
    return InkWell(
      onTap: () {
        setState(() {
          currentIndex = index;
        });
      },
      child: Column(
        children: [
          icons,
          const SizedBox(
            height: 5,
          ),
          Text(
            label,
            style: ThemeController.textTheme(
              fontSize: 12,
              color: color,
            ),
          )
        ],
      ),
    );
  }
}
