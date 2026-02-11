import 'dart:convert';
import 'package:ayurvedha/core/constants/api_constant.dart';
import 'package:ayurvedha/presentation/screens/home/patient_list_screen.dart';
import 'package:ayurvedha/presentation/widgets/snack_bar_message.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class LoginController extends ChangeNotifier {
  bool isLoading = false;

  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();

  // Login
  Future<void> postLogin(
    String user,
    String password,
    BuildContext context,
  ) async {
    isLoading = true;
    notifyListeners();
    final url = Uri.parse('${Config.baseUrl}Login');
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: {'username': user, 'password': password},
      );
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        final String? token = data['token'] as String?;
        if (token == null || token.isEmpty) {
          showErrorSnackBar(context, "Token not found in response");
          isLoading = false;
          notifyListeners();
          return;
        }
        await secureStorage.write(key: 'token', value: token);
        await secureStorage.write(key: 'username', value: user);
        await secureStorage.write(key: 'password', value: password);
        await secureStorage.write(key: 'isLogin', value: 'true');
        isLoading = false;
        notifyListeners();
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => PatientListScreen()),
        );
      } else {
        isLoading = false;
        notifyListeners();
        final responseBody = json.decode(response.body);
        showErrorSnackBar(context, responseBody['message'] ?? 'Login failed');
      }
    } catch (e) {
      showErrorSnackBar(
        context,
        "An error occurred during login. Please try again.",
      );
    }
  }

  // Logout
  Future<void> logout(BuildContext context) async {
    try {
      await secureStorage.deleteAll();
      Navigator.pushReplacementNamed(context, "/login");
    } catch (e) {
      showErrorSnackBar(
        context,
        "An error occurred during logout. Please try again.",
      );
    }
  }
}
