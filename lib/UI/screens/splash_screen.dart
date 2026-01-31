import 'package:flutter/material.dart';
import '../Utilites/app_style.dart';
import '../Utilities/app_style.dart';
import 'screen_one.dart';

class SplashScreen extends StatefulWidget {
  static const routeName = "SplashScreen";
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacementNamed(context, ScreenOne.routeName);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.dartBlue,
      body: Center(child: Image.asset("assets/images/Group 6.png", width: 200)),
    );
  }
}
