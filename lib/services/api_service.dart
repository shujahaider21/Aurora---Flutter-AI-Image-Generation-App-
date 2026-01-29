import 'dart:typed_data';
import 'package:http/http.dart' as http;

class ApiService {
  static const String _baseUrl = "https://image.pollinations.ai/prompt";

  /// Returns image bytes
  static Future<Uint8List?> generateImage(String prompt) async {
    try {
      // Encode prompt to handle spaces and special chars
      final encodedPrompt = Uri.encodeComponent(prompt);
      final url = Uri.parse("$_baseUrl/$encodedPrompt?nologo=true");

      final response = await http.get(url);

      if (response.statusCode == 200) {
        return response.bodyBytes;
      } else {
        throw Exception("Failed to load image: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error generating image: $e");
    }
  }
}
