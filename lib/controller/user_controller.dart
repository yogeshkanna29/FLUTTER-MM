import 'package:birdle/services/user_service.dart';
import 'package:birdle/utils/snackbar_helper.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserController {
  Future<List<dynamic>?> fetchUsers(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    try {
      final response = await UserService.fetchUsers();

      if (response != null) {
        return response;
      } else {
        ShowErrorMessage(context, message: 'Something went wrong');
        return null;
      }
    } catch (e) {
      print("Exception: $e");
      ShowErrorMessage(context, message: 'Error fetching users');
      return null;
    }
  }

  Future<bool> deleteUser(BuildContext context, String id) async {
    final isSuccess = await UserService.deleteById(id);

    if (!isSuccess) {
      ShowErrorMessage(context, message: 'Unable to Delete');
    }

    return isSuccess;
  }

  Future<bool> sendEmailToUser(BuildContext context, String email) async {
    final isSuccess = await UserService.sendEmail(email);

    print("Email send status: $isSuccess");

    if (isSuccess) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Send email to $email')));
    } else {
      ShowErrorMessage(context, message: 'Unable to Send Email');
    }

    return isSuccess;
  }

  Future<bool> getProfile(BuildContext context, String email) async {
    final isSuccess = await UserService.getProfile(email);

    if (!isSuccess) {
      ShowErrorMessage(context, message: 'Unable to Update');
    }

    return isSuccess;
  }
}
