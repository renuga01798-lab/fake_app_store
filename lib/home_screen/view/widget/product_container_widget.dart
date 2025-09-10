import 'package:fake_store_app/home_screen/controller/home_screen_controller.dart';
import 'package:fake_store_app/home_screen/model/product_details_model.dart';
import 'package:fake_store_app/home_screen/model/product_hive_model.dart';
import 'package:fake_store_app/theme_controller.dart';
import 'package:flutter/material.dart';

class ProductContainerWidget extends StatefulWidget {
  final VoidCallback? onTap;
  final ProductDetailsModel product;
  final bool isWishlist;
  final VoidCallback favoriteOnTap;
  final bool favorite;
  const ProductContainerWidget({
    super.key,
    required this.onTap,
    required this.product,
    required this.isWishlist,
    required this.favoriteOnTap,
    required this.favorite,
  });

  @override
  State<ProductContainerWidget> createState() => _ProductContainerWidgetState();
}

class _ProductContainerWidgetState extends State<ProductContainerWidget> {
  bool isFavorite = false;
  List<ProductHiveModel> wishlist = [];
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      setState(() {
        isFavorite = widget.isWishlist;
      });
    });
  }

  void setFavor() {
    setState(() {
      isFavorite = widget.isWishlist;
      print(isFavorite);
    });
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onTap,
      child: Container(
        //height: 20,
        // width: 160,
        decoration: BoxDecoration(
          color: ThemeController.containerPrimaryColor,
          borderRadius: BorderRadius.circular(
            20,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(
              height: 10,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Container(
                  // height: 160,
                  // width: 150,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(widget.product.image),
                      fit: BoxFit.cover,
                    ),
                    color: ThemeController.whiteColor,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Align(
                    alignment: Alignment.topRight,
                    child: InkWell(
                      onTap: widget.favoriteOnTap,
                      //  () {
                      //   setState(
                      //     () {
                      //       isFavorite = !isFavorite;
                      //       if (isFavorite) {
                      //         HomeScreenController.addWishlist(
                      //           ProductHiveModel(
                      //             id: widget.product.id,
                      //             title: widget.product.title,
                      //             price: widget.product.price,
                      //             category: widget.product.category,
                      //             description: widget.product.description,
                      //             image: widget.product.image,
                      //           ),
                      //           context,
                      //         );
                      //       } else {
                      //         HomeScreenController.removeWishlist(
                      //             widget.product.id);
                      //       }
                      //     },
                      //   );
                      // },
                      child: Container(
                        decoration: const BoxDecoration(
                          color: ThemeController.containerPrimaryColor,
                          shape: BoxShape.circle,
                          // border: Border.all(
                          //   width: 0.0,
                          // ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(5),
                          child: Icon(
                            widget.isWishlist
                                ? Icons.favorite
                                : Icons.favorite_border_outlined,
                            color:
                                widget.isWishlist ? Colors.red : Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Text(
                widget.product.title,
                style: ThemeController.textTheme(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Row(
              children: [
                const SizedBox(
                  width: 10,
                ),
                Text(
                  "Price -",
                  style: ThemeController.textTheme(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Text(
                  widget.product.price.toString(),
                  style: ThemeController.textTheme(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
          ],
        ),
      ),
    );
  }
}
