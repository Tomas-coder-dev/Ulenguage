import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../core/colors.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final nameController = TextEditingController();
  bool isLoading = false;
  bool obscurePassword = true;
  bool obscureConfirmPassword = true;
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    nameController.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => isLoading = true);
    try {
      final email = emailController.text.trim();
      final password = passwordController.text.trim();
      final name = nameController.text.trim();

      final userCred = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      await userCred.user?.updateDisplayName(name);

      if (!mounted) return;
      Navigator.pushReplacementNamed(context, '/home');
    } on FirebaseAuthException catch (e) {
      _showSnackBar(e.message ?? 'Error al registrar');
    } catch (_) {
      _showSnackBar('Error al registrar');
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  void _showSnackBar(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  String? _validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) return 'Escribe tu correo';
    final emailRegex = RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$");
    if (!emailRegex.hasMatch(value.trim())) return 'Correo inválido';
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.trim().isEmpty) return 'Escribe una contraseña';
    if (value.trim().length < 6) return 'Mínimo 6 caracteres';
    return null;
  }

  String? _validateConfirmPassword(String? value) {
    if (value == null || value.trim().isEmpty) return 'Confirma la contraseña';
    if (value.trim() != passwordController.text.trim()) return 'No coinciden';
    return null;
  }

  String? _validateName(String? value) {
    if (value == null || value.trim().isEmpty) return 'Escribe tu nombre';
    return null;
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
              child: Form(
                key: _formKey,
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
                        "Registrarte",
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 38,
                          color: Colors.black,
                          fontFamily: sfPro,
                          height: 1.0,
                          decoration: TextDecoration.underline,
                          decorationThickness: 1.2,
                          decorationColor: Colors.black,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    _CupertinoTextField(
                      controller: nameController,
                      hintText: "Ingresa tu nombre",
                      validator: _validateName,
                    ),
                    const SizedBox(height: 14),
                    _CupertinoTextField(
                      controller: emailController,
                      hintText: "Ingresa tu correo",
                      validator: _validateEmail,
                    ),
                    const SizedBox(height: 14),
                    _CupertinoTextField(
                      controller: passwordController,
                      hintText: "Crea tu contraseña",
                      obscureText: obscurePassword,
                      validator: _validatePassword,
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
                    const SizedBox(height: 14),
                    _CupertinoTextField(
                      controller: confirmPasswordController,
                      hintText: "Confirma tu contraseña",
                      obscureText: obscureConfirmPassword,
                      validator: _validateConfirmPassword,
                      suffixIcon: IconButton(
                        icon: Icon(
                          obscureConfirmPassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                          color: Colors.grey[600],
                        ),
                        onPressed: () {
                          setState(
                            () => obscureConfirmPassword =
                                !obscureConfirmPassword,
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: isLoading ? null : _register,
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
                            ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                            : const Text("Registrarse"),
                      ),
                    ),
                    const Divider(height: 32),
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
                          "¿Ya tienes una cuenta?",
                          style: TextStyle(fontSize: 16, fontFamily: sfPro),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pushReplacementNamed(context, '/login');
                          },
                          child: const Text(
                            "Inicia sesión",
                            style: TextStyle(
                              color: Color(0xFFE84848),
                              fontWeight: FontWeight.bold,
                              fontFamily: sfPro,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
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
  final String? Function(String?)? validator;

  const _CupertinoTextField({
    required this.controller,
    required this.hintText,
    this.obscureText = false,
    this.suffixIcon,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    const sfPro = 'SF Pro Display';
    return Padding(
      padding: const EdgeInsets.only(bottom: 3),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        validator: validator,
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
