import 'package:flutter/material.dart';
import '../../../core/colors.dart';

class AchievementCard extends StatelessWidget {
  final String title;
  final String description;
  final String iconAsset;
  final bool achieved;

  const AchievementCard({
    super.key,
    required this.title,
    required this.description,
    required this.iconAsset,
    this.achieved = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: achieved ? AppColors.primary.withAlpha(45) : AppColors.card,
      elevation: achieved ? 4 : 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: ListTile(
        leading: Image.asset(
          iconAsset,
          width: 38,
          height: 38,
          color: achieved ? AppColors.primary : AppColors.mutedForeground,
        ),
        title: Text(
          title,
          style: TextStyle(
            color: achieved ? AppColors.primary : AppColors.foreground,
            fontWeight: FontWeight.bold,
            fontSize: 15.5,
          ),
        ),
        subtitle: Text(
          description,
          style: TextStyle(
            color: achieved ? AppColors.primary : AppColors.mutedForeground,
            fontSize: 13.5,
          ),
        ),
        trailing: achieved
            ? const Icon(Icons.check_circle, color: AppColors.primary)
            : const Icon(Icons.lock_outline, color: AppColors.mutedForeground),
      ),
    );
  }
}
