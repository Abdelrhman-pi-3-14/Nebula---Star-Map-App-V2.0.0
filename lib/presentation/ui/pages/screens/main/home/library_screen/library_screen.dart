// presentation/ui/pages/screens/main/home/library_screen/library_screen.dart

import 'package:flutter/material.dart';
import 'package:nebula/helpers/on_tap_helper.dart';
import 'package:nebula/presentation/navigation/app_routes.dart';

class LibraryScreen extends StatelessWidget {
  LibraryScreen({super.key});

  final List<SpaceCategory> categories = [
    SpaceCategory(
      title: "Constellations",
      icon: Icons.star_border,
      color: Colors.white,
    ),
    SpaceCategory(
      title: "Hubble Images Archive",
      icon: Icons.explore,
      color: Colors.pink,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Library"),
        backgroundColor: Colors.black,
      ),
      body: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            final category = categories[index];

            return CategoryCard(
              category: category,
              onTap: () {
                OnTapHelper.onTap(() {
                  if (category.title == "Hubble Images Archive") {
                    Navigator.pushNamed(context, AppRoutes.hubbileList);
                  } else if (category.title == "Constellations") {
                    Navigator.pushNamed(context, AppRoutes.constellations);
                  }
                });
              },
            );
          },
        ),
      ),
    );
  }
}

class CategoryCard extends StatelessWidget {
  final SpaceCategory category;
  final VoidCallback? onTap;

  const CategoryCard({super.key, required this.category, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [category.color.withOpacity(0.7), Colors.black],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(20),
        leading: Icon(category.icon, color: Colors.white, size: 30),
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
          OnTapHelper.onTap(() => onTap?.call());
        },
      ),
    );
  }
}

class SpaceCategory {
  final String title;
  final IconData icon;
  final Color color;

  const SpaceCategory({
    required this.title,
    required this.icon,
    required this.color,
  });
}
