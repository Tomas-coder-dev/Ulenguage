import 'package:flutter/material.dart';
import '../../core/colors.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const sfPro = 'SF Pro Display';
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 18),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Logo sobre mancha mejorada
                  Hero(
                    tag: 'app_logo',
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CustomPaint(
                          size: const Size(220, 170),
                          painter: _NiceBlobPainter(color: AppColors.primary),
                        ),
                        Container(
                          width: 110,
                          height: 110,
                          alignment: Alignment.center,
                          child: Image.network(
                            'https://res.cloudinary.com/dd5phul5v/image/upload/v1750397736/LOGOTIPO_2.0_xhl3l4.png',
                            fit: BoxFit.contain,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 44),
                  const Text(
                    "Bienvenido a",
                    style: TextStyle(
                      color: Colors.black87,
                      fontSize: 18,
                      fontFamily: sfPro,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  RichText(
                    text: const TextSpan(
                      children: [
                        TextSpan(
                          text: 'U',
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w900,
                            fontSize: 32,
                            letterSpacing: 0.5,
                            fontFamily: sfPro,
                          ),
                        ),
                        TextSpan(
                          text: 'Lenguage',
                          style: TextStyle(
                            color: Color(0xFFE84848),
                            fontWeight: FontWeight.w900,
                            fontSize: 32,
                            letterSpacing: 0.5,
                            fontFamily: sfPro,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 7),
                  const Text(
                    "Tu traductor de lenguas originarias",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF969696),
                      fontSize: 15,
                      fontFamily: sfPro,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 44),
                  Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 46,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: AppColors.primaryForeground,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              elevation: 0,
                              textStyle: const TextStyle(
                                fontFamily: sfPro,
                                fontWeight: FontWeight.bold,
                                fontSize: 17,
                              ),
                            ),
                            onPressed: () {
                              Navigator.pushReplacementNamed(context, '/login');
                            },
                            child: const Text(
                              "Iniciar",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 17,
                                fontFamily: sfPro,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: SizedBox(
                          height: 46,
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              side: BorderSide(
                                color: AppColors.primary,
                                width: 1.5,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              foregroundColor: AppColors.primary,
                              backgroundColor: Colors.white,
                              textStyle: const TextStyle(
                                fontFamily: sfPro,
                                fontWeight: FontWeight.w600,
                                fontSize: 17,
                              ),
                            ),
                            onPressed: () {
                              Navigator.pushReplacementNamed(
                                context,
                                '/register',
                              );
                            },
                            child: const Text(
                              "Registrarte",
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 17,
                                fontFamily: sfPro,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Mancha orgánica mejorada y centrada con sombra sutil y forma fluida
class _NiceBlobPainter extends CustomPainter {
  final Color color;
  _NiceBlobPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;

    // Forma "blob" orgánica, asimétrica y suave
    final path = Path();
    path.moveTo(size.width * 0.15, size.height * 0.65);
    path.cubicTo(
      -size.width * 0.07,
      size.height * 0.15,
      size.width * 0.16,
      -size.height * 0.08,
      size.width * 0.60,
      size.height * 0.08,
    );
    path.cubicTo(
      size.width * 1.08,
      size.height * 0.18,
      size.width * 0.95,
      size.height * 0.88,
      size.width * 0.72,
      size.height * 1.00,
    );
    path.cubicTo(
      size.width * 0.48,
      size.height * 1.18,
      size.width * 0.29,
      size.height * 1.00,
      size.width * 0.15,
      size.height * 0.65,
    );

    // Sombra suave y realista
    canvas.drawShadow(path, Colors.black.withAlpha(45), 12, false);

    // Mancha roja
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_NiceBlobPainter oldDelegate) => false;
}
