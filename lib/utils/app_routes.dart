import 'package:flutter/material.dart';

import '../ui/screens/main_tabs_screen/main_tabs_screen.dart';

abstract final class AppRoutes {
  static Route mainTabs = MaterialPageRoute(
    builder: (context) {
      return MainTabsScreen();
    },
  );
}
