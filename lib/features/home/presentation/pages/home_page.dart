import 'package:flutter/material.dart';

/// Page d'accueil
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Animal Match'),
      ),
      body: const Center(
        child: Text('Home Page'),
      ),
    );
  }
}
