import 'package:flutter/material.dart';
import 'package:movieapp/core/Theme/ColorPalette.dart';

abstract class ThemeManager {
  static ThemeData getAppTheme(){
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: ColorPalette.primaryColor,
      textTheme: TextTheme(
          headlineMedium:TextStyle(
            fontSize: 36,
            color: ColorPalette.textColor,
            fontFamily: "inter",
            fontWeight: FontWeight.w500,
            fontStyle: FontStyle.normal
          ),
          titleLarge:TextStyle(
            fontSize: 20,
            color: ColorPalette.textColor,
            fontFamily: "inter",
            fontWeight: FontWeight.w600
          ),
          titleMedium:TextStyle(
            fontSize: 16,
            fontFamily: "Roboto",
            color: ColorPalette.textColor,
            fontWeight: FontWeight.w400
          ),
          labelLarge:TextStyle(
            fontSize: 14,
            color: ColorPalette.yellow
          )

      )


    );
  }
}