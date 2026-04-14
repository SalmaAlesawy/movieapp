import 'package:flutter/material.dart';
import 'package:movieapp/core/Routes/PageRouteNames.dart';
import 'package:movieapp/models/pages_model.dart';
import 'package:movieapp/modules/onboarding_screen/onBoardingPages.dart';

import '../../core/Theme/ColorPalette.dart';

class OnboardingPageDetails extends StatefulWidget {
  OnboardingPageDetails({
    super.key,
    required this.page,
    this.isFirst = true,
    required this.index,
    required this.isLast,
  });
  final PagesModel page;
  final bool isFirst;
  final bool isLast;
  int index = 0;
  static final PageController controller = OnBoardingPages.controller;
  @override
  State<OnboardingPageDetails> createState() => _OnboardingPageDetailsState();
}

class _OnboardingPageDetailsState extends State<OnboardingPageDetails> {
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        Positioned(
          top: 0,
          child: Image.asset(
            widget.page.imageBackGround,
            alignment: Alignment.center,
          ),
        ),
        Image.asset(widget.page.image),
        Container(
          decoration: BoxDecoration(
            color: ColorPalette.primaryColor,
            borderRadius: BorderRadius.horizontal(
              left: Radius.circular(20),
              right: Radius.circular(20),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  widget.page.title,
                  style: textTheme.headlineMedium?.copyWith(
                    color: ColorPalette.textColor,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
                Text(
                  widget.page.description,
                  style: textTheme.titleLarge?.copyWith(
                    color: Color.fromARGB(60, 255, 255, 255),
                    fontWeight: FontWeight.w400,
                  ),
                  textAlign: TextAlign.center,
                ),

                ElevatedButton(
                  onPressed: () {
                    widget.isLast == true
                        ? Navigator.pushNamed(
                            context,
                            PageRouteNames.loginScreen,
                          )
                        : OnboardingPageDetails.controller.nextPage(
                            duration: Duration(milliseconds: 600),
                            curve: Curves.easeInOut,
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
                  child: widget.isLast == true ? Text("Finish") : Text("Next"),
                ),
                widget.isFirst == false
                    ? ElevatedButton(
                        onPressed: () {
                          OnboardingPageDetails.controller.previousPage(
                            duration: Duration(milliseconds: 600),
                            curve: Curves.easeInOut,
                          );
                          setState(() {});
                        },
                        style: ButtonStyle(
                          backgroundColor: WidgetStatePropertyAll(
                            ColorPalette.primaryColor,
                          ),
                          foregroundColor: WidgetStatePropertyAll(
                            ColorPalette.yellow,
                          ),
                          textStyle: WidgetStatePropertyAll(
                            textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          padding: WidgetStatePropertyAll(EdgeInsets.all(12)),
                          shape: WidgetStatePropertyAll(
                            RoundedRectangleBorder(
                              side: BorderSide(
                                color: ColorPalette.yellow,
                                width: 2,
                              ),
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                        ),
                        child: Text("Back"),
                      )
                    : Placeholder(color: Colors.transparent, fallbackHeight: 0),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
