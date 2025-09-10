import 'package:fake_store_app/theme_controller.dart';
import 'package:flutter/material.dart';

class ContentContainerWidget extends StatelessWidget {
  final Widget widget;
  final double space;
  final double borderRadius;
  final VoidCallback? onTap;
  final Color color;

  const ContentContainerWidget({
    super.key,
    required this.widget,
    this.space = 15,
    this.borderRadius = 20,
    required this.onTap,
    this.color = ThemeController.containerPrimaryColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      highlightColor: Colors.transparent,
      hoverColor: Colors.transparent,
      focusColor: Colors.transparent,
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: Padding(
          padding: EdgeInsets.all(space),
          child: widget,
        ),
      ),
    );
  }
}
