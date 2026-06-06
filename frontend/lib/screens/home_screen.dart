import 'package:flutter/material.dart';
import 'worker_screen.dart';
import 'brigadir_screen.dart';
import 'admin_dashboard.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedRole = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Prima Terex'),
        elevation: 0,
      ),
      body: IndexedStack(
        index: _selectedRole,
        children: [
          WorkerScreen(),
          BrigadirScreen(),
          AdminDashboard(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedRole,
        onTap: (index) => setState(() => _selectedRole = index),
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Рабочий',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.group),
            label: 'Бригадир',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.admin_panel_settings),
            label: 'Админ',
          ),
        ],
      ),
    );
  }
}
