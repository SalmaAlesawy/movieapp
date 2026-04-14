import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../core/gen/assets.gen.dart';

class Customelevatedbutton extends StatelessWidget {
  final Color backGroundColor;
  final Color forGroundColor;
  final String buttonText;
  final void Function() onPressed;
  final bool withIcon;
  const Customelevatedbutton({
    super.key,
    required this.backGroundColor,
    required this.buttonText,
    required this.onPressed,
    required this.forGroundColor, this.withIcon=false,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ButtonStyle(
        shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
        padding: WidgetStatePropertyAll(EdgeInsets.all(12)),
        backgroundColor: WidgetStatePropertyAll(backGroundColor),
        foregroundColor: WidgetStatePropertyAll(forGroundColor),
      ),
      child: Row(
        spacing: 4,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          withIcon==true? Assets.icons.googleicn.svg():Placeholder(fallbackHeight: 0,fallbackWidth: 0,),
          Text(buttonText,style: TextStyle(fontSize:20,fontWeight: FontWeight.w400,fontFamily: "Roboto" ),),
        ],
      ),
    );
  }
}
