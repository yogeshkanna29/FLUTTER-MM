import 'package:birdle/utils/snackbar_helper.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class UserService {
  static Future<bool> deleteById(String id) async {
    final url = 'http://localhost:5000/users/delete/$id';
    final uri = Uri.parse(url);
    final response = await http.delete(uri);
    return response.statusCode == 200;
  }

  static Future<List?> fetchUsers() async {
    final url = 'http://localhost:5000/users/get';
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
    final url = "http://localhost:5000/users/update/$id";
    final uri = Uri.parse(url);
    final response = await http.put(
      uri,
      body: jsonEncode(body),
      headers: {'Content-Type': 'application/json'},
    );
    return response.statusCode == 200;
  }

  static Future<bool> sendEmail(String email) async {
    final body = {
      "to": email,
      "subject": "Account Created",
      "message": "Your account has been created successfully.",
    };
    final url = 'http://localhost:5000/email/send';
    final uri = Uri.parse(url);
    final response = await http.post(
      uri,
      body: jsonEncode(body),
      headers: {'Content-Type': 'application/json'},
    );
    return response.statusCode == 201;
  }

  static Future<bool> getProfile(String email) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    final url = 'http://localhost:5000/users/profile';
    final uri = Uri.parse(url);

    final response = await http.get(
      uri,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    print(response.body);

    return response.statusCode == 200;
  }

  static Future<bool> sendSayHiNotification(String name) async {
    print("call");
    final body = {
      "message":
          "RFQ has been published by $name - [API Trigger & Socket Event]",
    };
    final url = 'http://localhost:5000/notifications/trigger';
    final uri = Uri.parse(url);
    final response = await http.post(
      uri,
      body: jsonEncode(body),
      headers: {'Content-Type': 'application/json'},
    );
    return response.statusCode == 201;
  }

  static Future<Map<String, dynamic>?> getEntireDatabase() async {
    final url = 'http://localhost:5000/users/getEntireDatabase';
    final uri = Uri.parse(url);

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      return jsonDecode(response.body); 
    } else {
      return null;
    }
  }
}
