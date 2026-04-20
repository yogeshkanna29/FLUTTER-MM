import 'dart:convert';
import 'package:birdle/services/user_service.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AddUserPage extends StatefulWidget {
  final Map? user;
  const AddUserPage({super.key, this.user});

  @override
  State<AddUserPage> createState() => _AddUserPageState();
}

class _AddUserPageState extends State<AddUserPage> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  bool isEdit = false;

  @override
  void initState() {
    super.initState();
    final user = widget.user;
    if (widget.user != null) {
      isEdit = true;
      final name = user?['name'] ?? '';
      final email = user?['email'] ?? '';
      nameController.text = name;
      emailController.text = email;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? 'Edit User' : 'Add User')),
      body: ListView(
        children: [
          TextField(
            controller: nameController,
            decoration: InputDecoration(hintText: 'name'),
          ),
          TextField(
            controller: emailController,
            decoration: InputDecoration(hintText: 'email'),
            keyboardType: TextInputType.emailAddress,
            // minLines: 5,
            // maxLines: 8,
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: isEdit ? updateData : submitData,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(isEdit ? 'Update' : 'Submit'),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> updateData() async {
    // Get the data from form
    final user = widget.user;
    if (user == null) {
      print('You can not call updated without user data');
      return;
    }
    final id = user['id'];
    final name = nameController.text;
    final email = emailController.text;

    final body = {"name": name, "email": email};
    // Submit data to the server

    // Show success or fail message based on status

    final isSuccess = await UserService.updateById(id, body);

    if (isSuccess) {
      Navigator.pop(context, true);
      nameController.text = '';
      emailController.text = '';
      ShowSuccesMessage('Updation Success');
    } else {
      ShowErrorMessage('Updation Failed');
    }
  }

  Future<void> submitData() async {
    // Get the data from form
    final name = nameController.text;
    final email = emailController.text;

    // final body = {
    //   "title": title,
    //   "description": description,
    //   "is_completed": false,
    // };

    final body = {"name": name, "email": email};
    // Submit data to the server
    final url = "http://localhost:5000/users/create";
    final uri = Uri.parse(url);
    final response = await http.post(
      uri,
      body: jsonEncode(body),
      headers: {'Content-Type': 'application/json'},
    );

    // Show success or fail message based on status

    if (response.statusCode == 201) {
      Navigator.pop(context, true);
      nameController.text = '';
      emailController.text = '';
      ShowSuccesMessage('Creation Success');
    } else {
      ShowErrorMessage('Creation Failed');
    }
  }

  void ShowSuccesMessage(String message) {
    final snackBar = SnackBar(content: Text(message));
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  void ShowErrorMessage(String message) {
    final snackBar = SnackBar(
      content: Text(message, style: TextStyle(color: Colors.white)),
      backgroundColor: Colors.red,
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}
