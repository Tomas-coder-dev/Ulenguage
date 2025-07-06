import 'package:flutter/material.dart';
import '../../core/colors.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Puedes conectar con tu backend para traer notificaciones reales
    final notifications = [
      {
        'title': 'Bienvenido a la app',
        'description':
            'Gracias por registrarte. Empieza a explorar nuevas funciones.',
        'date': '2025-07-06',
      },
      {
        'title': 'Nuevo logro conseguido',
        'description': 'Has desbloqueado "Primer Escaneo". ¡Felicidades!',
        'date': '2025-07-05',
      },
      {
        'title': 'Actualización disponible',
        'description':
            'Hay una nueva versión de la app. ¡Actualiza para más funciones!',
        'date': '2025-07-03',
      },
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text('Notificaciones'),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        itemCount: notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, i) => ListTile(
          leading: const Icon(Icons.notifications, color: AppColors.primary),
          title: Text(
            notifications[i]['title'] as String,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(notifications[i]['description'] as String),
          trailing: Text(
            notifications[i]['date'] as String,
            style: const TextStyle(
              color: AppColors.mutedForeground,
              fontSize: 12,
            ),
          ),
        ),
      ),
    );
  }
}
