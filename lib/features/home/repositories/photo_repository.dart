import 'dart:convert';
import 'package:findoc_app/features/home/models/photo_model.dart';
import 'package:http/http.dart' as http;

class PhotoRepository {
  final _baseUrl = 'https://picsum.photos/v2/list';

  Future<List<Photo>> fetchPhotos() async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl?page=1&limit=10'));
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Photo.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load photos');
      }
    } catch (e) {
      throw Exception('Failed to connect to the server: $e');
    }
  }
}