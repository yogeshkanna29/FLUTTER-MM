import 'package:birdle/screens/user_list.dart';
import 'package:flutter/material.dart';
import 'package:birdle/theme/theme_provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    /**
     * ? Checking the Mobile & Web view
     */
    bool isMobile = MediaQuery.of(context).size.width < 600;
    return isMobile ? _mobileScaffold() : _webScaffold();
  }

  // ================= WEB =================
  Widget _webScaffold() {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: _appBar(
          bottom: const TabBar(
            tabs: [
              Tab(text: "Users"),
              Tab(text: "Mail"),
              Tab(text: "Notifications"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            UserListPage(),
            Center(child: Text("Mail Page")),
            Center(child: Text("Notifications Page")),
          ],
        ),
      ),
    );
  }

  // ================= MOBILE =================
  Widget _mobileScaffold() {
    return Scaffold(
      appBar: _appBar(),

      body: _getMobilePage(),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.deepPurple,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Users'),
          BottomNavigationBarItem(
            icon: Icon(Icons.contact_mail),
            label: 'Mail',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
        ],
      ),
    );
  }

  // ================= APPBAR WIDGETS =================
  PreferredSizeWidget _appBar({PreferredSizeWidget? bottom}) {
    return AppBar(
      title: const Text(
        'Users Management - CRUD',
        style: TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.bold),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.brightness_6, color: Colors.deepPurple),
          onPressed: () {
            ThemeProvider.toggleTheme();
          },
        ),
      ],
      bottom: bottom,
    );
  }

  // ================= MOBILE PAGE SWITCH =================
  Widget _getMobilePage() {
    switch (_selectedIndex) {
      case 0:
        return const UserListPage();
      case 1:
        return const Center(child: Text("Mail Page"));
      case 2:
        return const Center(child: Text("Notifications Page"));
      default:
        return const UserListPage();
    }
  }
}
