import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/error/error_handler.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../domain/repositories/like_repository.dart';
import '../providers/animal_providers.dart';
import '../providers/like_providers.dart';

/// Écran des animaux populaires
class PopularAnimalsScreen extends ConsumerStatefulWidget {
  const PopularAnimalsScreen({super.key});

  @override
  ConsumerState<PopularAnimalsScreen> createState() =>
      _PopularAnimalsScreenState();
}

class _PopularAnimalsScreenState extends ConsumerState<PopularAnimalsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadPopularAnimals();
    });
  }

  Future<void> _loadPopularAnimals() async {
    final result = await ref.read(getPopularAnimalIdsUseCaseProvider)();

    result.fold(
      (failure) {
        ErrorHandler.showError(context, failure.message ?? 'Erreur');
      },
      (animalIds) async {
        // Charger les détails de chaque animal
        for (final animalId in animalIds) {
          await ref.read(animalControllerProvider.notifier).loadAnimal(animalId);
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Animaux Populaires'),
      ),
      body: const Center(
        child: Text('Classement basé sur les likes'),
        // TODO: Afficher la liste des animaux populaires avec leur nombre de likes
      ),
    );
  }
}
