import 'package:fake_store_app/home_screen/view/widget/content_container_widget.dart';
import 'package:fake_store_app/main_screen.dart';
import 'package:fake_store_app/theme_controller.dart';
import 'package:flutter/material.dart';

class ProductScreenHeader extends StatelessWidget {
  const ProductScreenHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        ContentContainerWidget(
          space: 10,
          borderRadius: 15,
          onTap: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => MainScreen(),
              ),
            );
          },
          widget: const Icon(Icons.arrow_back_ios_new_outlined),
        ),
        Text(
          "Details",
          style: ThemeController.textTheme(
            fontSize: 20,
          ),
        ),
        const SizedBox.shrink()
      ],
    );
  }
}
