import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:genderize_app/models/gender_model.dart';

class GenderService {
  final String baseURl = 'http://api.genderize.io/';

  Future<Gender> fetchGender (String name) async {
    try {
      final url = Uri.parse(
        '$baseURl?name=${Uri.encodeComponent(name)}'
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        return Gender.fromJson(jsonData);
      } else {
        throw Exception('Failed to load gender : ${response.statusCode}- ${response.body}');
      }
    } catch (e) {
      rethrow;
    }
  }
}
