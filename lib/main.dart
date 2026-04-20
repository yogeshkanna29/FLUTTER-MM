import 'package:birdle/controller/auth/auth_wrapper.dart';
import 'package:birdle/screens/home_page.dart';
import 'package:birdle/screens/login_screen.dart';
import 'package:birdle/screens/user_list.dart';
import 'package:flutter/material.dart';
import 'package:birdle/theme/theme_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: ThemeProvider.themeNotifier,
      builder: (context, ThemeMode mode, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData.light().copyWith(
            textTheme: ThemeData.light().textTheme.apply(fontFamily: 'Poppins'),
          ),
          darkTheme: ThemeData.dark().copyWith(
            textTheme: ThemeData.dark().textTheme.apply(fontFamily: 'Poppins'),
          ),
          themeMode: mode,
          home: const AuthWrapper(),
        );
      },
    );
  }
}
