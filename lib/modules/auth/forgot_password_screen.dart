import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../core/colors.dart';

const String sfPro = 'SF Pro Display';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});
  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final emailController = TextEditingController();
  bool isLoading = false;

  Future<void> _resetPassword() async {
    setState(() => isLoading = true);
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(
        email: emailController.text.trim(),
      );
      if (!mounted) return;
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (ctx) => const _PasswordResetSentDialog(),
      );
    } on FirebaseAuthException catch (e) {
      _showSnackBar(e.message ?? 'Error al enviar el correo.');
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  void _showSnackBar(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    // Restricción de ancho estilo mobile/card, pero centrado verticalmente y con buen padding
    final isMobile = MediaQuery.of(context).size.width < 600;
    final double maxContentWidth = 400;

    return Scaffold(
      backgroundColor: Colors.white,
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                vertical: isMobile ? 40 : 64,
                horizontal: 0,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: isMobile ? double.infinity : maxContentWidth,
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: isMobile ? 18 : 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const _ForgotLogoHeader(),
                      const SizedBox(height: 28),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Olvidaste\ntu contraseña?",
                          style: const TextStyle(
                            fontFamily: sfPro,
                            fontWeight: FontWeight.w900,
                            fontSize: 29,
                            color: Colors.black,
                            height: 1.13,
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),
                      TextField(
                        controller: emailController,
                        keyboardType: TextInputType.emailAddress,
                        style: const TextStyle(
                          fontFamily: sfPro,
                          fontSize: 17,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                        decoration: InputDecoration(
                          hintText: "Ingresa tu correo",
                          hintStyle: const TextStyle(
                            fontFamily: sfPro,
                            color: Color(0xFFB0B0B0),
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(7),
                            borderSide: const BorderSide(
                              color: Color(0xFFE84848),
                              width: 1.4,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(7),
                            borderSide: const BorderSide(
                              color: Color(0xFFE84848),
                              width: 2,
                            ),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 20,
                            horizontal: 16,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 3),
                          child: Text(
                            "Ingresa tu correo asociado para verificar tu identidad",
                            style: const TextStyle(
                              fontSize: 14.2,
                              color: Color(0xFFB0B0B0),
                              fontFamily: sfPro,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: isLoading ? null : _resetPassword,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(7),
                            ),
                            textStyle: const TextStyle(
                              fontFamily: sfPro,
                              fontWeight: FontWeight.w700,
                              fontSize: 19,
                            ),
                            elevation: 0,
                          ),
                          child: isLoading
                              ? const CircularProgressIndicator(
                                  color: Colors.white,
                                )
                              : const Text("Ingresar"),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ForgotLogoHeader extends StatelessWidget {
  const _ForgotLogoHeader();

  @override
  Widget build(BuildContext context) {
    // Imagen de logo y mancha, más grande, bien centrada y separado del título
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 2.0),
          child: RichText(
            text: const TextSpan(
              children: [
                TextSpan(
                  text: 'U',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w900,
                    fontSize: 29,
                    fontFamily: sfPro,
                    letterSpacing: 0.5,
                  ),
                ),
                TextSpan(
                  text: 'Lenguage',
                  style: TextStyle(
                    color: Color(0xFFE84848),
                    fontWeight: FontWeight.w900,
                    fontSize: 29,
                    fontFamily: sfPro,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 18),
        Center(
          child: Stack(
            alignment: Alignment.center,
            children: [
              CustomPaint(
                size: const Size(230, 175),
                painter: _NiceBlobPainter(color: AppColors.primary),
              ),
              Container(
                width: 120,
                height: 120,
                alignment: Alignment.center,
                child: Image.network(
                  'https://res.cloudinary.com/dd5phul5v/image/upload/v1750397736/LOGOTIPO_2.0_xhl3l4.png',
                  fit: BoxFit.contain,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PasswordResetSentDialog extends StatelessWidget {
  const _PasswordResetSentDialog();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.background,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                CustomPaint(
                  size: const Size(100, 74),
                  painter: _NiceBlobPainter(color: AppColors.primary),
                ),
                Container(
                  width: 54,
                  height: 54,
                  alignment: Alignment.center,
                  child: Image.network(
                    'https://res.cloudinary.com/dd5phul5v/image/upload/v1750397736/LOGOTIPO_2.0_xhl3l4.png',
                    fit: BoxFit.contain,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              "¡Solicitud enviada!",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: sfPro,
                fontWeight: FontWeight.w900,
                fontSize: 24,
                color: Colors.black,
                height: 1.18,
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              "Te hemos enviado un correo con un enlace para restablecer tu contraseña.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: sfPro,
                fontWeight: FontWeight.w400,
                color: Color(0xFF444444),
                fontSize: 15.2,
              ),
            ),
            const SizedBox(height: 22),
            SizedBox(
              width: double.infinity,
              height: 44,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context); // Cierra el dialog
                  Navigator.pop(context); // Vuelve al login
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  textStyle: const TextStyle(
                    fontFamily: sfPro,
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                  ),
                  elevation: 0,
                ),
                child: const Text("Volver al inicio"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NiceBlobPainter extends CustomPainter {
  final Color color;
  const _NiceBlobPainter({required this.color});
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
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
    canvas.drawShadow(path, const Color.fromARGB(30, 0, 0, 0), 8, false);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_NiceBlobPainter oldDelegate) => false;
}
