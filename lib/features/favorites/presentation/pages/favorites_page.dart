import 'package:flutter/material.dart';

/// Page des favoris
class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favoris'),
      ),
      body: const Center(
        child: Text('Favorites Page'),
      ),
    );
  }
}
