import 'package:birdle/controller/user_controller.dart';
import 'package:birdle/screens/add_page.dart';
// import 'package:birdle/services/socket_service.dart';
import 'package:birdle/widget/user_card.dart';
import 'package:flutter/material.dart';

final controller = UserController();

class UserListPage extends StatefulWidget {
  const UserListPage({super.key});

  @override
  State<UserListPage> createState() => _UserListPageState();
}

class _UserListPageState extends State<UserListPage> {
  bool isLoading = true;
  List items = [];

  // final SocketService socketService = SocketService();

  // Init State
  @override
  void initState() {
    super.initState();

    getUserProfile('yogeshkannasj@gmail.com');
    fetchUsers();

    // socketService.connect("1");

    // socketService.onNotification((data) {
    //   if (!mounted) return;

    //   final message = data['message']?.toString() ?? '';

    //   ScaffoldMessenger.of(
    //     context,
    //   ).showSnackBar(SnackBar(content: Text(message)));
    // });
  }

  @override
  Widget build(BuildContext context) {
    bool isMobile = MediaQuery.of(context).size.width < 600;
    return Scaffold(
      floatingActionButton: Padding(
        padding: EdgeInsets.only(
          right: isMobile ? 50 : 70,
          bottom: isMobile ? 10 : 20,
        ),
        child: FloatingActionButton.extended(
          onPressed: () => navigateToAddPage(context),
          label: isMobile ? const Icon(Icons.add) : const Text('Add User'),
        ),
      ),

      body: _userLists(context),
    );
  }

  // User List Widget

  Visibility _userLists(BuildContext context) {
    return Visibility(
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
                sendEmail: sendEmail,
              );
            },
          ),
        ),
      ),
      child: Center(child: CircularProgressIndicator()),
    );
  }

  // Fetches users from the API

  Future<void> fetchUsers() async {
    final response = await controller.fetchUsers(context);

    if (response != null) {
      setState(() {
        items = response;
        isLoading = false;
      });
    }
  }

  Future<void> getUserProfile(String email) async {
    final response = await controller.getProfile(context, email);

    if (response != null) {
      print("User profile fetched successfully $response");
    }
  }

  // Edit users from the API

  Future<void> navigateToEditPage(Map item) async {
    final route = MaterialPageRoute(
      builder: (context) => AddUserPage(user: item),
    );

    final result = await Navigator.push(context, route);

    if (result == true) {
      fetchUsers();
    }
  }

  // Add users from the API

  Future<void> navigateToAddPage(BuildContext context) async {
    final route = MaterialPageRoute(builder: (context) => AddUserPage());
    final result = await Navigator.push(context, route);

    if (result == true) {
      fetchUsers();
    }
  }

  // Delete users from the API

  Future<void> deleteById(String id) async {
    final isSuccess = await controller.deleteUser(context, id);

    if (isSuccess) {
      setState(() {
        items = items.where((e) => e['id'] != id).toList();
      });
    }
  }

  // Send email to the API

  Future<void> sendEmail(String email) async {
    // Implementation for sending email
    final isSuccess = await controller.sendEmailToUser(context, email);
  }
}
