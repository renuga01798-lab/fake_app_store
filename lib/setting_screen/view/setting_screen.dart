import 'package:fake_store_app/setting_screen/controller/setting_screen_controller.dart';
import 'package:fake_store_app/theme_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  bool isLightMode = true;
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SettingScreenController>(context);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(
              height: 25,
            ),
            Center(
              child: Text(
                "Setting",
                style: ThemeController.textTheme(
                  fontSize: 25,
                  fontWeight: FontWeight.w600,
                  color: provider.isLightMode ? Colors.black : Colors.white,
                ),
              ),
            ),
            const SizedBox(
              height: 40,
            ),
            content(
              "Language",
              Text(
                "English",
                style: ThemeController.textTheme(
                  fontSize: 16,
                  color: provider.isLightMode ? Colors.black : Colors.white,
                ),
              ),
              provider.isLightMode,
            ),
            const SizedBox(
              height: 30,
            ),
            content(
              "Light Mode",
              Switch(
                value: provider.isLightMode,
                onChanged: (data) {
                  setState(() {
                    provider.changeTheme();
                  });
                },
                focusColor: Colors.white,
                activeTrackColor: ThemeController.primaryColor,
              ),
              provider.isLightMode,
            ),
            const SizedBox(
              height: 30,
            ),
            content(
              "Help center",
              Icon(
                Icons.arrow_forward_ios,
                size: 20,
                color: provider.isLightMode ? Colors.black : Colors.white,
              ),
              provider.isLightMode,
            ),
            const SizedBox(
              height: 35,
            ),
            content(
              "Teams and Conditions",
              Icon(
                Icons.arrow_forward_ios,
                size: 20,
                color: provider.isLightMode ? Colors.black : Colors.white,
              ),
              provider.isLightMode,
            ),
          ],
        ),
      ),
    );
  }

  Widget content(String label, Widget widget, bool isLightMode) {
    return Row(
      children: [
        Text(
          label,
          style: ThemeController.textTheme(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: isLightMode ? Colors.black : Colors.white,
          ),
        ),
        const Spacer(),
        widget,
      ],
    );
  }
}
