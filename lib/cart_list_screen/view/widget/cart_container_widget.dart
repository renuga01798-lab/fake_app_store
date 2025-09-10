import 'package:fake_store_app/cart_list_screen/model/cart_list_model.dart';
import 'package:fake_store_app/home_screen/model/product_hive_model.dart';
import 'package:fake_store_app/theme_controller.dart';
import 'package:flutter/material.dart';

class CartContainerWidget extends StatefulWidget {
  final CartListModel productDetails;
  const CartContainerWidget({
    super.key,
    required this.productDetails,
  });

  @override
  State<CartContainerWidget> createState() => _CartContainerWidgetState();
}

class _CartContainerWidgetState extends State<CartContainerWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: ThemeController.containerPrimaryColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 10,
        ),
        child: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                color: ThemeController.whiteColor,
                borderRadius: BorderRadius.circular(7),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Image.network(
                  widget.productDetails.image,
                  height: 50,
                  width: 60,
                ),
              ),
            ),
            const SizedBox(
              width: 10,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.productDetails.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: ThemeController.textTheme(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(
                    height: 7,
                  ),
                  Text(
                    "Size: ${widget.productDetails.size}",
                    style: ThemeController.textTheme(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    widget.productDetails.price.toString(),
                    style: ThemeController.textTheme(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
