import 'package:flutter/material.dart';
import 'package:pebble_plan/app_theme/colors.dart';
import 'package:pebble_plan/home/home_screen.dart';
import 'package:pebble_plan/home/goals_screen.dart';
import 'package:pebble_plan/home/all_tasks_screen.dart';
import 'package:pebble_plan/home/calendar_screen.dart';
import 'package:pebble_plan/home/add_task_screen.dart'; // Import the new screen

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const HomeScreen(),
    const GoalsScreen(),
    // This is a placeholder, as index 2 is handled by the FAB
    Container(),
    const AllTasksScreen(),
    const CalendarScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _navigateToAddTalk() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddTaskScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        color: AppColors.darkBackground,
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: <Widget>[
              _buildNavItem(Icons.home_rounded, 'Home', 0),
              _buildNavItem(Icons.flag_rounded, 'Goals', 1),
              const SizedBox(width: 40), // The space for the FAB
              _buildNavItem(Icons.list_alt_rounded, 'Tasks', 3),
              _buildNavItem(Icons.calendar_today_rounded, 'Calendar', 4),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToAddTalk, // Correctly call the navigation function
        backgroundColor: AppColors.lightPrimary,
        child: const Icon(Icons.add, color: AppColors.darkBackground),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    final isSelected = _selectedIndex == index;
    return IconButton(
      icon: Icon(
        icon,
        color: isSelected ? AppColors.lightPrimary : Colors.grey,
        size: 30,
      ),
      onPressed: () => _onItemTapped(index),
    );
  }
}

