import 'package:fake_store_app/theme_controller.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HttpController {
  static void snackBarService({
    required bool isError,
    required String message,
    required BuildContext ctx,
    Duration duration = const Duration(seconds: 1),
  }) {
    var snackBar = SnackBar(
      backgroundColor: isError ? Colors.red : Colors.green,
      content: Text(
        message,
        style: ThemeController.textTheme(fontSize: 14, color: Colors.white),
      ),
      duration: duration,
    );
    ScaffoldMessenger.of(ctx).showSnackBar(snackBar);
  }

  static Future<http.Response> getApi({
    required String url,
  }) async {
    var apiData = await http.get(
      Uri.parse(url),
      headers: {
        'accept': 'application/json',
        'Content-type': 'Application/Json',
      },
    );

    return apiData;
  }
}
