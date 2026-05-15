// presentation/ui/pages/screens/main/main_screen.dart
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:nebula/data/services/local/sounds/sound_services.dart';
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
          icon: const Icon(Icons.menu),
          onPressed: () => _scaffoldKey.currentState?.openDrawer(),
        ),
      ),

      /// 🔹 Drawer
      drawer: Drawer(
        backgroundColor: Colors.black,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Colors.black),
              child: Lottie.asset("assets/lottie/stars.json", fit: BoxFit.fill),
            ),

            ListTile(
              leading: const Icon(Icons.home, color: Colors.white70),
              title: const Text(
                'Home',
                style: TextStyle(color: Colors.white70),
              ),
              onTap: () => {
                SoundManager.click(),
                _onTap(0),
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings, color: Colors.white70),
              title: const Text(
                'Settings',
                style: TextStyle(color: Colors.white70),
              ),
              onTap: () => {
                SoundManager.click(),
                Navigator.pushNamed(context, AppRoutes.settings),
              },
            ),
            ListTile(
              leading: const Icon(Icons.info, color: Colors.white70),
              title: const Text(
                'About',
                style: TextStyle(color: Colors.white70),
              ),
              onTap: () {
                SoundManager.click();
                 _onTap(2); },
            ),
          ],
        ),
      ),

      /// 🔥 PageView (SWIPE ENABLED)
      body: PageView(
        controller: _controller,
        onPageChanged: (index) => setState(() => _page = index),
        children: [HomeScreen(), ShipModeScreen(), AboutScreen()],
      ),

      /// 🔻 Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        items: items,
        backgroundColor: Colors.black,
        currentIndex: _page,
        onTap: _onTap,
      ),
    );
  }
}
