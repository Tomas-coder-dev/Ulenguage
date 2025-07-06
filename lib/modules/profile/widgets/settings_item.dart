import 'package:flutter/material.dart';
import '../../../core/colors.dart';

class SettingsItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final Color? color;

  const SettingsItem({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: color ?? AppColors.primary, size: 27),
      title: Text(
        title,
        style: TextStyle(
          color: color ?? AppColors.foreground,
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: onTap,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
      hoverColor: AppColors.primary.withAlpha(18),
      splashColor: AppColors.primary.withAlpha(35),
    );
  }
}
