import 'package:fake_store_app/config.dart';
import 'package:fake_store_app/home_screen/controller/home_screen_controller.dart';
import 'package:fake_store_app/home_screen/model/product_details_model.dart';
import 'package:fake_store_app/home_screen/model/product_hive_model.dart';
import 'package:fake_store_app/home_screen/view/widget/category_widget.dart';
import 'package:fake_store_app/home_screen/view/widget/home_screen_header_widget.dart';
import 'package:fake_store_app/home_screen/view/widget/product_container_widget.dart';
import 'package:fake_store_app/product_provider_controller.dart';
import 'package:fake_store_app/product_view_screen/view/product_view_screen.dart';
import 'package:fake_store_app/theme_controller.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;
  const HomeScreen({super.key, required this.scaffoldKey});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 1;
  List<ProductDetailsModel> productList = [];
  List<ProductHiveModel> wishlist = [];
  String selectCategory = "All";
  String searchQuery = "";
  bool isFavorite = false;

  @override
  void initState() {
    getProductDetails();
    getWishlist();
    super.initState();
  }

  void getWishlist() async {
    wishlist = await HomeScreenController.getWishlist();

    setState(() {});
  }

  List<ProductDetailsModel> searchSortedList = [];
  List<ProductDetailsModel> menCategoryList = [];

  List<ProductDetailsModel> womenCategoryList = [];

  List<ProductDetailsModel> jewellerCategoryList = [];

  List<ProductDetailsModel> electronicsCategoryList = [];

  void getProductDetails() {
    final products =
        Provider.of<ProductProviderController>(context, listen: false);
    setState(() {
      productList.addAll(products.allProducts);
      for (int i = 0; i < productList.length; i++) {
        if (productList[i].category == "men's clothing") {
          menCategoryList.add(productList[i]);
        } else if (productList[i].category == "women's clothing") {
          womenCategoryList.add(productList[i]);
        } else if (productList[i].category == "jewelery") {
          jewellerCategoryList.add(productList[i]);
        } else if (productList[i].category == "electronics") {
          electronicsCategoryList.add(productList[i]);
        }
      }
    });
  }

  List<ProductDetailsModel> getCategoryList(String category) {
    switch (category) {
      case "All":
        return productList;
      case "Men":
        return menCategoryList;

      case "Women":
        return womenCategoryList;

      case "Electronics":
        return electronicsCategoryList;
      case "Jeweller":
        return jewellerCategoryList;

      default:
        return productList;
    }
  }

  bool getWishlistFavorite(int id) {
    for (int i = 0; i < wishlist.length; i++) {
      if (wishlist[i].id == id) {
        isFavorite = true;

        return true;
      }
    }
    return false;
  }

  double minPrice = 0;
  double maxPrice = 500;
  bool isFilter = false;
  @override
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 20,
                ),
                HomeScreenHeaderWidget(
                  isFilter: isFilter,
                  filterOnTap: () {
                    setState(() {
                      isFilter = !isFilter;
                    });
                    if (widget.scaffoldKey.currentState != null) {
                      widget.scaffoldKey.currentState!.openEndDrawer();
                    } else {
                      print("ERRRR");
                    }
                  },
                  scaffoldKey: widget.scaffoldKey,
                  onChanged: (value) {
                    setState(() {
                      searchQuery = value;
                    });
                  },
                ),
                const SizedBox(
                  height: 25,
                ),
                Row(
                  children: [
                    Text(
                      "Categories",
                      style: ThemeController.textTheme(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    selectCategory != "All" ||
                            searchQuery != "" ||
                            minPrice != 0 ||
                            maxPrice != 500
                        ? InkWell(
                            onTap: () {
                              setState(() {
                                searchQuery = "";
                                selectCategory = "All";
                                maxPrice = 0;
                                maxPrice = 500;
                              });
                            },
                            child: Text(
                              "Clear Filter",
                              style: ThemeController.textTheme(
                                fontSize: 14,
                                color: Colors.grey,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          )
                        : const SizedBox.shrink(),
                  ],
                ),
                const SizedBox(
                  height: 25,
                ),
                CategoryWidget(
                  onTap: (selectItem) {
                    setState(() {
                      selectCategory = selectItem;
                    });
                  },
                ),
                const SizedBox(
                  height: 25,
                ),
                Text(
                  "Products",
                  style: ThemeController.textTheme(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Expanded(
                  child: ValueListenableBuilder(
                      valueListenable:
                          Hive.box<ProductHiveModel>(Config.wishlistBox)
                              .listenable(),
                      builder: (context, Box<ProductHiveModel> box, _) {
                        final filteredProducts = getCategoryList(selectCategory)
                            .where((p) =>
                                p.title.toLowerCase().contains(searchQuery) &&
                                p.price >= minPrice &&
                                p.price <= maxPrice)
                            .toList();
                        return GridView.builder(
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 20,
                            crossAxisSpacing: 20,
                            childAspectRatio: 0.75,
                          ),
                          itemCount: filteredProducts.length,
                          // getCategoryList(selectCategory)
                          //     .where((p) =>
                          //         p.title.toLowerCase().contains(searchQuery))
                          //     .length,
                          itemBuilder: (context, index) {
                            // final filteredProducts = getCategoryList(selectCategory)
                            //     .where((p) =>
                            //         p.title.toLowerCase().contains(searchQuery))
                            //     .toList();
                            final product = filteredProducts[index];
                            final isFav = box.containsKey(product.id);
                            return ProductContainerWidget(
                              key: ValueKey(product.id),
                              favorite: isFavorite,
                              favoriteOnTap: () {
                                setState(
                                  () {
                                    isFavorite = !isFavorite;

                                    if (isFav
                                        // wishlist.any((e) =>
                                        //   e.id == filteredProducts[index].id)
                                        ) {
                                      HomeScreenController.removeWishlist(
                                          product.id, context);
                                    } else {
                                      HomeScreenController.addWishlist(
                                        ProductHiveModel(
                                          id: product.id,
                                          title: product.title,
                                          price: product.price,
                                          category: product.category,
                                          description: product.description,
                                          image: product.image,
                                        ),
                                        context,
                                      );
                                    }
                                  },
                                );
                              },
                              isWishlist: isFav,
                              // getWishlistFavorite(
                              //     getCategoryList(selectCategory)[index].id),
                              // wishlist.any((e) =>
                              //     e.id.toString() ==
                              //     getCategoryList(selectCategory)[index].id.toString()),
                              product: product,
                              //filteredProducts[index],
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ProductViewScreen(
                                      productDetails: product,
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        );
                      }),
                ),
              ],
            ),
          ),
          isFilter
              ? Positioned(
                  top: 80,
                  child: Container(
                    height: 500,
                    width: 300,
                    decoration: const BoxDecoration(color: Colors.white),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Filter",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Divider(),
                          const Text("Price Range"),
                          RangeSlider(
                            activeColor: ThemeController.primaryColor,
                            values: RangeValues(minPrice, maxPrice),
                            min: 0,
                            max: 500,
                            divisions: 5,
                            labels: RangeLabels(
                              minPrice.toStringAsFixed(0),
                              maxPrice.toStringAsFixed(0),
                            ),
                            onChanged: (values) {
                              setState(() {
                                minPrice = values.start;
                                maxPrice = values.end;
                              });
                            },
                          ),
                          const SizedBox(height: 20),
                          const Text("Category"),
                          Wrap(
                            spacing: 8,
                            children: [
                              FilterChip(
                                backgroundColor:
                                    ThemeController.containerPrimaryColor,
                                side: BorderSide.none,
                                selectedColor: ThemeController.primaryColor,
                                label: const Text("Men"),
                                selected: selectCategory == "Men",
                                onSelected: (value) {
                                  setState(() {
                                    if (value) {
                                      selectCategory = "Men";
                                    }
                                  });
                                },
                              ),
                              FilterChip(
                                backgroundColor:
                                    ThemeController.containerPrimaryColor,
                                side: BorderSide.none,
                                selectedColor: ThemeController.primaryColor,
                                label: const Text("Women"),
                                selected: selectCategory == "Women",
                                onSelected: (value) {
                                  setState(() {
                                    if (value) {
                                      selectCategory = "Women";
                                    }
                                  });
                                },
                              ),
                              FilterChip(
                                backgroundColor:
                                    ThemeController.containerPrimaryColor,
                                side: BorderSide.none,
                                selectedColor: ThemeController.primaryColor,
                                label: const Text("Electronics"),
                                selected: selectCategory == "Electronics",
                                onSelected: (value) {
                                  setState(() {
                                    if (value) {
                                      selectCategory = "Electronics";
                                    }
                                  });
                                },
                              ),
                              FilterChip(
                                side: BorderSide.none,
                                backgroundColor:
                                    ThemeController.containerPrimaryColor,
                                selectedColor: ThemeController.primaryColor,
                                label: const Text("jewelery"),
                                selected: selectCategory == "jewelery",
                                onSelected: (value) {
                                  setState(() {
                                    if (value) {
                                      selectCategory = "jewelery";
                                    }
                                  });
                                },
                              ),
                            ],
                          ),
                          const Spacer(),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: ThemeController.primaryColor,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              onPressed: () {
                                setState(() {
                                  isFilter = false;
                                });
                              },
                              child: Text(
                                "Apply Filters",
                                style: ThemeController.textTheme(),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                )
              : const SizedBox.shrink(),
        ],
      ),
    );
  }
}
