import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app/core/routes/route_name.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer.periodic(const Duration(seconds: 3), (timer) {
      context.go(RouteNames.onboardingScreen);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          /// -------------Fill up full screen with BackgroundColor-------------
          Positioned.fill(
            child: Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(color: Color(0xFFDD3131)),
            ),
          ),

          /// --------------- centered the logo---------------------------------
          Positioned(
            child: Center(
              child: Image.asset(
                "assets/images/logo.png",
                width: 130.w,
                height: 106.h,
              ),
            ),
          ),

          /// ------------- Rectangle Image ------------------------------------
          Positioned(
            left: 0,
            bottom: -30,
            right: 180,
            child: Image.asset(
              "assets/images/rectangle.png",
              width: 247.w,
              height: 246.h,
            ),
          ),
        ],
      ),
    );
  }
}
