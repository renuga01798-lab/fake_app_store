import 'package:fake_store_app/home_screen/controller/home_screen_controller.dart';
import 'package:fake_store_app/home_screen/model/product_details_model.dart';
import 'package:fake_store_app/home_screen/model/product_hive_model.dart';
import 'package:fake_store_app/home_screen/view/widget/product_container_widget.dart';
import 'package:fake_store_app/product_view_screen/view/product_view_screen.dart';
import 'package:fake_store_app/theme_controller.dart';
import 'package:flutter/material.dart';

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  List<ProductHiveModel> wishlist = [];
  @override
  void initState() {
    getWishlist();
    super.initState();
  }

  void getWishlist() async {
    wishlist = await HomeScreenController.getWishlist();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
        ),
        child: wishlist.isNotEmpty
            ? Column(
                children: [
                  const SizedBox(
                    height: 30,
                  ),
                  Center(
                    child: Text(
                      "My Wishlist",
                      style: ThemeController.textTheme(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  Expanded(
                      child: GridView.builder(
                    itemCount: wishlist.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 20,
                      crossAxisSpacing: 20,
                      childAspectRatio: 0.75,
                    ),
                    itemBuilder: (context, index) {
                      return ProductContainerWidget(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProductViewScreen(
                                productDetails: ProductDetailsModel(
                                  id: wishlist[index].id,
                                  title: wishlist[index].title,
                                  price: wishlist[index].price,
                                  category: wishlist[index].category,
                                  description: wishlist[index].description,
                                  image: wishlist[index].image,
                                ),
                              ),
                            ),
                          );
                        },
                        product: ProductDetailsModel(
                          id: wishlist[index].id,
                          title: wishlist[index].title,
                          price: wishlist[index].price,
                          category: wishlist[index].category,
                          description: wishlist[index].description,
                          image: wishlist[index].image,
                        ),
                        isWishlist: true,
                        favoriteOnTap: () {},
                        favorite: true,
                      );
                    },
                  ))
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
      ),
    );
  }
}
