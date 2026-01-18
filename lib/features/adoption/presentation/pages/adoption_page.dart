import 'package:flutter/material.dart';

/// Page d'adoption
class AdoptionPage extends StatelessWidget {
  const AdoptionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Adoption'),
      ),
      body: const Center(
        child: Text('Adoption Page'),
      ),
    );
  }
}
