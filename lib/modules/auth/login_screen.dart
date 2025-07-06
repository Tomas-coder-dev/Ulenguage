import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../core/colors.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool isLoading = false;
  bool obscurePassword = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> _signIn() async {
    setState(() => isLoading = true);
    try {
      final email = emailController.text.trim();
      final password = passwordController.text.trim();

      // Intenta hacer login con Firebase
      final userCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);
      final user = userCredential.user;

      if (user == null) {
        _showSnackBar('Error al iniciar sesión.');
        return;
      }

      // Si el correo no está verificado, muestra mensaje y no deja ingresar
      if (!user.emailVerified) {
        await FirebaseAuth.instance.signOut();
        _showSnackBar(
          'Debes verificar tu correo antes de iniciar sesión. '
          'Revisa tu bandeja de entrada o spam.',
        );
        return;
      }

      if (!mounted) return;
      Navigator.pushReplacementNamed(context, '/home');
    } on FirebaseAuthException catch (e) {
      String msg = 'Error al iniciar sesión';
      if (e.code == 'user-not-found') {
        msg = 'No existe una cuenta asociada a ese correo.';
      } else if (e.code == 'wrong-password') {
        msg = 'Contraseña incorrecta.';
      } else if (e.code == 'invalid-email') {
        msg = 'Correo inválido.';
      }
      _showSnackBar(msg);
    } catch (_) {
      _showSnackBar('Error al iniciar sesión');
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  void _showSnackBar(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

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
                  Align(
                    alignment: Alignment.centerLeft,
                    child: RichText(
                      text: const TextSpan(
                        style: TextStyle(fontFamily: sfPro),
                        children: [
                          TextSpan(
                            text: 'U',
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w900,
                              fontSize: 32,
                              fontFamily: sfPro,
                            ),
                          ),
                          TextSpan(
                            text: 'Lenguage',
                            style: TextStyle(
                              color: Color(0xFFE84848),
                              fontWeight: FontWeight.w900,
                              fontSize: 32,
                              fontFamily: sfPro,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 7),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Bienvenido de nuevo",
                      style: TextStyle(
                        color: Colors.black87,
                        fontSize: 19,
                        fontFamily: sfPro,
                        fontWeight: FontWeight.w400,
                        height: 1.2,
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Iniciar",
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 38,
                        color: Colors.black,
                        fontFamily: sfPro,
                        height: 1.0,
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  _CupertinoTextField(
                    controller: emailController,
                    hintText: "Ingresa tu correo",
                  ),
                  const SizedBox(height: 14),
                  _CupertinoTextField(
                    controller: passwordController,
                    hintText: "Ingresa tu contraseña",
                    obscureText: obscurePassword,
                    suffixIcon: IconButton(
                      icon: Icon(
                        obscurePassword
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: Colors.grey[600],
                      ),
                      onPressed: () {
                        setState(() => obscurePassword = !obscurePassword);
                      },
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: isLoading ? null : _signIn,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: AppColors.primaryForeground,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        textStyle: const TextStyle(
                          fontFamily: sfPro,
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                        elevation: 0,
                      ),
                      child: isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text("Ingresar"),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        Navigator.pushNamed(context, '/forgot-password');
                      },
                      child: const Text(
                        "¿Olvidaste tu contraseña?",
                        style: TextStyle(
                          color: Colors.black54,
                          fontWeight: FontWeight.w400,
                          fontSize: 13,
                          fontFamily: sfPro,
                        ),
                      ),
                    ),
                  ),
                  const Divider(height: 28),
                  const Text(
                    "Inicia con tus redes sociales",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                      fontFamily: sfPro,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: SocialButton(
                          onTap: () {},
                          color: const Color(0xFFA8A8A8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.network(
                                'https://res.cloudinary.com/dd5phul5v/image/upload/v1751786204/gmail_dn8bjy.png',
                                width: 32,
                                height: 32,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: SocialButton(
                          onTap: () {},
                          color: const Color(0xFFA8A8A8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                decoration: const BoxDecoration(
                                  color: Color(0xFF1877F3),
                                  shape: BoxShape.circle,
                                ),
                                width: 32,
                                height: 32,
                                child: Center(
                                  child: Text(
                                    "f",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: sfPro,
                                      fontSize: 27,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "¿No tienes una cuenta?",
                        style: TextStyle(fontSize: 16, fontFamily: sfPro),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacementNamed(context, '/register');
                        },
                        child: const Text(
                          "Regístrate",
                          style: TextStyle(
                            color: Color(0xFFE84848),
                            fontWeight: FontWeight.bold,
                            fontFamily: sfPro,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class SocialButton extends StatelessWidget {
  final Widget child;
  final VoidCallback onTap;
  final Color color;
  const SocialButton({
    super.key,
    required this.child,
    required this.onTap,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: Material(
        color: color,
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: onTap,
          child: Center(child: child),
        ),
      ),
    );
  }
}

class _CupertinoTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final bool obscureText;
  final Widget? suffixIcon;

  const _CupertinoTextField({
    required this.controller,
    required this.hintText,
    this.obscureText = false,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    const sfPro = 'SF Pro Display';
    return TextField(
      controller: controller,
      obscureText: obscureText,
      style: const TextStyle(
        fontSize: 16,
        fontFamily: sfPro,
        fontWeight: FontWeight.w500,
        color: Colors.black87,
      ),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(
          color: Colors.grey,
          fontFamily: sfPro,
          fontSize: 16,
        ),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 16,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFFE84848), width: 1.2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFFE84848), width: 2),
        ),
        suffixIcon: suffixIcon,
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
    canvas.drawShadow(path, const Color.fromARGB(45, 0, 0, 0), 12, false);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_NiceBlobPainter oldDelegate) => false;
}
