import 'package:flutter/material.dart';
import '../../core/colors.dart';
import 'widgets/progress_card.dart';
import 'widgets/stat_card.dart';
import 'widgets/quick_action_card.dart';
import 'widgets/offline_manager_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Ejemplo de datos. En tu app real, estos vendrán de tu provider/BLoC/servicio.
    final String userName = "Jessica";
    final double progress = 0.6;
    final stats = [
      StatCardData(icon: Icons.language, value: "128", label: "Traducciones"),
      StatCardData(icon: Icons.map, value: "12", label: "Lugares Explorados"),
      StatCardData(
        icon: Icons.book,
        value: "34",
        label: "Traducciones Offline",
      ),
      StatCardData(
        icon: Icons.widgets, // Corregido: reemplaza cube por widgets
        value: "7",
        label: "Objetos Culturales",
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Bienvenido de vuelta,',
              style: TextStyle(
                color: AppColors.mutedForeground,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              '$userName!',
              style: const TextStyle(
                color: AppColors.foreground,
                fontWeight: FontWeight.bold,
                fontSize: 24,
                letterSpacing: 0.2,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications, color: AppColors.primary),
            onPressed: () {
              Navigator.pushNamed(context, '/notifications');
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          children: [
            // Quick Actions: Conectado y Paquetes Offline
            Row(
              children: const [
                Expanded(
                  child: QuickActionCard(
                    icon: Icons.wifi,
                    label: "Conectado",
                    isActive: true,
                  ),
                ),
                SizedBox(width: 14),
                Expanded(
                  child: QuickActionCard(
                    icon: Icons
                        .inventory_2, // Corregido: reemplaza package_rounded por inventory_2
                    label: "Paquetes Offline",
                    isActive: false,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),

            // Progreso Cultural Card
            ProgressCard(
              progress: progress,
              title: "Progreso Cultural",
              description: "¡Sigue explorando y aprendiendo!",
            ),
            const SizedBox(height: 18),

            // Stats 2x2 Grid
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: stats.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: 1.56,
              ),
              itemBuilder: (context, i) => StatCard(data: stats[i]),
            ),
            const SizedBox(height: 24),

            // Administrar contenido offline
            OfflineManagerCard(
              onTap: () {
                // Implementa navegación a la sección de gestión offline
              },
            ),
          ],
        ),
      ),
    );
  }
}
