import 'package:flutter/material.dart';

/// Page de matching
class MatchPage extends StatelessWidget {
  const MatchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Match'),
      ),
      body: const Center(
        child: Text('Match Page'),
      ),
    );
  }
}
