import 'package:flutter/material.dart';
import 'package:movieapp/core/Routes/PageRouteNames.dart';
import 'package:movieapp/core/gen/assets.gen.dart';


class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 2), () {
      Navigator.pushReplacementNamed(context, PageRouteNames.onboardingScreen);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Assets.images.splashScreen.image() ,
    );
  }
}
