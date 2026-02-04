import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../common_widget_style/common_widgets/common_widgets.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// ------------------- Background Image -----------------------------
          Positioned.fill(
            child: Image.asset(
              "assets/images/welcome_bg.png",
              fit: BoxFit.cover,
            ),
          ),

          /// ---------------- Top Bar Logo ------------------------------------
          Positioned(
            top: 70.h,
            left: 150.w,
            right: 150.w,
            child: Image.asset(
              "assets/images/welcome_logo.png",
              width: 85.w,
              height: 70.h,
            ),
          ),

          /// ---------------- Primary Button ------------------------------
          Positioned(
            bottom: 90,
            left: 16,
            right: 16,
            child: CommonWidgets.primaryButton(
              context: context,
              title: "Log In",
              onPressed: () {},
            ),
          ),

          /// ----------- Don't have an account --------------------------------
          Positioned(
            bottom: 30.h,
            left: 16.w,
            right: 16.w,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Don't have an account?",
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    "Sign Up",
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: Color(0xFFDD3131),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
