import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // <-- ¡Agrega este import!
import 'widgets/language_selector.dart';
import 'widgets/useful_phrases_section.dart';
import 'widgets/translate_result_card.dart';
import 'widgets/history_card.dart';
import '../../core/colors.dart';

class TranslateScreen extends StatefulWidget {
  const TranslateScreen({super.key});

  @override
  State<TranslateScreen> createState() => _TranslateScreenState();
}

class _TranslateScreenState extends State<TranslateScreen> {
  String sourceLang = 'es';
  String targetLang = 'qu';
  final textController = TextEditingController();
  String? translatedText;
  bool isTranslating = false;

  final Map<String, List<String>> usefulPhrases = {
    "Saludo": ["Hola", "Buenos días", "¿Cómo estás?"],
    "Dirección": ["¿Dónde está el baño?", "¿Cómo llego a la plaza?"],
  };

  final List<Map<String, String>> history = [
    {"from": "Buenos días", "to": "Allin p'unchay"},
    {"from": "Gracias", "to": "Sulpayki"},
  ];

  void swapLanguages() {
    setState(() {
      final temp = sourceLang;
      sourceLang = targetLang;
      targetLang = temp;
    });
  }

  Future<void> translate() async {
    setState(() {
      isTranslating = true;
    });
    await Future.delayed(const Duration(seconds: 1)); // Simula traducción
    setState(() {
      translatedText = textController.text.split('').reversed.join();
      isTranslating = false;
      history.insert(0, {
        "from": textController.text,
        "to": translatedText ?? "",
      });
    });
  }

  void _copyTranslation() {
    if (translatedText != null) {
      Clipboard.setData(
        ClipboardData(text: translatedText!),
      ); // <-- Ya no marca error
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Texto copiado")));
    }
  }

  void _listenTranslation() {
    // Implementa TTS si es necesario
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Traducir'),
        backgroundColor: AppColors.background,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Selectores de idioma
            Row(
              children: [
                Expanded(
                  child: LanguageSelector(
                    value: sourceLang,
                    onChanged: (String? v) {
                      if (v != null) setState(() => sourceLang = v);
                    },
                    label: "De",
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.swap_horiz, color: AppColors.primary),
                  onPressed: swapLanguages,
                  tooltip: "Intercambiar idiomas",
                ),
                Expanded(
                  child: LanguageSelector(
                    value: targetLang,
                    onChanged: (String? v) {
                      if (v != null) setState(() => targetLang = v);
                    },
                    label: "A",
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),

            // Textarea
            TextField(
              controller: textController,
              minLines: 3,
              maxLines: 7,
              decoration: const InputDecoration(
                labelText: "Texto a traducir",
                border: OutlineInputBorder(),
                fillColor: AppColors.card,
                filled: true,
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 14),

            // Botón traducir
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.translate),
                label: const Text("Traducir"),
                onPressed: textController.text.trim().isEmpty || isTranslating
                    ? null
                    : translate,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.primaryForeground,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Resultado de la traducción
            if (isTranslating)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: CircularProgressIndicator(color: AppColors.primary),
                ),
              ),
            if (translatedText != null && !isTranslating)
              TranslateResultCard(
                translation: translatedText!,
                onCopy: _copyTranslation,
                onListen: _listenTranslation,
              ),

            const SizedBox(height: 24),

            // Frases útiles
            Text(
              "Frases útiles",
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 8),
            ...usefulPhrases.entries.map(
              (cat) => UsefulPhrasesSection(
                category: cat.key,
                phrases: cat.value,
                onPhraseTap: (phrase) {
                  setState(() {
                    textController.text = phrase;
                    translatedText = null;
                  });
                },
              ),
            ),
            const SizedBox(height: 24),

            // Historial
            Text(
              "Historial",
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 8),
            ...history
                .take(4)
                .map(
                  (item) => HistoryCard(
                    fromText: item['from'] ?? '',
                    toText: item['to'] ?? '',
                    onFavorite: () {},
                  ),
                ),
          ],
        ),
      ),
    );
  }
}
