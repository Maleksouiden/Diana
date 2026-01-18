import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/error/error_handler.dart';
import '../../../../core/widgets/empty_state_widget.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../providers/favorite_providers.dart';

/// Écran de liste des favoris
class FavoritesScreen extends ConsumerStatefulWidget {
  const FavoritesScreen({super.key});

  @override
  ConsumerState<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends ConsumerState<FavoritesScreen> {
  @override
  void initState() {
    super.initState();
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(favoriteControllerProvider.notifier).loadFavorites(currentUser.uid);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final favoriteState = ref.watch(favoriteControllerProvider);

    ref.listen(favoriteControllerProvider, (previous, next) {
      if (next.error != null) {
        ErrorHandler.showError(context, next.error!);
        ref.read(favoriteControllerProvider.notifier).clearError();
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes Favoris'),
      ),
      body: favoriteState.isLoading
          ? const LoadingWidget()
          : favoriteState.favorites.isEmpty
              ? EmptyStates.favorites(context)
              : RefreshIndicator(
                  onRefresh: () async {
                    final currentUser = FirebaseAuth.instance.currentUser;
                    if (currentUser != null) {
                      await ref
                          .read(favoriteControllerProvider.notifier)
                          .loadFavorites(currentUser.uid);
                    }
                  },
                  child: ListView.builder(
                    padding: const EdgeInsets.all(8),
                    itemCount: favoriteState.favorites.length,
                    itemBuilder: (context, index) {
                      final favorite = favoriteState.favorites[index];
                      return ListTile(
                        leading: const Icon(Icons.pets),
                        title: Text('Animal #${favorite.animalId.substring(0, 8)}'),
                        subtitle: Text('Ajouté le ${_formatDate(favorite.createdAt)}'),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () {
                            _handleRemoveFavorite(favorite.animalId);
                          },
                        ),
                        onTap: () {
                          context.push('/animal/${favorite.animalId}');
                        },
                      );
                    },
                  ),
                ),
    );
  }

  Future<void> _handleRemoveFavorite(String animalId) async {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) return;

    await ref
        .read(favoriteControllerProvider.notifier)
        .removeFavorite(currentUser.uid, animalId);

    if (mounted && ref.read(favoriteControllerProvider).error == null) {
      ErrorHandler.showSuccess(context, 'Retiré des favoris');
    }
  }

  String _formatDate(DateTime? date) {
    if (date == null) return 'Date inconnue';
    return '${date.day}/${date.month}/${date.year}';
  }
}
