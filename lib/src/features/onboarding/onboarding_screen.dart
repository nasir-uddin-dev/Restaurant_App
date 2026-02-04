import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app/core/routes/route_name.dart';
import 'package:restaurant_app/src/common_widget_style/common_widgets/common_widgets.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent),
      extendBodyBehindAppBar: true,
      body: PageView(
        controller: _pageController,
        children: [
          /// ------------------ Onboarding Screen 1----------------------------
          Stack(
            children: [
              /// ----------- Background image 1 ---------------------------------
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Image.asset(
                  "assets/images/onboarding_bg_1.png",
                  fit: BoxFit.fill,
                ),
              ),

              /// ------------ Onboarding Logo ---------------------------------
              Positioned(
                top: 70.h,
                left: 140.w,
                right: 140.h,
                child: Image.asset("assets/images/onboarding_logo.png",),
              ),

              /// --------------- Title ----------------------------------------
              Positioned(
                bottom: 200.h,
                left: 24.w,
                right: 24.w,
                child: Text(
                  textAlign: TextAlign.center,
                  "Order your favourite food\n& beverage",
                  style: TextStyle(
                    fontSize: 24.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),

              /// ---------------- Primary Button ------------------------------
              Positioned(
                bottom: 40,
                left: 16,
                right: 16,
                child: CommonWidgets.primaryButton(
                  context: context,
                  title: "Get Started",
                  onPressed: () {},
                ),
              ),
            ],
          ),

          /// ------------------- Onboarding Screen 2 --------------------------
          Stack(
            children: [
              /// ----------- Background image 2 ---------------------------------
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Image.asset(
                  "assets/images/onboarding_bg_2.png",
                  fit: BoxFit.fill,
                ),
              ),

              /// ------------ Onboarding Logo ---------------------------------
              Positioned(
                top: 70.h,
                left: 140.w,
                right: 140.h,
                child: Image.asset("assets/images/onboarding_logo.png"),
              ),

              /// --------------- Title ----------------------------------------
              Positioned(
                bottom: 200.h,
                left: 24.w,
                right: 24.w,
                child: Text(
                  textAlign: TextAlign.center,
                  "Order fresh vegetable and\ngrocery",
                  style: TextStyle(
                    fontSize: 24.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              /// ---------------- Primary Button ------------------------------
              Positioned(
                bottom: 40,
                left: 16,
                right: 16,
                child: CommonWidgets.primaryButton(
                  context: context,
                  title: "Get Started",
                  onPressed: () {
                    context.go(RouteNames.welcomeScreen);
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
