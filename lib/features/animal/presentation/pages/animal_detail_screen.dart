import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/error/error_handler.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../domain/entities/animal_entity.dart';
import '../providers/animal_providers.dart';

/// Écran de détail d'un animal
class AnimalDetailScreen extends ConsumerStatefulWidget {
  const AnimalDetailScreen({
    super.key,
    required this.animalId,
  });

  final String animalId;

  @override
  ConsumerState<AnimalDetailScreen> createState() => _AnimalDetailScreenState();
}

class _AnimalDetailScreenState extends ConsumerState<AnimalDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(animalControllerProvider.notifier).loadAnimal(widget.animalId);
    });
  }

  Future<void> _handleDelete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Supprimer l\'animal'),
        content: const Text('Êtes-vous sûr de vouloir supprimer cet animal ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await ref.read(animalControllerProvider.notifier).deleteAnimal(widget.animalId);

      if (mounted) {
        final state = ref.read(animalControllerProvider);
        if (state.error == null) {
          context.pop();
          ErrorHandler.showSuccess(context, 'Animal supprimé');
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final animalState = ref.watch(animalControllerProvider);

    ref.listen(animalControllerProvider, (previous, next) {
      if (next.error != null) {
        ErrorHandler.showError(context, next.error!);
        ref.read(animalControllerProvider.notifier).clearError();
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Détails de l\'animal'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: animalState.isDeleting ? null : _handleDelete,
          ),
        ],
      ),
      body: animalState.isLoading
          ? const LoadingWidget()
          : animalState.currentAnimal == null
              ? Center(
                  child: Text(
                    'Animal non trouvé',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                )
              : _buildAnimalDetail(animalState.currentAnimal!),
    );
  }

  Widget _buildAnimalDetail(AnimalEntity animal) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Photos
          if (animal.photos.isNotEmpty)
            SizedBox(
              height: 200,
              child: PageView.builder(
                itemCount: animal.photos.length,
                itemBuilder: (context, index) {
                  return Image.network(
                    animal.photos[index],
                    fit: BoxFit.cover,
                  );
                },
              ),
            )
          else
            Container(
              height: 200,
              color: Colors.grey.shade200,
              child: Icon(
                Icons.pets,
                size: 100,
                color: Colors.grey.shade400,
              ),
            ),
          const SizedBox(height: 24),

          // Nom
          Text(
            animal.name,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),

          // Espèce et Race
          Row(
            children: [
              Chip(
                label: Text(_getSpeciesLabel(animal.species)),
                avatar: const Icon(Icons.pets, size: 18),
              ),
              if (animal.breed != null) ...[
                const SizedBox(width: 8),
                Chip(label: Text(animal.breed!)),
              ],
            ],
          ),
          const SizedBox(height: 24),

          // Informations générales
          _buildSection(
            title: 'Informations générales',
            children: [
              if (animal.age != null)
                _buildInfoRow(Icons.cake, 'Âge', '${animal.age} mois'),
              if (animal.gender != null)
                _buildInfoRow(
                  Icons.wc,
                  'Sexe',
                  animal.gender == AnimalGender.male ? 'Mâle' : 'Femelle',
                ),
              if (animal.weight != null)
                _buildInfoRow(Icons.monitor_weight, 'Poids', '${animal.weight} kg'),
              if (animal.size != null)
                _buildInfoRow(Icons.height, 'Taille', '${animal.size} cm'),
              if (animal.color != null)
                _buildInfoRow(Icons.palette, 'Couleur', animal.color!),
            ],
          ),

          // Santé
          _buildSection(
            title: 'Santé',
            children: [
              _buildInfoRow(
                Icons.medical_services,
                'Vacciné',
                animal.isVaccinated == true ? 'Oui' : animal.isVaccinated == false ? 'Non' : 'Non renseigné',
              ),
              _buildInfoRow(
                Icons.healing,
                'Stérilisé',
                animal.isSterilized == true ? 'Oui' : animal.isSterilized == false ? 'Non' : 'Non renseigné',
              ),
            ],
          ),

          // Statuts
          if (animal.status.isNotEmpty)
            _buildSection(
              title: 'Statuts',
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: animal.status
                    .map((status) => Chip(
                          label: Text(_getStatusLabel(status)),
                        ))
                    .toList(),
              ),
            ),

          // Caractère
          if (animal.traits.isNotEmpty)
            _buildSection(
              title: 'Caractère',
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: animal.traits
                    .map((trait) => Chip(
                          label: Text(_getTraitLabel(trait)),
                        ))
                    .toList(),
              ),
            ),

          // Description
          if (animal.description != null && animal.description!.isNotEmpty)
            _buildSection(
              title: 'Description',
              child: Text(
                animal.description!,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSection({
    required String title,
    List<Widget>? children,
    Widget? child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 12),
        if (children != null) ...children,
        if (child != null) child,
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.grey),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getSpeciesLabel(AnimalSpecies species) {
    switch (species) {
      case AnimalSpecies.dog:
        return 'Chien';
      case AnimalSpecies.cat:
        return 'Chat';
      case AnimalSpecies.rabbit:
        return 'Lapin';
      case AnimalSpecies.bird:
        return 'Oiseau';
      case AnimalSpecies.rodent:
        return 'Rongeur';
      case AnimalSpecies.reptile:
        return 'Reptile';
      case AnimalSpecies.other:
        return 'Autre';
    }
  }

  String _getStatusLabel(AnimalStatus status) {
    switch (status) {
      case AnimalStatus.adoption:
        return 'Adoption';
      case AnimalStatus.meeting:
        return 'Rencontre';
      case AnimalStatus.walk:
        return 'Balade';
      case AnimalStatus.reproduction:
        return 'Reproduction';
    }
  }

  String _getTraitLabel(AnimalTrait trait) {
    switch (trait) {
      case AnimalTrait.friendly:
        return 'Amical';
      case AnimalTrait.energetic:
        return 'Énergique';
      case AnimalTrait.calm:
        return 'Calme';
      case AnimalTrait.playful:
        return 'Joueur';
      case AnimalTrait.independent:
        return 'Indépendant';
      case AnimalTrait.sociable:
        return 'Sociable';
      case AnimalTrait.shy:
        return 'Timide';
      case AnimalTrait.protective:
        return 'Protecteur';
    }
  }
}
