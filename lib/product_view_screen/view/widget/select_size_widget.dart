import 'package:fake_store_app/home_screen/view/widget/content_container_widget.dart';
import 'package:fake_store_app/theme_controller.dart';
import 'package:flutter/material.dart';

class SelectSizeWidget extends StatefulWidget {
  final Function(String) onTap;
  final Function(int) quantityOnTap;
  const SelectSizeWidget({
    super.key,
    required this.onTap,
    required this.quantityOnTap,
  });

  @override
  State<SelectSizeWidget> createState() => _SelectSizeWidgetState();
}

class _SelectSizeWidgetState extends State<SelectSizeWidget> {
  double borderRadius = 10;
  double space = 12;
  List<String> sizes = [" S ", " M ", " L ", " XL "];
  String selectedSize = " S ";
  int quantityCount = 1;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Select Size",
          style: ThemeController.textTheme(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return ContentContainerWidget(
                      onTap: () {
                        setState(() {
                          selectedSize = sizes[index];
                        });
                        widget.onTap(selectedSize);
                      },
                      space: space,
                      borderRadius: borderRadius,
                      color: selectedSize == sizes[index]
                          ? ThemeController.primaryColor
                          : ThemeController.containerPrimaryColor,
                      widget: Text(
                        sizes[index],
                        style: ThemeController.textTheme(
                          fontSize: 14,
                          color: selectedSize == sizes[index]
                              ? ThemeController.whiteColor
                              : ThemeController.blackColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    );
                  },
                  separatorBuilder: (context, index) {
                    return const SizedBox(
                      width: 10,
                    );
                  },
                  itemCount: sizes.length,
                ),
              ),
            ),
            const SizedBox(
              width: 20,
            ),
            ContentContainerWidget(
              onTap: null,
              space: 7,
              borderRadius: 10,
              widget: Row(
                children: [
                  ContentContainerWidget(
                    color: Colors.white,
                    space: 3,
                    borderRadius: 6,
                    widget: Text(
                      " - ",
                      style: ThemeController.textTheme(
                        fontSize: 30,
                      ),
                    ),
                    onTap: () {
                      setState(() {
                        if (quantityCount > 1) {
                          quantityCount--;
                        }
                      });
                      widget.quantityOnTap(quantityCount);
                    },
                  ),
                  const SizedBox(
                    width: 20,
                  ),
                  Text(
                    quantityCount.toString(),
                    style: ThemeController.textTheme(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(
                    width: 20,
                  ),
                  ContentContainerWidget(
                    color: Colors.white,
                    space: 3,
                    borderRadius: 6,
                    widget: Text(
                      " + ",
                      style: ThemeController.textTheme(
                        fontSize: 30,
                      ),
                    ),
                    onTap: () {
                      setState(() {
                        quantityCount++;
                      });
                      widget.quantityOnTap(quantityCount);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
        // Row(
        //   children: [
        //     ContentContainerWidget(
        //       onTap: widget.onTap,
        //       space: space,
        //       borderRadius: borderRadius,
        //       widget: Text(
        //         " S ",
        //         style: ThemeController.textTheme(
        //           fontSize: 14,
        //           fontWeight: FontWeight.w600,
        //         ),
        //       ),
        //     ),
        //     const SizedBox(
        //       width: 10,
        //     ),
        //     ContentContainerWidget(
        //       onTap: widget.onTap,
        //       space: space,
        //       borderRadius: borderRadius,
        //       widget: Text(
        //         " M ",
        //         style: ThemeController.textTheme(
        //           fontSize: 14,
        //           fontWeight: FontWeight.w600,
        //         ),
        //       ),
        //     ),
        //     const SizedBox(
        //       width: 10,
        //     ),
        //     ContentContainerWidget(
        //       onTap: widget.onTap,
        //       space: space,
        //       borderRadius: borderRadius,
        //       widget: Text(
        //         " L ",
        //         style: ThemeController.textTheme(
        //           fontSize: 14,
        //           fontWeight: FontWeight.w600,
        //         ),
        //       ),
        //     ),
        //     const SizedBox(
        //       width: 10,
        //     ),
        //     ContentContainerWidget(
        //       onTap: widget.onTap,
        //       space: space,
        //       borderRadius: borderRadius,
        //       widget: Text(
        //         " XL ",
        //         style: ThemeController.textTheme(
        //           fontSize: 14,
        //           fontWeight: FontWeight.w600,
        //         ),
        //       ),
        //     ),
        //     const Spacer(),
      ],
      //   )
      //  ],
    );
  }
}
