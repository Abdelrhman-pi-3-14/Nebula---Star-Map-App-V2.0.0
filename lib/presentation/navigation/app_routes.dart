// presentation/navigation/app_routes.dart
import 'package:flutter/material.dart';
import 'package:nebula/presentation/ui/pages/home/screens/main/home/library_screen/library_screen.dart';
import 'package:nebula/presentation/ui/pages/home/screens/main/home/news/news_screen.dart';
import 'package:nebula/presentation/ui/pages/home/screens/main/home/night_sky_view/night_sky_view_screen.dart';
import 'package:nebula/presentation/ui/pages/home/screens/main/main_screen.dart';
import 'package:nebula/presentation/ui/pages/home/screens/setting_screen.dart';

class AppRoutes {
  static const String home = '/home';
  static const String library = '/library';
  static const String news = '/news';
  static const String ar = '/ar';
  static const String nightSky = '/night-sky';
  static const String settings = '/settings';


static Map<String, WidgetBuilder> routes() {
    return {
      home: (context) => const MainScreen(),
      library: (context) =>  LibraryScreen(),
      news: (context) => const NewsScreen(),
      // ar: (context) => const ARScreen(),
      nightSky: (context) => const NightSkyViewScreen(),
      settings: (context) => const SettingScreen(),
 
    };
  }



}