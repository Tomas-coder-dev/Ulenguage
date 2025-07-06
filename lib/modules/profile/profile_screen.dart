import 'package:flutter/material.dart';
import '../../core/colors.dart';
import 'widgets/avatar_widget.dart';
import 'widgets/settings_item.dart';
import 'widgets/logout_button.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const userName = "Tomas Coder";
    const userEmail = "tomas.coder@email.com";
    const userAvatar = "assets/avatar.png";

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text('Mi Perfil'),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.emoji_events_outlined,
              color: AppColors.primary,
            ),
            tooltip: 'Logros',
            onPressed: () =>
                Navigator.of(context).pushNamed('/profile/achievements'),
          ),
          IconButton(
            icon: const Icon(Icons.edit, color: AppColors.primary),
            tooltip: 'Editar perfil',
            onPressed: () => Navigator.of(context).pushNamed('/profile/edit'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 24),
        children: [
          Center(child: AvatarWidget(avatarAsset: userAvatar, radius: 45)),
          const SizedBox(height: 17),
          Center(
            child: Text(
              userName,
              style: const TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
                fontSize: 22,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Center(
            child: Text(
              userEmail,
              style: const TextStyle(
                color: AppColors.mutedForeground,
                fontSize: 15.5,
              ),
            ),
          ),
          const SizedBox(height: 32),
          const Text(
            "Configuración",
            style: TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 10),
          SettingsItem(
            icon: Icons.edit,
            title: "Editar perfil",
            onTap: () => Navigator.of(context).pushNamed('/profile/edit'),
          ),
          SettingsItem(
            icon: Icons.lock,
            title: "Cambiar contraseña",
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Función próximamente")),
              );
            },
          ),
          SettingsItem(
            icon: Icons.language,
            title: "Idioma",
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Función próximamente")),
              );
            },
          ),
          SettingsItem(
            icon: Icons.help_outline,
            title: "Ayuda y soporte",
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Función próximamente")),
              );
            },
          ),
          const SizedBox(height: 12),
          const LogoutButton(),
        ],
      ),
    );
  }
}
