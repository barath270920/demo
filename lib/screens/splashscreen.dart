import 'package:demo/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rive/rive.dart' hide Image;
import 'package:sizer/sizer.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), () {
      Get.offNamed(AppRoutes.productListScreen); // Example route
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff454545), // Change to your app primary color
      body: Column(
        children: [
          SizedBox(
            width: 100.w,
            height: 100.h,
            child: Center(child: Image.asset("assets/app_logo.png", height: 150, width: 150)),
          ),
        ],
      ),

    );
  }
}
