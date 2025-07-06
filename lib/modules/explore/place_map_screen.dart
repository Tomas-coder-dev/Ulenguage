import 'package:flutter/material.dart';
import '../../core/colors.dart';

class PlaceMapScreen extends StatelessWidget {
  const PlaceMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Puedes integrar Google Maps, MapBox, o cualquier widget de mapa aquí.
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("Mapa de lugares"),
        backgroundColor: AppColors.background,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.map, size: 80, color: AppColors.primary),
            const SizedBox(height: 16),
            const Text(
              "Aquí iría el mapa de ubicación de los lugares.",
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 18),
            ElevatedButton.icon(
              icon: const Icon(Icons.arrow_back),
              label: const Text("Volver"),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.primaryForeground,
              ),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
    );
  }
}
