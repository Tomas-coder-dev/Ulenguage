import 'package:flutter/material.dart';
import '../../../core/colors.dart';

class UsefulPhrasesSection extends StatefulWidget {
  final String category;
  final List<String> phrases;
  final void Function(String phrase)? onPhraseTap;

  const UsefulPhrasesSection({
    super.key,
    required this.category,
    required this.phrases,
    this.onPhraseTap,
  });

  @override
  State<UsefulPhrasesSection> createState() => _UsefulPhrasesSectionState();
}

class _UsefulPhrasesSectionState extends State<UsefulPhrasesSection> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.card,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ExpansionTile(
        leading: const Icon(Icons.handshake, color: AppColors.primary),
        title: Text(
          widget.category,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.foreground,
          ),
        ),
        onExpansionChanged: (val) => setState(() => _open = val),
        initiallyExpanded: _open,
        children: widget.phrases
            .map(
              (phrase) => ListTile(
                title: Text(phrase),
                onTap: () {
                  widget.onPhraseTap?.call(phrase);
                },
              ),
            )
            .toList(),
      ),
    );
  }
}
