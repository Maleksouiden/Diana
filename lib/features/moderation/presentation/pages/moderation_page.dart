import 'package:flutter/material.dart';

/// Page de modération
class ModerationPage extends StatelessWidget {
  const ModerationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Modération'),
      ),
      body: const Center(
        child: Text('Moderation Page'),
      ),
    );
  }
}
