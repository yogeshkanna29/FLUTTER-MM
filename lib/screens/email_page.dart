import 'package:flutter/material.dart';
import 'package:birdle/services/socket_service.dart';

class EmailTablePage extends StatefulWidget {
  const EmailTablePage({super.key});

  @override
  State<EmailTablePage> createState() => _EmailTablePageState();
}

class _EmailTablePageState extends State<EmailTablePage> {
  List<Map<String, dynamic>> users = [
    {"id": 1, "email": "balamurugavel@machinemaze.com"},
    {"id": 2, "email": "k.yogesh@machinemaze.com"},
    {"id": 3, "email": "yogeshkannasj@gmail.com.com"},
    {"id": 4, "email": "Hamsalekha.s@machinemaze.com"},
    {"id": 5, "email": "aakanksha@machinemaze.com"},
    {"id": 6, "email": "user6@test.com"},
    {"id": 7, "email": "user7@test.com"},
    {"id": 8, "email": "user8@test.com"},
    {"id": 9, "email": "user9@test.com"},
    {"id": 10, "email": "user10@test.com"},
  ];

  Set<int> selectedUsers = {};

  void toggleSelection(int userId) {
    setState(() {
      if (selectedUsers.contains(userId)) {
        selectedUsers.remove(userId);
      } else {
        selectedUsers.add(userId);
      }
    });
  }

  void sendEmails() {
    final List<String> selectedEmails = users
        .where((user) => selectedUsers.contains(user['id']))
        .map((user) => user['email'] as String)
        .toList();

    if (selectedEmails.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("No users selected")));
      return;
    }

    // 🔥 CALL BACKEND API
    SocketService().sendBulkEmail(selectedEmails);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Sending ${selectedEmails.length} emails 🚀")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ElevatedButton(onPressed: sendEmails, child: const Text("Send Emails")),
        Expanded(
          child: SingleChildScrollView(
            child: DataTable(
              columns: const [
                DataColumn(label: Text("Email")),
                DataColumn(label: Text("Select")),
              ],
              rows: users.map((user) {
                return DataRow(
                  cells: [
                    DataCell(Text(user['email'])),
                    DataCell(
                      Checkbox(
                        value: selectedUsers.contains(user['id']),
                        onChanged: (_) => toggleSelection(user['id']),
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }
}
