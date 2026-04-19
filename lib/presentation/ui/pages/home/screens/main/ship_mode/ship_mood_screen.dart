// presentation/ui/pages/home/screens/main/ship_mode/ship_mood_screen.dart
import 'package:flutter/material.dart';
import 'package:nebula/data/services/remote/solar_system_services.dart';

class ShipModeScreen extends StatelessWidget {
  ShipModeScreen({super.key});

  final SolarSystemServices solar = SolarSystemServices();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          /// 🌌 Background Image
          Image.asset(
            'assets/backgrounds/ship_mode_background.png',
            fit: BoxFit.cover,
          ),

          Container(color: Colors.black.withOpacity(0.6)),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Ship Mode (Soon)',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 16),

                    Text(
                      'Ship Mode is an upcoming experience where you will be able to explore and simulate the vast universe as closely as possible to reality. '
                      'Our goal is to recreate the known universe using scientific principles, allowing you to understand how space navigation works in a simple and intuitive way. '
                      'You will learn how spacecraft move, how gravity affects trajectories, and how distances between planets and stars are calculated, all while interacting with a visually immersive environment. '
                      'This mode is designed to make complex astrophysics concepts feel natural and engaging, giving you the sense of actually piloting a ship through space while staying as scientifically accurate as we can.',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                        height: 1.5,
                      ),
                    ),

                    ButtonTheme(
                      child: ElevatedButton(
                        onPressed: () {
                          solar.fetchSolarSystemData();
                        },
                        child: Text('Explore Ship Mode'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
