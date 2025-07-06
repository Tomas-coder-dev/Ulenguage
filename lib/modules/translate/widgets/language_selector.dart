import 'package:flutter/material.dart';
import '../../../core/colors.dart';

class LanguageSelector extends StatelessWidget {
  final String value;
  final ValueChanged<String?> onChanged;
  final String label;

  const LanguageSelector({
    super.key,
    required this.value,
    required this.onChanged,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final langs = {
      'es': 'Español',
      'qu': 'Quechua',
      'ay': 'Aymara',
      'en': 'Inglés',
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: AppColors.mutedForeground,
            fontWeight: FontWeight.w500,
          ),
        ),
        Container(
          margin: const EdgeInsets.only(top: 4),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.secondary,
            borderRadius: BorderRadius.circular(14),
          ),
          child: DropdownButton<String>(
            isExpanded: true,
            value: value,
            underline: const SizedBox(),
            borderRadius: BorderRadius.circular(14),
            icon: const Icon(Icons.arrow_drop_down),
            items: langs.entries
                .map(
                  (e) => DropdownMenuItem(value: e.key, child: Text(e.value)),
                )
                .toList(),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}
