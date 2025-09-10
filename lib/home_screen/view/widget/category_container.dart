import 'package:fake_store_app/theme_controller.dart';
import 'package:flutter/material.dart';

class CategoryContainer extends StatelessWidget {
  final String categoryName;
  final VoidCallback onTap;
  final Color backgroundColor;
  final Color textColor;
  const CategoryContainer({
    super.key,
    required this.categoryName,
    required this.onTap,
    required this.backgroundColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(
            10,
          ),
        ),
        child: Padding(
          padding:
              const EdgeInsets.only(left: 20, right: 20, top: 5, bottom: 5),
          child: Center(
            child: Text(
              categoryName,
              style: ThemeController.textTheme(
                fontSize: 15,
                color: textColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
