import 'package:flutter/material.dart';

class LogoutButton extends StatelessWidget {
  const LogoutButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.logout, color: Colors.red, size: 27),
      title: const Text(
        "Cerrar sesión",
        style: TextStyle(color: Colors.red, fontWeight: FontWeight.w500),
      ),
      onTap: () {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Sesión cerrada")));
      },
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
      hoverColor: Colors.red.withAlpha(18),
      splashColor: Colors.red.withAlpha(35),
    );
  }
}
