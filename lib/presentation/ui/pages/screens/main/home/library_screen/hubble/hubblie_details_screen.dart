// presentation/ui/pages/home/screens/main/home/library_screen/hubble/hubblie_details_screen.dart

import 'package:flutter/material.dart';
import 'package:nebula/data/remote/hubble_images.dart';

class HubbleDetailsScreen extends StatelessWidget {
  final HubblePhotoModel photo;

  const HubbleDetailsScreen({super.key, required this.photo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(photo.title),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              photo.image.url, 
              width: double.infinity,
              fit: BoxFit.cover,
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    photo.title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    photo.description,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 20),

                  _infoRow("Date", photo.dateTaken),
                  _infoRow("Album", photo.albumName),
                  _infoRow("Size", "${photo.width} x ${photo.height}"),
                  _infoRow("License", photo.license),
                  _infoRow("Tags", photo.tags),
                ],
              ),
            ),
            SizedBox(height: 200),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        "$title: $value",
        style: const TextStyle(fontSize: 14),
      ),
    );
  }
}