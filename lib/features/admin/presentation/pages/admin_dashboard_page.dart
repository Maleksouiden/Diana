import 'package:flutter/material.dart';

/// Page de tableau de bord administrateur
class AdminDashboardPage extends StatelessWidget {
  const AdminDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Administration'),
      ),
      body: const Center(
        child: Text('Admin Dashboard Page'),
      ),
    );
  }
}
