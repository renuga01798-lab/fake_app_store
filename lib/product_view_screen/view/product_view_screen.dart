import 'package:fake_store_app/cart_list_screen/model/cart_list_model.dart';
import 'package:fake_store_app/home_screen/model/product_details_model.dart';
import 'package:fake_store_app/home_screen/model/product_hive_model.dart';
import 'package:fake_store_app/product_view_screen/controller/product_view_controller.dart';
import 'package:fake_store_app/product_view_screen/view/widget/product_screen_header.dart';
import 'package:fake_store_app/product_view_screen/view/widget/produt_view_container_widget.dart';
import 'package:fake_store_app/product_view_screen/view/widget/select_size_widget.dart';
import 'package:fake_store_app/theme_controller.dart';
import 'package:flutter/material.dart';

class ProductViewScreen extends StatefulWidget {
  final ProductDetailsModel productDetails;

  const ProductViewScreen({
    super.key,
    required this.productDetails,
  });

  @override
  State<ProductViewScreen> createState() => _ProductViewScreenState();
}

class _ProductViewScreenState extends State<ProductViewScreen> {
  String selectedSize = " S ";
  int quantityCount = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 20,
              ),
              const ProductScreenHeader(),
              const SizedBox(
                height: 20,
              ),
              SizedBox(
                height: 300,
                width: MediaQuery.of(context).size.width,
                child: ProductViewContainerWidget(
                  products: widget.productDetails,
                  isFavorite: true,
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.productDetails.title,
                      style: ThemeController.textTheme(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(
                    width: 100,
                  ),
                  Text(
                    widget.productDetails.price.toString(),
                    style: ThemeController.textTheme(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  )
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                widget.productDetails.category,
                style: ThemeController.textTheme(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              SelectSizeWidget(
                quantityOnTap: (data) {
                  setState(() {
                    quantityCount = data;
                  });
                },
                onTap: (size) {
                  setState(() {
                    selectedSize = size;
                  });
                },
              ),
              const SizedBox(
                height: 20,
              ),
              Text(
                "Description",
                style: ThemeController.textTheme(
                  fontSize: 18,
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Text(
                widget.productDetails.description,
                style: ThemeController.textTheme(
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 0,
                ),
                child: SizedBox(
                  height: 50,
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
                      ProductViewController.addCard(
                        CartListModel(
                          id: widget.productDetails.id,
                          title: widget.productDetails.title,
                          price: widget.productDetails.price,
                          category: widget.productDetails.category,
                          description: widget.productDetails.description,
                          image: widget.productDetails.image,
                          size: selectedSize,
                          quantity: quantityCount,
                        ),
                        context,
                      );
                    },
                    child: Text(
                      "Add To Card",
                      style: ThemeController.textTheme(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        color: ThemeController.whiteColor,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
