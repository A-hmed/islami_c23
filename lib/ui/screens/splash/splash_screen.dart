import 'package:flutter/material.dart';
import 'package:islami_c23/utils/app_assets.dart';
import 'package:islami_c23/utils/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 2), () {
      print("Future.delayed(Duration(seconds: 2)");
      Navigator.pushReplacement(context, AppRoutes.mainTabs);
    });

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Image.asset(AppAssets.splashScreen, fit: BoxFit.fill),
    );
  }
}
