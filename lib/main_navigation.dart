import 'package:flutter/material.dart';
import 'control_screen.dart';   // 👈 'screens.dart' වෙනුවට මේක තියෙන්නම ඕනේ!
import 'bin_screen.dart';
import 'settings_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const ControlScreen(), // 👈 ඔයාගේ අලුත් Control Screen එක මෙතන තියෙනවා
    const BinScreen(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      body: IndexedStack( // 👈 Screens මාරු වෙද්දී UI එක ලස්සනට තියාගන්න IndexedStack පාවිච්චි කරමු
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(color: Color(0xFF1E293B), width: 1), // උඩින් සිහින් රේඛාවක්
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          backgroundColor: const Color(0xFF0F172A), // මුළු තේමාවටම ගැලපෙන Background එක
          selectedItemColor: const Color(0xFF38BDF8), // සිත්ගන්නා සුළු නිල් පාටක් (Selected)
          unselectedItemColor: Colors.grey[500],
          type: BottomNavigationBarType.fixed,
          elevation: 0,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
          unselectedLabelStyle: const TextStyle(fontSize: 12),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.precision_manufacturing_outlined, size: 24),
              activeIcon: Icon(Icons.precision_manufacturing, size: 26),
              label: 'Control',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.delete_outline, size: 24),
              activeIcon: Icon(Icons.delete, size: 26),
              label: 'Bin',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.tune_outlined, size: 24),
              activeIcon: Icon(Icons.tune, size: 26),
              label: 'Settings',
            ),
          ],
        ),
      ),
    );
  }
}