import 'package:flutter/material.dart';

/// Page de liste des animaux
class AnimalsListPage extends StatelessWidget {
  const AnimalsListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Animaux'),
      ),
      body: const Center(
        child: Text('Animals List Page'),
      ),
    );
  }
}
