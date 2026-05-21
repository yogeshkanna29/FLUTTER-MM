import 'package:birdle/controller/auth/auth_service.dart';
import 'package:birdle/screens/email_page.dart';
import 'package:birdle/screens/entire_database.dart';
import 'package:birdle/screens/notification_page.dart';
import 'package:birdle/screens/user_list.dart';
import 'package:birdle/screens/login_screen.dart';
import 'package:birdle/theme/theme_provider.dart';
import 'package:birdle/services/socket_service.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  String? token;
  bool isLoading = true;
  Map<String, dynamic>? userInfo;

  final SocketService socketService = SocketService();

  @override
  void initState() {
    super.initState();
    checkAuth();

    socketService.connect("1");

    socketService.onNotification((data) {
      if (!mounted) return;

      final message = data['message']?.toString() ?? '';

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    });
  }

  // ================= AUTH CHECK =================
  Future<void> checkAuth() async {
    final t = await AuthService.getToken();

    if (t == null || t.isEmpty) {
      if (!mounted) return;

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
        (route) => false,
      );
      return;
    }

    final userDetails = await AuthService.getUserDetails();

    if (!mounted) return;

    setState(() {
      token = t;
      userInfo = userDetails;
      isLoading = false;
    });
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    bool isMobile = MediaQuery.of(context).size.width < 600;

    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return isMobile ? _mobileScaffold() : _webScaffold();
  }

  // ================= WEB =================
  Widget _webScaffold() {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: _appBar(
          bottom: const TabBar(
            indicatorColor: Colors.orange,
            labelColor: Colors.orange,
            mouseCursor: SystemMouseCursors.click,
            tabs: [
              Tab(text: "Users", icon: Icon(Icons.supervisor_account)),
              Tab(text: "Mail", icon: Icon(Icons.mail_rounded)),
              Tab(text: "Notifications", icon: Icon(Icons.notifications)),
              Tab(
                text: "Entire Database",
                icon: Icon(Icons.brightness_5_sharp),
              ),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            UserListPage(),
            EmailTablePage(),
            NotificationPage(),
            EntireDatabasePage(),
          ],
        ),
        drawer: _drawerMenu(),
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
        selectedItemColor: Colors.orange,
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
      drawer: _drawerMenu(),
    );
  }

  // ================= APPBAR =================
  PreferredSizeWidget _appBar({PreferredSizeWidget? bottom}) {
    return AppBar(
      title: const Text(
        'User Management - CRUD',
        style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.brightness_6, color: Colors.orange),
          onPressed: () {
            ThemeProvider.toggleTheme();
          },
        ),

        // ================= LOGOUT =================
        IconButton(
          icon: const Icon(Icons.logout, color: Colors.red),
          onPressed: () async {
            await AuthService.logout();

            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const LoginScreen()),
              (route) => false,
            );
          },
        ),
      ],
      bottom: bottom,
    );
  }

  Drawer _drawerMenu() {
    return Drawer(
      child: ListView(
        padding: const EdgeInsets.all(0),
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.orange,
            ), // BoxDecoration
            child: UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: Colors.orange),
              accountName: Text(
                userInfo?['name'] ?? 'No Name',
                style: TextStyle(fontSize: 18),
              ),
              accountEmail: Text(userInfo?['email'] ?? 'No Email'),
              currentAccountPictureSize: Size.square(50),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.grey[200],
                child: Text(
                  userInfo?['name']?.substring(0, 1).toUpperCase() ?? 'NA',
                  style: TextStyle(fontSize: 30.0, color: Colors.orange),
                ), // Text
              ), // CircleAvatar
            ), // UserAccountDrawerHeader
          ), // DrawerHeader
          ListTile(
            leading: const Icon(Icons.dashboard),
            title: const Text(' UI Elements '),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.table_view_sharp),
            title: const Text(' Datatables '),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.dynamic_form),
            title: const Text(' Forms '),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.analytics),
            title: const Text(' Analytical dashboard '),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.miscellaneous_services),
            title: const Text(' Miscellaneous '),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('LogOut'),
            onTap: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  // ================= MOBILE PAGE SWITCH =================
  Widget _getMobilePage() {
    switch (_selectedIndex) {
      case 0:
        return const UserListPage();
      case 1:
        return const EmailTablePage();
      case 2:
        return const NotificationPage();
      case 3:
        return const EntireDatabasePage();
      default:
        return const UserListPage();
    }
  }
}
