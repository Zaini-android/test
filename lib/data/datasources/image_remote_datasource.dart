import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/image_response_model.dart';

class ImageRemoteDataSource {
  static const String baseUrl =
      'https://november7-730026606190.europe-west1.run.app';
  static const String endpoint = '/image';

  Future<ImageResponseModel> getRandomImage() async {
    try {
      final response = await http
          .get(
            Uri.parse('$baseUrl$endpoint'),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(
            const Duration(seconds: 30),
            onTimeout: () {
              throw Exception('Request timeout');
            },
          );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body) as Map<String, dynamic>;
        return ImageResponseModel.fromJson(jsonData);
      } else {
        throw Exception('Failed to load image: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching image: $e');
    }
  }
}
