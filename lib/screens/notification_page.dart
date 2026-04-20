import 'package:birdle/controller/auth/auth_service.dart';
import 'package:birdle/services/user_service.dart';
import 'package:flutter/material.dart';

import '../services/socket_service.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  late Future<Map<String, dynamic>?> _userFuture;

  @override
  void initState() {
    super.initState();

    // API called ONLY ONCE
    _userFuture = AuthService.getUserDetails();
  }

  final ButtonStyle flatButtonStyle = TextButton.styleFrom(
    foregroundColor: Colors.deepPurpleAccent,
    backgroundColor: Colors.white,
    textStyle: const TextStyle(fontWeight: FontWeight.bold),
    minimumSize: const Size(88, 36),
    padding: const EdgeInsets.symmetric(horizontal: 16),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(2)),
    ),
  );

  final ButtonStyle raisedButtonStyle = ElevatedButton.styleFrom(
    foregroundColor: Colors.deepPurpleAccent,
    backgroundColor: Colors.white,
    minimumSize: const Size(88, 36),
    textStyle: const TextStyle(fontWeight: FontWeight.bold),
    padding: const EdgeInsets.symmetric(horizontal: 16),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(2)),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, dynamic>?>(
      future: _userFuture,
      builder: (context, snapshot) {
        // Loading
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        // Error / No data
        if (!snapshot.hasData) {
          return const Center(child: Text('Failed to load user'));
        }

        final userInfo = snapshot.data;

        return Padding(
          padding: const EdgeInsets.only(top: 50.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Text Button
              const Text(
                'Text Button',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextButton(
                style: flatButtonStyle,
                onPressed: () {
                  final name = userInfo?['name'] ?? 'User';

                  SocketService().sendSayHi(name);
                },
                child: const Text('Say Hi to Everyone 👋'),
              ),

              const SizedBox(height: 16),

              // Elevated Button
              const Text(
                'Raised Button',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              ElevatedButton(
                style: raisedButtonStyle,
                onPressed: () {
                  UserService.sendSayHiNotification(
                    userInfo?['name'] ?? 'User',
                  );
                },
                child: const Text('RFQ Alert 🚨'),
              ),

              const SizedBox(height: 16),

              // Outlined Button
              const Text(
                'Outlined Button',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              OutlinedButton(
                onPressed: () {
                  final name = userInfo?['name'] ?? 'User';
                  SocketService().sendPartnerAlert(name);
                },
                child: const Text('Partner Alert 🛎️'),
              ),
            ],
          ),
        );
      },
    );
  }
}
