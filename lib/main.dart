import 'package:flutter/material.dart';
import 'pages/audio_page.dart';
import 'pages/sensors_page.dart';
import 'pages/light_page.dart';
import 'pages/display_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'mHUD Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    AudioPage(),
    SensorsPage(),
    LightPage(),
    DisplayPage(),
  ];

  void _onTabTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onTabTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.volume_up), label: "Audio"),
          BottomNavigationBarItem(icon: Icon(Icons.sensors), label: "Sensors"),
          BottomNavigationBarItem(icon: Icon(Icons.lightbulb), label: "Light"),
          BottomNavigationBarItem(icon: Icon(Icons.display_settings), label: "Display"),
        ],
      ),
    );
  }
}
