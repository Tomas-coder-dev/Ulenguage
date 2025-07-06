import 'package:flutter/material.dart';

class CameraView extends StatelessWidget {
  const CameraView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: Colors.black12,
      alignment: Alignment.center,
      child: Icon(Icons.qr_code_scanner, color: Colors.black38, size: 160),
    );
  }
}
