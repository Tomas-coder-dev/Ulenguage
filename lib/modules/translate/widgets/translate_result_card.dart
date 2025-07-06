import 'package:flutter/material.dart';
import '../../../core/colors.dart';

class TranslateResultCard extends StatelessWidget {
  final String translation;
  final VoidCallback? onCopy;
  final VoidCallback? onListen;

  const TranslateResultCard({
    super.key,
    required this.translation,
    this.onCopy,
    this.onListen,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.card,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            Expanded(
              child: Text(
                translation,
                style: const TextStyle(
                  fontSize: 18,
                  color: AppColors.foreground,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.copy),
              onPressed: onCopy,
              tooltip: "Copiar",
            ),
            IconButton(
              icon: const Icon(Icons.volume_up),
              onPressed: onListen,
              tooltip: "Escuchar",
            ),
          ],
        ),
      ),
    );
  }
}
