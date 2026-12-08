import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'base_url.dart';

import '../models/student_model.dart';

class StudentService {
  final _baseUrl = BaseURL.base;

  static const String _fallbackStudentsJson = '''
[
  {"id": 1, "full_name": "Sok"},
  {"id": 2, "full_name": "Atith"},
  {"id": 3, "full_name": "Chan"},
  {"id": 4, "full_name": "Angkear"},
  {"id": 5, "full_name": "Puth"},
  {"id": 6, "full_name": "Sok"},
  {"id": 7, "full_name": "Sok"},
  {"id": 8, "full_name": "Atith"},
  {"id": 9, "full_name": "Chan"},
  {"id": 10, "full_name": "Angkear"},
  {"id": 11, "full_name": "Puth"},
  {"id": 12, "full_name": "Sok"},
  {"id": 13, "full_name": "Sok"},
  {"id": 14, "full_name": "Atith"},
  {"id": 15, "full_name": "Chan"},
  {"id": 16, "full_name": "Atith 123"}
]
''';

  Future<List<StudentModel>> fetch() async {
    final url = "$_baseUrl/api/students";

    try {
      final response = await http
          .get(Uri.parse(url))
          .timeout(const Duration(seconds: 3));

      if (response.statusCode == 200) {
        return await compute(studentModelFromJson, response.body);
      }
      throw Exception('Server Error: ${response.statusCode}');
    } catch (e) {
      return await compute(studentModelFromJson, _fallbackStudentsJson);
    }
  }
}