import 'package:flutter/material.dart';
import '../../../core/colors.dart';

class AvatarWidget extends StatelessWidget {
  final String avatarAsset;
  final double radius;

  const AvatarWidget({super.key, required this.avatarAsset, this.radius = 36});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: AppColors.primary.withAlpha(80), // 80 = ~31% opacidad
      backgroundImage: AssetImage(avatarAsset),
      onBackgroundImageError: (exception, stackTrace) {},
      child: avatarAsset.isEmpty
          ? Icon(Icons.person, size: radius, color: AppColors.primary)
          : null,
    );
  }
}
