import 'package:fake_store_app/assets_controller.dart';
import 'package:fake_store_app/home_screen/model/product_details_model.dart';
import 'package:fake_store_app/theme_controller.dart';
import 'package:flutter/material.dart';

class ProductViewContainerWidget extends StatelessWidget {
  final ProductDetailsModel products;
  final bool isFavorite;
  const ProductViewContainerWidget({
    super.key,
    required this.isFavorite,
    required this.products,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
                    image: NetworkImage(products.image),
                    fit: BoxFit.cover,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Align(
                  alignment: Alignment.topRight,
                  child: InkWell(
                    onTap: () {},
                    child: Container(
                      decoration: BoxDecoration(
                        color: ThemeController.containerPrimaryColor,
                        shape: BoxShape.circle,
                        // border: Border.all(
                        //   width: 0.0,
                        // ),
                      ),
                      child: const Padding(
                        padding: EdgeInsets.all(5),
                        child: Icon(
                          Icons.favorite,
                          color: Colors.red,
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
          // Padding(
          //   padding: const EdgeInsets.only(left: 10),
          //   child: Text(
          //     "Tittle",
          //     style: ThemeController.textTheme(
          //       fontSize: 14,
          //       fontWeight: FontWeight.w600,
          //     ),
          //   ),
          // ),
          // const SizedBox(
          //   height: 10,
          // ),
          // Row(
          //   children: [
          //     const SizedBox(
          //       width: 10,
          //     ),
          //     Text(
          //       "Price",
          //       style: ThemeController.textTheme(
          //         fontSize: 14,
          //         fontWeight: FontWeight.w600,
          //       ),
          //     ),
          //     const SizedBox(
          //       width: 10,
          //     ),
          //     Text(
          //       "Price",
          //       style: ThemeController.textTheme(
          //         fontSize: 10,
          //       ),
          //     ),
          //   ],
          // ),
          // const SizedBox(
          //   height: 10,
          // ),
        ],
      ),
    );
  }
}
