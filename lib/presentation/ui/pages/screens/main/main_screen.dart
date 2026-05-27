// presentation/ui/pages/screens/main/main_screen.dart
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:nebula/data/services/local/sounds/sound_services.dart';
import 'package:nebula/helpers/on_tap_helper.dart';
import 'package:nebula/presentation/navigation/app_routes.dart';
import 'package:nebula/presentation/ui/pages/screens/main/ship_mode/ship_mood_screen.dart';
import 'package:nebula/presentation/ui/pages/screens/main/home/home_screen.dart';
import 'about/about_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _page = 0;
  final PageController _controller = PageController();

  bool _isSelected(int index) => _page == index;


  void _onTap(int index) {
    setState(() => _page = index);
    _controller.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  List<BottomNavigationBarItem> get items => [
    BottomNavigationBarItem(
      icon: _isSelected(0)
          ? Image.asset("assets/icons/home_icon.png", width: 30)
          : const Icon(Icons.home_outlined, size: 20, color: Colors.white70),
      label: "Home",
    ),
    BottomNavigationBarItem(
      icon: _isSelected(1)
          ? Image.asset("assets/icons/rocket_icon.png", width: 30)
          : const Icon(
              Icons.rocket_launch_outlined,
              size: 20,
              color: Colors.white70,
            ),
      label: "Ship Mode",
    ),
    BottomNavigationBarItem(
      icon: _isSelected(2)
          ? Image.asset("assets/icons/about_icon.png", width: 30)
          : const Icon(Icons.info_outline, size: 20, color: Colors.white70),
      label: "About",
    ),
  ];

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.black,

      /// 🔹 AppBar
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.settings, color: Colors.white70),
          onPressed: () => OnTapHelper.onTap(
            () => Navigator.pushNamed(context, AppRoutes.settings),
          ),
        ),
      ),



      body: PageView(
        controller: _controller,
        onPageChanged: (index) => setState(() => _page = index),
        children: [HomeScreen(), ShipModeScreen(), AboutScreen()],
      ),

      bottomNavigationBar: BottomNavigationBar(
        items: items,
        backgroundColor: Colors.black,
        currentIndex: _page,
        onTap: (index) => OnTapHelper.onTap(() => _onTap(index)),
      ),
    );
  }
}
