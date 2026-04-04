// presentation/navigation/app_routes.dart
import 'package:flutter/material.dart';
import 'package:nebula/presentation/ui/pages/home/screens/home_screen.dart';

class AppRoutes {
  static const String home = '/home';
  static const String details = '/details';
  static const String threeDScene = '/3d-scene';
  static const String settings = '/settings';


static Map<String, WidgetBuilder> routes() {
    return {
      home: (context) => const HomeScreen(),
 
    };
  }



}