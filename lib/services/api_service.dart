import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'http://localhost:5000';
  static Future<Map<String, dynamic>?> fetchTableNames() async {
    final url = 'http://localhost:5000/users/getEntireDatabase';
    final uri = Uri.parse(url);

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      return null;
    }
  }

  static Future<Map<String, dynamic>?> getAllTableNames() async {
    final url = 'http://localhost:5000/users/getAllTableNames';
    final uri = Uri.parse(url);

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      return null;
    }
  }

  static Future<Map<String, dynamic>?> getTableDatas(
    String selectedTable,
  ) async {
    final url = 'http://localhost:5000/users/getTableData/$selectedTable';
    final uri = Uri.parse(url);

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      return null;
    }
  }
}
