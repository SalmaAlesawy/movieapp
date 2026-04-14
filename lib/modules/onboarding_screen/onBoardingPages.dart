import 'package:flutter/material.dart';
import 'package:movieapp/core/constants/AppTexts.dart';
import 'package:movieapp/models/pages_model.dart';

import '../../core/gen/assets.gen.dart';
import 'onBoardingPageDetails.dart';

class OnBoardingPages extends StatelessWidget {
  static final PageController controller=PageController();
  OnBoardingPages({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        controller: controller,
        itemCount: pagesList.length,
        itemBuilder: (context, index) {
          return OnboardingPageDetails(
            page: pagesList[index],
            isFirst: index == 0,
            isLast: index==pagesList.length-1,
            index: index,
          );
        },
      ),
    );
  }

  List<PagesModel> pagesList = [
    PagesModel(
        title: AppTexts.onBoardingTitle2,
        description: AppTexts.onBoardingDesc2,
        image: Assets.images.onboarding2.keyName,
        imageBackGround: Assets.images.onBoarding1.keyName

    ),
    PagesModel(
        title: AppTexts.onBoardingTitle3,
        description: AppTexts.onBoardingDesc3,
        image: Assets.images.theGodfather.keyName,
        imageBackGround: Assets.images.godFather.keyName
    ),
    PagesModel(
        title: AppTexts.onBoardingTitle4,
        description: AppTexts.onBoardingDesc4,
        image: Assets.images.badBoysRideOrDie.keyName,
        imageBackGround: Assets.images.badboysride.keyName
    ),
    PagesModel(
        title: AppTexts.onBoardingTitle5,
        description: AppTexts.onBoardingDesc5,
        image: Assets.images.drStrange.keyName,
        imageBackGround: Assets.images.drStrang.keyName
    ),
    PagesModel(
        title: AppTexts.onBoardingTitle6,
        description: "",
        image: Assets.images.a1917.keyName,
        imageBackGround: Assets.images.a1917SamMendes.keyName
    ),
  ];
}
