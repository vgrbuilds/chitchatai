import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiService {
  static const String _apiKey = 'AIzaSyA1c4oYlHsQo-rPr6m6xag_xljil9nXrwU';
  late final GenerativeModel _model;

  GeminiService() {
    _model = GenerativeModel(
      model: 'gemini-pro',
      apiKey: _apiKey,
      generationConfig: GenerationConfig(
        temperature: 0.7,
        topK: 40,
        topP: 0.95,
        maxOutputTokens: 150,
      ),
      safetySettings: [
        SafetySetting(HarmCategory.harassment, HarmBlockThreshold.none),
        SafetySetting(HarmCategory.hateSpeech, HarmBlockThreshold.none),
        SafetySetting(HarmCategory.sexuallyExplicit, HarmBlockThreshold.none),
        SafetySetting(HarmCategory.dangerousContent, HarmBlockThreshold.none),
      ],
    );
  }

  Future<String> sendMessage(String userMessage) async {
    try {
      final systemPrompt = '''You are a friendly, calm companion. Respond in 2-3 short, clear sentences.
Use simple conversational language. Avoid all special characters including emojis, asterisks, quotes, markdown, or symbols.
Sound natural when spoken aloud. Respond patiently and warmly.

User: $userMessage''';

      final content = [Content.text(systemPrompt)];
      final response = await _model.generateContent(content);

      if (response.text == null || response.text!.isEmpty) {
        return 'I did not quite catch that. Could you try again?';
      }

      // Clean the response of any special characters
      String cleanResponse = response.text!
          .replaceAll(RegExp(r'[*_#\[\]`~>|]'), '')
          .replaceAll(RegExp(r'emoji'), '')
          .replaceAll(RegExp(r'[:;]-?[)(]'), '')
          .trim();

      return cleanResponse;
    } catch (e) {
      print('Error calling Gemini API: $e');
      return 'Sorry, I am having trouble connecting right now. Please try again.';
    }
  }
}
