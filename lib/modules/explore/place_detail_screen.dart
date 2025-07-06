import 'package:flutter/material.dart';
import '../../core/colors.dart';

class PlaceDetailScreen extends StatelessWidget {
  final String name;
  final String description;
  final String imageAsset;

  const PlaceDetailScreen({
    super.key,
    required this.name,
    required this.description,
    required this.imageAsset,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: Text(name),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Image.asset(
              imageAsset,
              height: 220,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                height: 220,
                width: double.infinity,
                color: Colors.grey[200],
                child: const Icon(Icons.photo, size: 80, color: Colors.grey),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            name,
            style: const TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.bold,
              fontSize: 25,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            description,
            style: const TextStyle(
              color: AppColors.foreground,
              fontSize: 16.5,
              fontWeight: FontWeight.normal,
            ),
          ),
          const SizedBox(height: 24),
          // Puedes agregar aquí información adicional, mapas, horarios, etc.
        ],
      ),
    );
  }
}
