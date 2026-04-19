// presentation/ui/pages/home/screens/main/home/library_screen/library_screen.dart
import 'package:flutter/material.dart';

class LibraryScreen extends StatelessWidget {
   LibraryScreen({super.key});

final List<SpaceCategory> categories = [
  SpaceCategory(title: "Planets", icon: Icons.public, color: Colors.blue),
  SpaceCategory(title: "Moons", icon: Icons.nightlight, color: Colors.grey),
  SpaceCategory(title: "Dwarf Planets", icon: Icons.circle, color: Colors.purple),
  SpaceCategory(title: "Asteroids", icon: Icons.grain, color: Colors.brown),
  SpaceCategory(title: "Comets", icon: Icons.auto_awesome, color: Colors.teal),
  SpaceCategory(title: "Stars", icon: Icons.star, color: Colors.amber),
  SpaceCategory(title: "Constellations", icon: Icons.star_border, color: Colors.white),
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Library"),
        backgroundColor: Colors.black,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return CategoryCard(category: categories[index]);
        },
      ),
    );
  }
}

class CategoryCard extends StatelessWidget {
  final SpaceCategory category;

  const CategoryCard({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [
            category.color.withOpacity(0.7),
            Colors.black,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(20),
        leading: Icon(
          category.icon,
          color: Colors.white,
          size: 30,
        ),
        title: Text(
          category.title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white),
        onTap: () {
          // TODO: navigate to category screen
        },
      ),
    );
  }
}




class SpaceCategory {
  final String title;
  final IconData icon;
  final Color color;

  SpaceCategory({
    required this.title,
    required this.icon,
    required this.color,
  });
}