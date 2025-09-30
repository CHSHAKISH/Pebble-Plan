import 'package:flutter/material.dart';
import 'package:pebble_plan/auth/auth_service.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Logout function
  void logout() {
    final authService = AuthService();
    authService.signOut();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          // Logout Button
          IconButton(
            onPressed: logout,
            icon: const Icon(Icons.logout),
          )
        ],
      ),
      body: const Center(
        child: Text('You are logged in!'),
      ),
    );
  }
}

