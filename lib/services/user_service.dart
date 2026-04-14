import 'package:birdle/utils/snackbar_helper.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class UserService {
  static Future<bool> deleteById(String id) async {
    final url = 'http://localhost:4000/users/delete/$id';
    final uri = Uri.parse(url);
    final response = await http.delete(uri);
    return response.statusCode == 200;
  }

  static Future<List?> fetchUsers() async {
    final url = 'http://localhost:4000/users/get';
    final uri = Uri.parse(url);
    final response = await http.get(uri);
    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      final result = json;
      return result;
    } else {
      return null;
    }
  }

  static Future<bool> updateById(String id, Map body) async {
    final url = "http://localhost:4000/users/update/$id";
    final uri = Uri.parse(url);
    final response = await http.put(
      uri,
      body: jsonEncode(body),
      headers: {'Content-Type': 'application/json'},
    );
    return response.statusCode == 200;
  }
}
