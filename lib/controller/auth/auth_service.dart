import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  // SAVE LOGIN DATA
  static Future<void> saveLoginData({
    required String token,
    required String name,
    required int id,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString('token', token);
    await prefs.setString('name', name);
    await prefs.setInt('id', id);
  }

  // GET TOKEN
  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  // GET USER DETAILS
  static Future<Map<String, dynamic>?> getUserDetails() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'name': prefs.getString('name') ?? 'No Name',
      'id': prefs.getString('id') ?? '0',
      'email': prefs.getString('email') ?? 'No Email',
    };
  }

  // CHECK LOGIN STATUS
  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');
    return token != null && token.isNotEmpty;
  }

  // LOGOUT (CLEAR ALL)
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear(); // clears token, name, id etc.
  }
}
