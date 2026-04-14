import 'package:flutter/material.dart';
import 'package:movieapp/core/Routes/PageRouteNames.dart';
import 'package:movieapp/modules/Authontication/forget_password_screen/ForgetPasswordScreen.dart';
import 'package:movieapp/modules/Authontication/login_screen/Login_screen.dart';
import 'package:movieapp/modules/Authontication/register_screen/Register_Screen.dart';
import 'package:movieapp/modules/layout/LayoutScreen.dart';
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
        return MaterialPageRoute(
          builder: (context) => OnBoardingPages(),
          settings: settings,
        );
      case PageRouteNames.loginScreen:
        return MaterialPageRoute(
          builder: (context) => LoginScreen(),
          settings: settings,
        );
      case PageRouteNames.registerScreen:
        return MaterialPageRoute(
          builder: (context) => RegisterScreen(),
          settings: settings,
        );
      case PageRouteNames.forgetPasswordScreen:
        return MaterialPageRoute(
          builder: (context) => Forgetpasswordscreen(),
          settings: settings,
        );
      case PageRouteNames.layoutScreen:
        return MaterialPageRoute(
          builder: (context) => Layoutscreen(),
          settings: settings,
        );
      default:
        return MaterialPageRoute(
          builder: (context) => Splashscreen(),
          settings: settings,
        );
    }
  }
}
