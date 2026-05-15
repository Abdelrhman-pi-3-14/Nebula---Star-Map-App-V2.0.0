// presentation/ui/pages/home/screens/main/home/library_screen/stars/starts_detils.dart
import 'package:flutter/material.dart';
import 'package:nebula/data/remote/constaltions_model.dart';

class ConstellationDetailsScreen extends StatelessWidget {
  final ConstellationModel constellation;

  const ConstellationDetailsScreen({super.key, required this.constellation});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(constellation.englishName),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              constellation.image.url,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    constellation.englishName,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text("Latin: ${constellation.latinName}"),
                  Text("French: ${constellation.frenchName}"),
                  Text("Season: ${constellation.season}"),
                  Text("Area: ${constellation.areaDegrees}°"),
                  Text("Declination: ${constellation.declination}"),
                  Text("Right Ascension: ${constellation.rightAscension}"),
                  Text("Principal Star: ${constellation.principalStar}"),
                  Text("Quadrant: ${constellation.quadrant}"),
                  Text("Origin: ${constellation.nameOrigin}"),
                  const SizedBox(height: 200),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}