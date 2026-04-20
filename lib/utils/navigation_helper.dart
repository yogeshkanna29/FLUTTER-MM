import 'package:birdle/screens/add_page.dart';
import 'package:flutter/material.dart';

Future<void> navigateToAddPage(BuildContext context) async {
  final route = MaterialPageRoute(builder: (context) => AddUserPage());

  final result = await Navigator.push(context, route);

  return result;
}

Future<void> navigateToEditPage(BuildContext context, Map item) async {
  final route = MaterialPageRoute(
    builder: (context) => AddUserPage(user: item),
  );

  final result = await Navigator.push(context, route);

  return result;
}
