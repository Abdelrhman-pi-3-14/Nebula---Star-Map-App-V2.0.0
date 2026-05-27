// presentation/ui/pages/screens/main/home/home_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nebula/business_logic/cubit/settings_cubit/settings_cubit.dart';
import 'package:nebula/helpers/on_tap_helper.dart';
import 'package:nebula/presentation/navigation/app_routes.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 32),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: BlocBuilder<SettingsCubit, SettingsState>(
              builder: (context, state) {
                return Text(
                  'Hi, ${state.username}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Welcome to Nebula',
              style: TextStyle(color: Colors.white70, fontSize: 18),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                NebulaCard(
                  title: 'Night Sky View',
                  subtitle: 'Explore stars & constellations',
                  image: 'assets/backgrounds/sky_view.png',
                  onTap: () {
                    OnTapHelper.onTap(() {
                      Navigator.pushNamed(context, AppRoutes.nightSky);
                    });
                  },
                ),
                const SizedBox(height: 20),
                NebulaCard(
                  title: 'Daily News',
                  subtitle: 'Stay updated with the universe',
                  image: 'assets/backgrounds/news.png',
                  onTap: () {
                    OnTapHelper.onTap(
                      () => Navigator.pushNamed(context, AppRoutes.news),
                    );
                  },
                ),
                const SizedBox(height: 20),
                NebulaCard(
                  title: 'Library',
                  subtitle: 'Your saved knowledge',
                  image: 'assets/backgrounds/library.png',
                  onTap: () {
                    OnTapHelper.onTap(
                      () => Navigator.pushNamed(context, AppRoutes.library),
                    );
                  },
                ),
                const SizedBox(height: 20),
                NebulaCard(
                  title: 'AR Mode (Soon)',
                  subtitle: 'Experience space in real world',
                  image: 'assets/backgrounds/ar.png',
                  onTap: () {
                    OnTapHelper.onTap(
                      () => {},
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class NebulaCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String image;
  final VoidCallback onTap;

  const NebulaCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.image,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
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
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
