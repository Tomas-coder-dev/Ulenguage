import 'package:flutter/material.dart';
import '../../../core/colors.dart';

class HistoryCard extends StatelessWidget {
  final String fromText;
  final String toText;
  final VoidCallback? onFavorite;

  const HistoryCard({
    super.key,
    required this.fromText,
    required this.toText,
    this.onFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.card,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      margin: const EdgeInsets.symmetric(vertical: 5),
      child: ListTile(
        leading: const Icon(Icons.history, color: AppColors.primary),
        title: Text(
          fromText,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
        subtitle: Text(toText),
        trailing: IconButton(
          icon: const Icon(Icons.favorite_border, color: AppColors.primary),
          onPressed: onFavorite,
        ),
      ),
    );
  }
}
