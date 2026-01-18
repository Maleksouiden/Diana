import 'package:flutter/material.dart';

/// Écran d'accueil
class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.home,
              size: 64,
            ),
            SizedBox(height: 16),
            Text(
              'Welcome to Diana',
              style: TextStyle(fontSize: 24),
            ),
          ],
        ),
      ),
    );
  }
}
