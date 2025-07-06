import 'package:flutter/material.dart';
import 'scan_result_sheet.dart';
import 'widgets/scan_history_item.dart';
import '../../core/colors.dart';

class ScanHistoryScreen extends StatelessWidget {
  const ScanHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final history = [
      {
        'date': '2025-07-06',
        'content': 'Resultado 1: Código QR plaza principal',
      },
      {'date': '2025-07-05', 'content': 'Resultado 2: Código objeto cultural'},
      {'date': '2025-07-03', 'content': 'Resultado 3: Código de barras libro'},
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Historial de escaneos'),
        backgroundColor: AppColors.background,
        elevation: 0,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
        itemCount: history.length,
        separatorBuilder: (context, index) => const SizedBox(height: 10),
        itemBuilder: (context, i) => ScanHistoryItem(
          date: history[i]['date']!,
          content: history[i]['content']!,
          onTap: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
              ),
              builder: (context) =>
                  ScanResultSheet(result: history[i]['content']!),
            );
          },
        ),
      ),
    );
  }
}
