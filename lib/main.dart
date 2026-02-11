import 'package:ayurvedha/controllers/login_controller.dart';
import 'package:ayurvedha/controllers/patient_list_controller.dart';
import 'package:ayurvedha/controllers/splash_controller.dart';
import 'package:ayurvedha/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => SplashController()),
        ChangeNotifierProvider(create: (context) => LoginController()),
        ChangeNotifierProvider(create: (context) => PatientListController()),
      ],
      child: MaterialApp(
        title: 'Ayurvedha',
        debugShowCheckedModeBanner: false,
        initialRoute: AppRoutes.splash,
        routes: AppRoutes.routes,
      ),
    );
  }
}
