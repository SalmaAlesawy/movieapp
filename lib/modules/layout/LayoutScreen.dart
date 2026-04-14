import 'package:flutter/material.dart';
import 'package:movieapp/core/Theme/ColorPalette.dart';
import 'package:movieapp/modules/layout/browse_screen/browse_screen.dart';
import 'package:movieapp/modules/layout/home_screen/home_screen.dart';
import 'package:movieapp/modules/layout/profile_screen/profile_screen.dart';
import 'package:movieapp/modules/layout/search_screen/search_screen.dart';
import '../../core/gen/assets.gen.dart';

class Layoutscreen extends StatefulWidget {
  const Layoutscreen({super.key});

  @override
  State<Layoutscreen> createState() => _LayoutscreenState();
}

class _LayoutscreenState extends State<Layoutscreen> {
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    List<Widget> screens = [
      HomeScreen(),
      SearchScreen(),
      BrowseScreen(),
      ProfileScreen(),
    ];
    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: Container(
        height: 90,
        margin: EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: ColorPalette.inputColor,
        ),
        child: BottomNavigationBar(
          enableFeedback: false,
          onTap: (value) {
            currentIndex = value;
            setState(() {});
          },
          currentIndex: currentIndex,
          type: BottomNavigationBarType.fixed,
          elevation: 0,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          backgroundColor: Colors.transparent,
          items: [
            BottomNavigationBarItem(
              icon: Assets.icons.homeUnselectedIcon.svg(),
              label: "",
              backgroundColor: Colors.transparent,
              activeIcon: Assets.icons.homeSelectedIcon.svg(),
            ),
            BottomNavigationBarItem(
              icon: Assets.icons.searchUnselectedIcn.svg(),
              label: "",
              activeIcon: Assets.icons.searchSelectedIcn.svg(),
            ),
            BottomNavigationBarItem(
              icon: Assets.icons.exploreUnselectedIcn.svg(),
              label: "",
              activeIcon: Assets.icons.exploreSelectedIcn.svg(),
            ),
            BottomNavigationBarItem(
              icon: Assets.icons.profielUnselectedIcn.svg(),
              label: "",
              activeIcon: Assets.icons.profielSelectedIcn.svg(),
            ),
          ],
        ),
      ),
    );
  }
}
