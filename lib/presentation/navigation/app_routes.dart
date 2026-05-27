// presentation/navigation/app_routes.dart
import 'package:flutter/material.dart';
import 'package:nebula/presentation/ui/pages/screens/first_screen/first_screen.dart';
import 'package:nebula/presentation/ui/pages/screens/main/home/library_screen/hubble/hubble_image_list_screen.dart';
import 'package:nebula/presentation/ui/pages/screens/main/home/library_screen/library_screen.dart';
import 'package:nebula/presentation/ui/pages/screens/main/home/library_screen/stars/starts_list.dart';
import 'package:nebula/presentation/ui/pages/screens/main/home/news_screen/news_screen.dart';
import 'package:nebula/presentation/ui/pages/screens/main/home/night_sky_view/night_sky_view_screen.dart';
import 'package:nebula/presentation/ui/pages/screens/main/main_screen.dart';
import 'package:nebula/presentation/ui/pages/screens/setting_screen.dart';

class AppRoutes {
  static const String home = '/home';
  static const String library = '/library';
  static const String hubbileList = '/hubble-list';
  static const String constellations = '/constellations';
  static const String news = '/news';
  static const String ar = '/ar';
  static const String nightSky = '/night-sky';
  static const String settings = '/settings';
  static const String firstScreen = '/first-screen';



static Map<String, WidgetBuilder> routes() {
    return {
      home: (context) => const MainScreen(),
      library: (context) =>  LibraryScreen(),
      hubbileList: (context) => const HubbleListScreen(),
      constellations : (context) => const ConstellationListScreen(),
      news: (context) =>  NewsScreen(),
      // ar: (context) => const ARScreen(),
      nightSky: (context) => NightSkyViewScreen(),
      settings: (context) => const SettingScreen(),
      firstScreen: (context) => const FirstScreen(),
 
    };
  }



}