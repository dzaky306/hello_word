import 'package:flutter/material.dart';
import '../models/model_photos.dart';

class PageDetailPhoto extends StatelessWidget {
  final ModelPhotos photo;

  const PageDetailPhoto({super.key, required this.photo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Photo"),
        backgroundColor: Colors.greenAccent,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              photo.randomImage,
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                photo.title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text("ID: ${photo.id}"),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Text("Album ID: ${photo.albumId}"),
            ),
          ],
        ),
      ),
    );
  }
}