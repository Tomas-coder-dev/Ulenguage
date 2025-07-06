import 'package:flutter/material.dart';
import '../../core/colors.dart';
import 'widgets/achievement_card.dart';

class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final achievements = [
      {
        "title": "Primer Escaneo",
        "description": "Escanea tu primer objeto o lugar.",
        "icon": "assets/ach_scan.png",
        "achieved": true,
      },
      {
        "title": "Explorador",
        "description": "Visita 10 lugares diferentes.",
        "icon": "assets/ach_explorer.png",
        "achieved": false,
      },
      {
        "title": "Cazador de Leyendas",
        "description": "Descubre 5 leyendas locales.",
        "icon": "assets/ach_legend.png",
        "achieved": true,
      },
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text('Mis logros'),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 18),
        itemCount: achievements.length,
        separatorBuilder: (context, index) => const SizedBox(height: 14),
        itemBuilder: (context, i) => AchievementCard(
          title: achievements[i]["title"] as String,
          description: achievements[i]["description"] as String,
          iconAsset: achievements[i]["icon"] as String,
          achieved: achievements[i]["achieved"] as bool,
        ),
      ),
    );
  }
}
