import 'package:flutter/material.dart';

class LoadingOverlay extends StatelessWidget {
  final bool isLoading;
  final Widget child;

  const LoadingOverlay({
    super.key,
    required this.isLoading,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    if (!isLoading) return child;

    return Stack(
      children: [
        child,
        Positioned.fill(
          child: Container(
            // Color negro con ~30% opacidad usando .withAlpha()
            color: const Color(0xFF000000).withAlpha(77), // 77/255 ≈ 0.3
            child: const Center(child: CircularProgressIndicator()),
          ),
        ),
      ],
    );
  }
}
