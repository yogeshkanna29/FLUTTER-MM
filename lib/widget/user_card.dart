import 'package:flutter/material.dart';

class UserCard extends StatelessWidget {
  final int index;
  final Map item;
  final Function(Map) navigateEdit;
  final Function(String) deleteById;
  final Function(String) sendEmail;
  const UserCard({
    super.key,
    required this.index,
    required this.item,
    required this.navigateEdit,
    required this.deleteById,
    required this.sendEmail,
  });

  @override
  Widget build(BuildContext context) {
    final id = item['id'] as String;
    return Card(
      child: ListTile(
        leading: CircleAvatar(child: Text('${index + 1}')),
        title: Text(item['name'] ?? ''),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(item['email'] ?? ''),
            Text(
              "Role: ${item['role'] ?? 'N/A'}",
              style: const TextStyle(
                fontSize: 12,
                color: Colors.deepPurple,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        trailing: PopupMenuButton(
          onSelected: (value) {
            if (value == 'edit') {
              // Open Edit Page
              navigateEdit(item);
            } else if (value == 'delete') {
              // Delete and remove the item
              // deleteById(id);
              _deleteConfirmationPopup(context);
            } else if (value == 'send_email') {
              // Send Email
              sendEmail(item['email']);
            }
          },
          itemBuilder: (context) {
            return [
              PopupMenuItem(
                // enabled: false,
                value: 'send_email',
                child: Text('Send Email'),
              ),
              PopupMenuItem(value: 'edit', child: Text('Edit')),
              PopupMenuItem(value: 'delete', child: Text('Delete')),
            ];
          },
        ),
        // trailing: Text(item['role'] ?? ''),
      ),
    );
  }

  Future<dynamic> _deleteConfirmationPopup(BuildContext context) {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete'),
        content: Text('Delete ${item['name']}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context), // cancel
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              deleteById(item['id']);
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}
