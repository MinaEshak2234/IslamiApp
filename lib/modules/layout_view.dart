import 'package:flutter/material.dart';
import 'package:islami2/core/constants/app_assets.dart';
import 'package:islami2/core/theme/app_colors.dart';
import 'package:islami2/modules/ahadeth/ahadeth_view.dart';
import 'package:islami2/modules/quran/quran_view.dart';
import 'package:islami2/modules/radio/radio_view.dart';
import 'package:islami2/modules/sebha/sebha_view.dart';
import 'package:islami2/modules/time/time_view.dart';
import 'package:islami2/modules/widgets/custom_bottom_nav_bar_item.dart';

class LayoutView extends StatefulWidget {
  static const String routeName = "layout";

  const LayoutView({super.key});

  @override
  State<LayoutView> createState() => _LayoutViewState();
}

class _LayoutViewState extends State<LayoutView> {
  int selectedIndex = 0;

  List<Widget> screens = [
    QuranView(),
    AhadethView(),
    SebhaView(),
    RadioView(),
    TimeView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        backgroundColor: AppColors.primaryColor,
        type: BottomNavigationBarType.fixed,
        selectedIconTheme: IconThemeData(color: AppColors.white),
        unselectedIconTheme: IconThemeData(color: AppColors.secondaryColor),
        selectedItemColor: AppColors.white,
        unselectedItemColor: AppColors.secondaryColor,
        showUnselectedLabels: false,
        items: [
          BottomNavigationBarItem(
            icon: CustomBottomNavBarItem(
              icnPath: AppAssets.quranIcn,
              isSelected: selectedIndex == 0,
            ),
            label: "Quran",
          ),
          BottomNavigationBarItem(
            icon: CustomBottomNavBarItem(
              icnPath: AppAssets.ahadethIcn,
              isSelected: selectedIndex == 1,
            ),
            label: "Ahadeth",
          ),
          BottomNavigationBarItem(
            icon: CustomBottomNavBarItem(
              icnPath: AppAssets.sebhaicn,
              isSelected: selectedIndex == 2,
            ),
            label: "Sebha",
          ),
          BottomNavigationBarItem(
            icon: CustomBottomNavBarItem(
              icnPath: AppAssets.radioicn,
              isSelected: selectedIndex == 3,
            ),
            label: "Radio",
          ),
          BottomNavigationBarItem(
            icon: CustomBottomNavBarItem(
              icnPath: AppAssets.timeicn,
              isSelected: selectedIndex == 4,
            ),
            label: "Time",
          ),
        ],
      ),
    );
  }
}
