import 'package:flutter/material.dart';
import 'package:islami_c23/ui/screens/main_tabs/tabs/hadeth/hadeth_tab.dart';
import 'package:islami_c23/ui/screens/main_tabs/tabs/pary_times/pray_times_tab.dart';
import 'package:islami_c23/ui/screens/main_tabs/tabs/quran/quran_tab.dart';
import 'package:islami_c23/ui/screens/main_tabs/tabs/radio/radio_tab.dart';
import 'package:islami_c23/ui/screens/main_tabs/tabs/sebha/sebha_tab.dart';
import 'package:islami_c23/utils/app_assets.dart';
import 'package:islami_c23/utils/app_colors.dart';

class MainTabsScreen extends StatefulWidget {
  const MainTabsScreen({super.key});

  @override
  State<MainTabsScreen> createState() => _MainTabsScreenState();
}

class _MainTabsScreenState extends State<MainTabsScreen> {
  int selectedIndex = 0;
  List<Widget> tabs = [
    QuranTab(),
    HadethTab(),
    SebhaTab(),
    RadioTab(),
    PrayTimesTab(),

  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: tabs[selectedIndex],
      bottomNavigationBar: Theme(
        data: ThemeData(canvasColor: AppColors.gold),
        child: BottomNavigationBar(
          selectedItemColor: AppColors.white,
          unselectedItemColor: AppColors.black,
          currentIndex: selectedIndex,
          backgroundColor: AppColors.gold,
          onTap: (index){
            selectedIndex = index;
            setState(() {});
          },
          items: [
            buildNavItem(AppAssets.icQuran, "Quran", selectedIndex == 0),
            buildNavItem(AppAssets.icHadeth, "Hadeth", selectedIndex == 1),
            buildNavItem(AppAssets.icSebha, "Sebha", selectedIndex == 2),
            buildNavItem(AppAssets.icRadio, "Radio", selectedIndex == 3),
            buildNavItem(AppAssets.icPrayTimes, "Pray times", selectedIndex == 4),
          ],
        ),
      ),
    );
  }

  BottomNavigationBarItem buildNavItem(
    String imagePath,
    String title,
    bool selected,
  ) => BottomNavigationBarItem(
    icon: Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      decoration: BoxDecoration(
        color: selected
            ? AppColors.black.withValues(alpha: .6)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(66),
      ),
      child: ImageIcon(AssetImage((imagePath))),
    ),
    label: title,
  );
}
