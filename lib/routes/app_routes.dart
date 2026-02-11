import 'package:ayurvedha/presentation/screens/home/patient_list_screen.dart';
import 'package:ayurvedha/presentation/screens/login/login_screen.dart';
import 'package:ayurvedha/presentation/screens/home/patient/add_patient_screen.dart';
import 'package:ayurvedha/presentation/screens/splash/splash_screen.dart';
import 'package:flutter/material.dart';

class AppRoutes {
  static const splash = '/';
  static const String login = '/login';
  static const String home = '/home';
  static const String addPatient = '/add-patient';

  static Map<String, WidgetBuilder> routes = {
    splash: (context) => const SplashScreen(),
    login: (context) => const LoginScreen(),
    home: (context) => const PatientListScreen(),
    addPatient: (context) => const AddPatientScreen(),
  };
}
