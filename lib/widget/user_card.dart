import 'package:flutter/material.dart';

class UserCard extends StatelessWidget {
  final int index;
  final Map item;
  final Function(Map) navigateEdit;
  final Function(String) deleteById;
  const UserCard({
    super.key,
    required this.index,
    required this.item,
    required this.navigateEdit,
    required this.deleteById,
  });

  @override
  Widget build(BuildContext context) {
    final id = item['id'] as String;
    return Card(
      child: ListTile(
        leading: CircleAvatar(child: Text('${index + 1}')),
        title: Text(item['name'] ?? ''),
        subtitle: Text(item['email'] ?? ''),
        trailing: PopupMenuButton(
          onSelected: (value) {
            if (value == 'edit') {
              // Open Edit Page
              navigateEdit(item);
            } else if (value == 'delete') {
              // Delete and remove the item
              deleteById(id);
            }
          },
          itemBuilder: (context) {
            return [
              PopupMenuItem(value: 'edit', child: Text('Edit')),
              PopupMenuItem(value: 'delete', child: Text('Delete')),
            ];
          },
        ),
        // trailing: Text(item['role'] ?? ''),
      ),
    );
  }
}
