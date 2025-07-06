import 'package:flutter/material.dart';
import '../../../core/colors.dart';

class InfoCard extends StatelessWidget {
  final String text;

  const InfoCard({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.secondary.withAlpha((0.9 * 255).round()),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(17)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 15.5,
            color: AppColors.foreground,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
