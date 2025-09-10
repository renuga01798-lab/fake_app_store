import 'package:fake_store_app/assets_controller.dart';
import 'package:fake_store_app/home_screen/view/widget/content_container_widget.dart';
import 'package:fake_store_app/theme_controller.dart';
import 'package:flutter/material.dart';

class HomeScreenHeaderWidget extends StatefulWidget {
  final Function(String) onChanged;
  final VoidCallback filterOnTap;
  final GlobalKey<ScaffoldState> scaffoldKey;
  final bool isFilter;
  const HomeScreenHeaderWidget({
    super.key,
    required this.onChanged,
    required this.scaffoldKey,
    required this.filterOnTap,
    required this.isFilter,
  });

  @override
  State<HomeScreenHeaderWidget> createState() => _HomeScreenHeaderWidgetState();
}

class _HomeScreenHeaderWidgetState extends State<HomeScreenHeaderWidget> {
  bool isFilter = false;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ContentContainerWidget(
          space: 10,
          borderRadius: 12,
          onTap: widget.filterOnTap,
          // () {
          //   setState(() {
          //     isFilter = !isFilter;
          //   });
          //   if (widget.scaffoldKey.currentState != null) {
          //     widget.scaffoldKey.currentState!.openEndDrawer();
          //   } else {
          //     print("ERRRR");
          //   }
          // },
          widget: widget.isFilter
              ? const Icon(Icons.filter_alt)
              : const Icon(Icons.filter_alt_off_rounded),
        ),
        const SizedBox(
          width: 10,
        ),
        Expanded(
          child: Container(
            height: 48,
            decoration: BoxDecoration(
              color: ThemeController.containerPrimaryColor,
              // border: Border.all(
              //   color: Colors.black,

              // ),
              borderRadius: BorderRadius.circular(
                12,
              ),
            ),
            child: TextFormField(
              cursorColor: ThemeController.blackColor,
              onChanged: widget.onChanged,
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.fromLTRB(15, 15, 18, 18),
                border: InputBorder.none,
                focusedBorder: InputBorder.none,
                enabledBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset(
                    AssetsController.searchImageUrl,
                    height: 10,
                    width: 10,
                  ),
                ),
                // prefixIconConstraints: BoxConstraints(
                //   maxHeight: 50,
                //   maxWidth: 50,
                //   minHeight: 50,
                //   minWidth: 50,
                // ),
              ),
            ),
          ),
        )
      ],
    );
  }
}
