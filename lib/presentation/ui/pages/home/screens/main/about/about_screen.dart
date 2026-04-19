// presentation/ui/pages/home/screens/main/about/about_screen.dart
import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          /// 🌌 Background
          Image.asset(
            'assets/backgrounds/about_background.jpg', 
            fit: BoxFit.cover,
          ),

          Container(
            color: Colors.black.withOpacity(0.30),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [

                  SizedBox(height: 200),


                  Text(
                    'About Nebula',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 20),

                  Text(
                    'Nebula is a scientific exploration app designed to make astrophysics and space navigation more accessible, interactive, and visually engaging. '
                    'It aims to become a reference tool for anyone interested in understanding the universe — whether you are a student, a developer, or simply someone curious about how space works. '
                    'This beta version is just the beginning, where we experiment with ideas, test features, and build the foundation of a powerful system that can simulate real-world space concepts in a simple and intuitive way.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),

                  SizedBox(height: 30),

                  Text(
                    'About the Company',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 16),

                  Text(
                    'Aboelhassan Industry is a personal initiative focused on solving complex scientific problems using code. '
                    'The vision is to build tools and systems that combine software engineering with physics, astronomy, and advanced scientific thinking. '
                    'We are passionate about creating scientific tools, simulations, and intelligent systems that help people explore, understand, and interact with the universe in new ways. '
                    'Nebula is one of the first steps toward that vision — a platform that blends technology with science to push the boundaries of learning and discovery.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),

                  SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}