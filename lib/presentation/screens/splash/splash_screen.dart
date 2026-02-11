import 'dart:ui';

import 'package:ayurvedha/controllers/splash_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    checkConnectionAndLogin();
  }

  Future<void> checkConnectionAndLogin() async {
    final splashController = Provider.of<SplashController>(
      context,
      listen: false,
    );
    await Future.delayed(const Duration(seconds: 3));
    await splashController.isLogin(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: Stack(
          children: [
            Container(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              decoration: const BoxDecoration(
                border: Border(),
                image: DecorationImage(
                  image: AssetImage("assets/images/image1.jpg"),
                  fit: BoxFit.fill,
                ),
              ),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                child: Container(color: Colors.black.withOpacity(0)),
              ),
            ),
            Center(
              child: Image.asset(
                "assets/logo/logo.png",
                height: 150,
                width: 140,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
