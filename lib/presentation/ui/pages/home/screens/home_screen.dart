// presentation/ui/pages/home/screens/home_screen.dart
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _page = 0;
  bool _isSelected(int index) => _page == index;

  List<BottomNavigationBarItem> get items => [
    BottomNavigationBarItem(
      icon: _isSelected(0)
          ? Image.asset("assets/icons/home.png", width: 30)
          : Image.asset("assets/icons/home_inactive.png", width: 20),
      label: "Home",
    ),
    BottomNavigationBarItem(
      icon: _isSelected(_page)
          ? Image.asset("assets/icons/rocket.png", width: 30)
          : Image.asset("assets/icons/rocket_inactive.png", width: 20),
      label: "Search",
    ),
    BottomNavigationBarItem(
      icon: _isSelected(_page)
          ? Image.asset("assets/icons/ar.png", width: 30)
          : Image.asset("assets/icons/ar_inactive.png", width: 20),
      label: "Bookmark",
    ),
    BottomNavigationBarItem(
      icon: _isSelected(_page)
          ? Image.asset("assets/icons/settings.png", width: 30)
          : Image.asset("assets/icons/settings_inactive.png", width: 20),
      label: "Profile",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      bottomNavigationBar: BottomNavigationBar(
        items: items,
        backgroundColor: Colors.transparent,
        currentIndex: _page,
        onTap: (index) => setState(() => _page = index),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: const [
            Text(
              'Hi, Abdelrahman ',
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 8),

            Text(
              'Welcome to Nebula',
              style: TextStyle(color: Colors.white70, fontSize: 18),
            ),

            SizedBox(height: 30),

            NebulaCard(
              title: 'Night Sky View',
              subtitle: 'Explore stars & constellations',
              image:'assets/backgrounds/sky_view.png',
            ),

            SizedBox(height: 20),

            NebulaCard(
              title: 'Daily News',
              subtitle: 'Stay updated with the universe',
              image: 'assets/backgrounds/news.png',
            ),

            SizedBox(height: 20),

            NebulaCard(
              title: 'Library',
              subtitle: 'Your saved knowledge',
              image: 'assets/backgrounds/library.png',
            ),

            SizedBox(height: 20),

            NebulaCard(
              title: 'AR Mode (Soon)',
              subtitle: 'Experience space in real world',
              image: 'assets/backgrounds/ar.png',
            ),
          ],
        ),
      ),
    );
  }
}

class NebulaCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String image;

  const NebulaCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 220,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.6),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          fit: StackFit.expand,
          children: [
            /// 🖼️ Background Image
            Image.asset(image, fit: BoxFit.cover),

            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withOpacity(0.2),
                    Colors.black.withOpacity(0.7),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    subtitle,
                    style: const TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
