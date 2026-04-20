import 'package:birdle/controller/auth/auth_service.dart';
import 'package:birdle/screens/home_page.dart';
import 'package:flutter/material.dart';

void handleLogin(response, BuildContext context) async {
  if (response['success'] == true) {
    final token = response['data']['access_token'];
    final name = response['data']['name'];
    final id = response['data']['id'];

    await AuthService.saveLoginData(token: token, name: name, id: id);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomePage()),
    );
  }
}
