import 'package:flutter/material.dart';
import '../state/mealiva_state.dart';
import 'discover_screen.dart';
import 'home_screen.dart';
import 'notifications_screen.dart';
import 'post_meal_screen.dart';
import 'profile_screen.dart';
import 'requests_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key, required this.state});

  final MealivaState state;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final titles = ['Mealiva', 'Discover Meals', 'Post a Meal', 'Requests'];
    final screens = [
      HomeScreen(
        state: widget.state,
        onNavigateTab: (i) => setState(() => _currentIndex = i),
      ),
      DiscoverScreen(state: widget.state),
      PostMealScreen(state: widget.state),
      RequestsScreen(state: widget.state),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(titles[_currentIndex]),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => NotificationsScreen(state: widget.state),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => ProfileScreen(state: widget.state),
                ),
              );
            },
          ),
        ],
      ),
      body: screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF2E7D32),
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.explore_outlined), label: 'Discover'),
          BottomNavigationBarItem(icon: Icon(Icons.add_circle_outline), label: 'Post'),
          BottomNavigationBarItem(icon: Icon(Icons.inbox_outlined), label: 'Requests'),
        ],
      ),
    );
  }
}
