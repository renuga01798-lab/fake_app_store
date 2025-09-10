import 'package:flutter/material.dart';

class SettingScreenController extends ChangeNotifier {
  bool isLightMode = true;
  bool getTheme() {
    return isLightMode;
  }

  void changeTheme() {
    isLightMode = !isLightMode;
    notifyListeners();
  }
}
