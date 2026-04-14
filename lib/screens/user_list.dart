import 'package:birdle/screens/add_page.dart';
import 'package:birdle/services/user_service.dart';
import 'package:birdle/utils/snackbar_helper.dart';
import 'package:birdle/widget/user_card.dart';
import 'package:flutter/material.dart';

import 'package:birdle/theme/theme_provider.dart';

class UserListPage extends StatefulWidget {
  const UserListPage({super.key});

  @override
  State<UserListPage> createState() => _UserListPageState();
}

class _UserListPageState extends State<UserListPage> {
  bool isLoading = true;
  List items = [];

  @override
  void initState() {
    super.initState();
    fetchUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Users Management - CRUD'),
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_6),
            onPressed: () {
              ThemeProvider.toggleTheme();
            },
          ),
        ],
      ),

      body: Visibility(
        visible: isLoading,
        replacement: RefreshIndicator(
          onRefresh: fetchUsers,
          child: Visibility(
            visible: items.isNotEmpty,
            replacement: Center(
              child: Text(
                'No Users',
                style: Theme.of(context).textTheme.headlineLarge,
              ),
            ),
            child: ListView.builder(
              itemCount: items.length,
              padding: EdgeInsets.all(8),
              itemBuilder: (context, index) {
                final item = items[index];
                return UserCard(
                  index: index,
                  item: item,
                  navigateEdit: navigateToEditPage,
                  deleteById: deleteById,
                );
              },
            ),
          ),
        ),
        child: Center(child: CircularProgressIndicator()),
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: navigateToAddPage,
        label: const Text('Add User'),
      ),
    );
  }

  Future<void> navigateToEditPage(Map item) async {
    final route = MaterialPageRoute(
      builder: (context) => AddUserPage(user: item),
    );

    final result = await Navigator.push(context, route);

    if (result == true) {
      fetchUsers();
    }
  }

  Future<void> navigateToAddPage() async {
    final route = MaterialPageRoute(builder: (context) => AddUserPage());
    final result = await Navigator.push(context, route);

    if (result == true) {
      fetchUsers();
    }
  }

  Future<void> deleteById(String id) async {
    // Delete the item
    final isSuccess = await UserService.deleteById(id);
    if (isSuccess) {
      // Remove item from the list
      final filtered = items.where((element) => element['id'] != id).toList();
      setState(() {
        items = filtered;
      });
    } else {
      // Show error
      ShowErrorMessage(context, message: 'Unable to Delete');
    }
  }

  Future<void> fetchUsers() async {
    try {
      final response = await UserService.fetchUsers();

      if (response != null) {
        setState(() {
          items = response;
        });
      } else {
        ShowErrorMessage(context, message: 'Something went wrong');
      }
      setState(() {
        isLoading = false;
      });
    } catch (e) {
      print("Exception: $e");
    }
  }
}
