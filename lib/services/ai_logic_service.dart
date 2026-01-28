import 'dart:convert';
import 'dart:io';
import 'package:firebase_ai/firebase_ai.dart';
import 'dart:typed_data';

class AiLogicService {
  late final TemplateGenerativeModel _model; // Changed type

  AiLogicService() {
    print('AiLogicService initialized');
    _model = FirebaseAI.googleAI().templateGenerativeModel();
  }

  Future<Map<String, dynamic>> analyzeFood(File imageFile) async {
    final imageBytes = await imageFile.readAsBytes();
    final base64Image = base64Encode(imageBytes);

    try {
      final inputs = {
        'inline_images': [
          {'mime_type': 'image/jpeg', 'contents': base64Image},
        ],
      };

      final response = await _model.generateContent(
        'input-system-instructions', // This assumes 'input-system-instructions' is a defined template variable
        inputs: inputs,
      );

      final text = response.text;
      //print('AI Response Raw Text: $text'); // Debug log

      if (text == null) {
        throw Exception('No response from AI model');
      }

      // Clean up the response text (remove markdown blocks if present)
      final cleanText = text
          .replaceAll('```json', '')
          .replaceAll('```', '')
          .trim();

      return jsonDecode(cleanText) as Map<String, dynamic>;
    } catch (e) {
      throw Exception('Failed to analyze food: $e');
    }
  }
}
