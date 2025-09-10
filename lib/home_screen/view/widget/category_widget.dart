import 'package:fake_store_app/home_screen/view/widget/category_container.dart';
import 'package:fake_store_app/home_screen/view/widget/content_container_widget.dart';
import 'package:fake_store_app/theme_controller.dart';
import 'package:flutter/material.dart';

class CategoryWidget extends StatefulWidget {
  final Function(String) onTap;

  const CategoryWidget({
    super.key,
    required this.onTap,
  });

  @override
  State<CategoryWidget> createState() => _CategoryWidgetState();
}

class _CategoryWidgetState extends State<CategoryWidget> {
  List<String> categories = ["All", "Men", "Women", "Electronics", "Jeweller"];
  String selectCategory = "All";
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 35,
      child: ListView.separated(
        separatorBuilder: (context, index) {
          return const SizedBox(
            width: 10,
          );
        },
        itemCount: 5,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return CategoryContainer(
            textColor: selectCategory == categories[index]
                ? ThemeController.whiteColor
                : ThemeController.blackColor,
            categoryName: categories[index],
            backgroundColor: selectCategory == categories[index]
                ? ThemeController.primaryColor
                : ThemeController.containerPrimaryColor,
            onTap: () {
              setState(() {
                selectCategory = categories[index];
              });
              widget.onTap(selectCategory);
            },
          );
        },
      ),
    );
  }
}
