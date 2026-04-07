import 'package:flutter/material.dart';
import 'package:movieapp/core/Routes/PageRouteNames.dart';
import 'package:movieapp/modules/onboarding_screen/onBoardingPages.dart';
import 'package:movieapp/modules/onboarding_screen/onboarding_screen.dart';
import 'package:movieapp/modules/splash_screen/splashScreen.dart';

abstract class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case PageRouteNames.splash:
        return MaterialPageRoute(
          builder: (context) => Splashscreen(),
          settings: settings,
        );
      case PageRouteNames.onboardingScreen:
        return MaterialPageRoute(
          builder: (context) => OnboardingScreen(),
          settings: settings,
        );
      case PageRouteNames.onboardingPages:
        return MaterialPageRoute(builder: (context) => OnBoardingPages());
      default:
        return MaterialPageRoute(
          builder: (context) => Splashscreen(),
          settings: settings,
        );
    }
  }
}
