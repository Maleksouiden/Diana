import 'package:flutter/material.dart';

/// Page de profil utilisateur
class UserProfilePage extends StatelessWidget {
  const UserProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil'),
      ),
      body: const Center(
        child: Text('User Profile Page'),
      ),
    );
  }
}
