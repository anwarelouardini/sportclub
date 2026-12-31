import 'package:flutter/material.dart';
import 'package:sportclub/screens/classement_page.dart';
import 'package:sportclub/screens/club_page.dart';
import 'package:sportclub/screens/profile_page.dart';
import 'package:sportclub/widgets/app_drawer.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'SportClub',
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int index = 0; // page active

  final List<Widget> pages = const [
    ProfilePage(),
    ClubsPage(),
    ClassementPage(),
  ];

  void changerPage(int i) => setState(() => index = i);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'SportClub',
          style: TextStyle(
            fontFamily: 'BarlowCondensed',
            fontSize: 30,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF0B6E7E),
        foregroundColor: Colors.white,
      ),
      drawer: AppDrawer(currentIndex: index, onSelect: changerPage),
      body: pages[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: changerPage,
        selectedItemColor: const Color(0xFF0B6E7E),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shield_outlined),
            label: 'Clubs',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.leaderboard_outlined),
            label: 'Classement',
          ),
        ],
      ),
    );
  }
}
