import 'package:flutter/material.dart';
import 'package:myapp/vista/HomeScreen.dart';
import '../colors/app_colors.dart';
import 'medicines_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [const HomeScreen(), const MedicinesScreen()];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.dark,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Recordatorios",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.medication),
            label: "Medicinas",
          ),
        ],
      ),
    );
  }
}
