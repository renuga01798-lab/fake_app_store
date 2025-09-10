import 'package:fake_store_app/cart_list_screen/model/cart_list_model.dart';
import 'package:fake_store_app/cart_list_screen/view/widget/cart_container_widget.dart';
import 'package:fake_store_app/home_screen/model/product_hive_model.dart';
import 'package:fake_store_app/product_view_screen/controller/product_view_controller.dart';
import 'package:fake_store_app/product_view_screen/view/widget/product_screen_header.dart';
import 'package:fake_store_app/theme_controller.dart';
import 'package:flutter/material.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  List<CartListModel> cartList = [];
  double subTotal = 0;
  double discount = 10;
  double total = 0;

  @override
  void initState() {
    getCartList();

    super.initState();
  }

  void getCartList() async {
    cartList = await ProductViewController.getCartList();
    amountCalculation();
    setState(() {});
  }

  void amountCalculation() {
    for (int i = 0; i < cartList.length; i++) {
      subTotal = subTotal + cartList[i].price;
    }
    total = subTotal / 10;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: cartList.isNotEmpty
          ? Column(
              children: [
                const SizedBox(
                  height: 20,
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20,
                  ),
                  child: ProductScreenHeader(),
                ),
                const SizedBox(
                  height: 20,
                ),
                Expanded(
                  child: ListView.separated(
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: CartContainerWidget(
                            productDetails: cartList[index]),
                      );
                    },
                    separatorBuilder: (context, i) {
                      return const SizedBox(
                        height: 20,
                      );
                    },
                    itemCount: cartList.length,
                  ),
                ),
                const SizedBox(
                  height: 5,
                ),
                Container(
                  height: 200,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    // ThemeController.containerPrimaryColor,
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(20),
                      topLeft: Radius.circular(20),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        const SizedBox(
                          height: 20,
                        ),
                        Row(
                          children: [
                            Text(
                              "Sub Total:",
                              style: ThemeController.textTheme(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const Spacer(),
                            Text(
                              subTotal.toString(),
                              style: ThemeController.textTheme(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            )
                          ],
                        ),
                        const SizedBox(
                          height: 25,
                        ),
                        Row(
                          children: [
                            Text(
                              "Discount:",
                              style: ThemeController.textTheme(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const Spacer(),
                            Text(
                              discount.toString(),
                              style: ThemeController.textTheme(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            )
                          ],
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        const Divider(
                          thickness: 0.5,
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Row(
                          children: [
                            Text(
                              "Total:",
                              style: ThemeController.textTheme(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const Spacer(),
                            Text(
                              total.toStringAsFixed(2),
                              style: ThemeController.textTheme(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            )
          : Center(
              child: Text(
                "Empty",
                style: ThemeController.textTheme(
                  fontSize: 20,
                  color: Colors.grey,
                ),
              ),
            ),
    );
  }
}
