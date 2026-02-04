import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app/core/routes/route_name.dart';
import 'package:restaurant_app/src/features/onboarding/onboarding_screen.dart';
import 'package:restaurant_app/src/features/splash/presentation/splash_screen.dart';
import 'package:restaurant_app/src/features/welcome/welcome_screen.dart';

class RouteConfig {
  static GoRouter goRouter = GoRouter(
    initialLocation: RouteNames.splashScreen,
    routes: [
      GoRoute(
        name: RouteNames.splashScreen,
        path: RouteNames.splashScreen,
        pageBuilder: (context, state) {
          return MaterialPage(child: SplashScreen());
        },
      ),
      GoRoute(
        name: RouteNames.welcomeScreen,
        path: RouteNames.welcomeScreen,
        pageBuilder: (context, state) {
          return MaterialPage(child: WelcomeScreen());
        },
      ),
      GoRoute(
        name: RouteNames.onboardingScreen,
        path: RouteNames.onboardingScreen,
        pageBuilder: (context, state) {
          return MaterialPage(child: OnboardingScreen());
        },
      ),
    ],
  );
}
