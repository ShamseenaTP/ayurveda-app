import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SplashController extends ChangeNotifier {
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();

  Future<void> isLogin(BuildContext context) async {
    try {
      final isLoginStr = await secureStorage.read(key: "isLogin");
      final isLogin = isLoginStr == "true";

      if (!context.mounted) return;

      if (isLogin) {
        Navigator.pushReplacementNamed(context, "/home");
      } else {
        Navigator.pushReplacementNamed(context, "/login");
      }
    } catch (e) {
      debugPrint("Error during splash check: $e");
    }
  }
}
