import 'package:flutter/material.dart';
import '../../../core/colors.dart';

class ScanActionBar extends StatelessWidget {
  final bool isScanning;
  final VoidCallback onScan;
  final String buttonText;
  final IconData icon;

  const ScanActionBar({
    super.key,
    required this.isScanning,
    required this.onScan,
    required this.buttonText,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.background.withAlpha((0.94 * 255).round()),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: ElevatedButton.icon(
                icon: Icon(icon),
                label: Text(isScanning ? "Procesando..." : buttonText),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.primaryForeground,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                onPressed: isScanning ? null : onScan,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
