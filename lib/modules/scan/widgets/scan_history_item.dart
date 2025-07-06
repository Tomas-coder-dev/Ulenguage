import 'package:flutter/material.dart';
import '../../../core/colors.dart';

class ScanHistoryItem extends StatelessWidget {
  final String date;
  final String content;
  final VoidCallback? onTap;

  const ScanHistoryItem({
    super.key,
    required this.date,
    required this.content,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.card,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        onTap: onTap,
        leading: const Icon(Icons.qr_code, color: AppColors.primary),
        title: Text(
          content,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          date,
          style: const TextStyle(color: AppColors.mutedForeground),
        ),
        trailing: const Icon(Icons.chevron_right, color: AppColors.primary),
      ),
    );
  }
}
