import 'package:flutter/material.dart';
import 'package:islami_c23/ui/screens/hadeth_details/hadeth_details_screen.dart';
import 'package:islami_c23/ui/screens/main_tabs/tabs/hadeth/hadeth_tab.dart';
import 'package:islami_c23/ui/screens/main_tabs/tabs/quran/sura_row.dart';
import 'package:islami_c23/ui/screens/sura_details/sura_details_screen.dart';

import '../ui/screens/main_tabs/main_tabs_screen.dart';

abstract final class AppRoutes {
  static Route mainTabs = MaterialPageRoute(
    builder: (context) {
      return MainTabsScreen();
    },
  );

  static Route suraDetails(SuraDM sura) {
    return MaterialPageRoute(
      builder: (context) {
        return SuraDetailsScreen(sura: sura);
      },
    );
  }

  static Route hadethDetails(HadethDM hadeth) {
    return MaterialPageRoute(
      builder: (context) {
        return HadethDetailsScreen(hadeth: hadeth);
      },
    );
  }
}
