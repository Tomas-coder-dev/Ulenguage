import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'widgets/scan_action_bar.dart';
import 'scan_result_sheet.dart';
import '../../core/colors.dart';

class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  File? _imageFile;
  bool isProcessing = false;

  Future<void> _takePhoto() async {
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.camera,
    );
    if (pickedFile != null) {
      setState(() {
        _imageFile = File(pickedFile.path);
      });
      _processImage(_imageFile!);
    }
  }

  Future<void> _processImage(File image) async {
    setState(() => isProcessing = true);

    // OCR: Extrae texto de la imagen usando Google ML Kit
    final inputImage = InputImage.fromFile(image);
    final textRecognizer = TextRecognizer(script: TextRecognitionScript.latin);
    final RecognizedText recognizedText = await textRecognizer.processImage(
      inputImage,
    );
    await textRecognizer.close();

    final ocrText = recognizedText.text.trim();

    // IA Traducción: Simulación, reemplaza esto por tu API de traducción real.
    final translatedText = await _fakeTranslate(ocrText, target: 'en');

    if (!mounted) return;
    setState(() => isProcessing = false);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (context) => ScanResultSheet(
        result: ocrText.isEmpty
            ? 'No se detectó texto en la imagen.'
            : 'Texto detectado: "$ocrText"\nTraducción: "$translatedText"',
      ),
    );
  }

  // Simulación. Sustituye por tu llamada a IA/Backend real.
  Future<String> _fakeTranslate(String text, {String target = 'en'}) async {
    await Future.delayed(const Duration(seconds: 1));
    if (text.isEmpty) return '';
    // Aquí podrías llamar a una API o modelo local/remoto, etc.
    return "[Traducción demo de: $text]";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Escanear objeto'),
        backgroundColor: AppColors.background,
        elevation: 0,
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: _imageFile != null
                ? Image.file(_imageFile!, fit: BoxFit.cover)
                : Container(
                    color: Colors.black12,
                    alignment: Alignment.center,
                    child: Icon(
                      Icons.photo_camera,
                      color: Colors.black38,
                      size: 160,
                    ),
                  ),
          ),
          if (isProcessing)
            Container(
              color: Colors.black.withAlpha(120),
              child: const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              ),
            ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: ScanActionBar(
              isScanning: isProcessing,
              onScan: _takePhoto,
              buttonText: _imageFile == null
                  ? "Tomar foto"
                  : "Volver a tomar foto",
              icon: Icons.photo_camera,
            ),
          ),
        ],
      ),
    );
  }
}
