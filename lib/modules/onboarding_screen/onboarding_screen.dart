import 'package:flutter/material.dart';
import 'package:movieapp/core/Routes/PageRouteNames.dart';
import 'package:movieapp/core/Theme/ColorPalette.dart';
import 'package:movieapp/core/constants/AppTexts.dart';

import '../../core/gen/assets.gen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}
class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Assets.images.moviesPosters.image(),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  AppTexts.onBoardingTitle1,
                  style: textTheme.headlineMedium?.copyWith(
                    color: ColorPalette.textColor,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
                Text(
                  AppTexts.onBoardingDesc1,
                  style: textTheme.titleLarge?.copyWith(
                    color: Color.fromARGB(60, 255, 255, 255),
                    fontWeight: FontWeight.w400,
                  ),
                  textAlign: TextAlign.center,
                ),

                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      PageRouteNames.onboardingPages
                    );
                  },
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(
                      ColorPalette.yellow,
                    ),
                    foregroundColor: WidgetStatePropertyAll(
                      ColorPalette.primaryColor,
                    ),
                    textStyle: WidgetStatePropertyAll(
                      textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    padding: WidgetStatePropertyAll(EdgeInsets.all(10)),
                    shape: WidgetStatePropertyAll(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                  child: Text("Explore Now"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
