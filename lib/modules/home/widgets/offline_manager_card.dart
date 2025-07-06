import 'package:flutter/material.dart';
import '../../../core/colors.dart';

class OfflineManagerCard extends StatelessWidget {
  final VoidCallback? onTap;

  const OfflineManagerCard({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.card,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        onTap: onTap,
        title: const Text(
          "Administrar contenido sin conexión",
          style: TextStyle(
            color: AppColors.foreground,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: const Text(
          "Gestiona tus paquetes de idiomas y mapas.",
          style: TextStyle(color: AppColors.mutedForeground, fontSize: 14),
        ),
        trailing: const Icon(Icons.chevron_right, color: AppColors.primary),
      ),
    );
  }
}
