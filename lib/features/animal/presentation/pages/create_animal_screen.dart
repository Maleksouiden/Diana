import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/error/error_handler.dart';
import '../../../../core/utils/validators.dart';
import '../../domain/entities/animal_entity.dart';
import '../providers/animal_providers.dart';

/// Écran de création d'un animal
class CreateAnimalScreen extends ConsumerStatefulWidget {
  const CreateAnimalScreen({super.key});

  @override
  ConsumerState<CreateAnimalScreen> createState() => _CreateAnimalScreenState();
}

class _CreateAnimalScreenState extends ConsumerState<CreateAnimalScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _breedController = TextEditingController();
  final _weightController = TextEditingController();
  final _sizeController = TextEditingController();
  final _colorController = TextEditingController();
  final _descriptionController = TextEditingController();

  AnimalSpecies _selectedSpecies = AnimalSpecies.dog;
  AnimalGender? _selectedGender;
  List<AnimalTrait> _selectedTraits = [];
  List<AnimalStatus> _selectedStatus = [];
  bool? _isVaccinated;
  bool? _isSterilized;

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _breedController.dispose();
    _weightController.dispose();
    _sizeController.dispose();
    _colorController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _handleCreate() async {
    if (_formKey.currentState!.validate()) {
      final currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser == null) {
        ErrorHandler.showError(context, 'Utilisateur non connecté');
        return;
      }

      final animal = AnimalEntity(
        id: '', // Sera généré par Firestore
        ownerId: currentUser.uid,
        name: _nameController.text.trim(),
        species: _selectedSpecies,
        age: _ageController.text.isEmpty ? null : int.tryParse(_ageController.text),
        gender: _selectedGender,
        breed: _breedController.text.trim().isEmpty ? null : _breedController.text.trim(),
        weight: _weightController.text.isEmpty ? null : double.tryParse(_weightController.text),
        size: _sizeController.text.isEmpty ? null : double.tryParse(_sizeController.text),
        color: _colorController.text.trim().isEmpty ? null : _colorController.text.trim(),
        traits: _selectedTraits,
        status: _selectedStatus,
        isVaccinated: _isVaccinated,
        isSterilized: _isSterilized,
        description: _descriptionController.text.trim().isEmpty ? null : _descriptionController.text.trim(),
        photos: const [],
        videos: const [],
      );

      await ref.read(animalControllerProvider.notifier).createAnimal(animal);

      if (mounted) {
        final state = ref.read(animalControllerProvider);
        if (state.error == null) {
          context.pop();
          ErrorHandler.showSuccess(context, 'Animal créé avec succès');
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
        title: const Text('Nouvel Animal'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Nom (requis)
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Nom *',
                  prefixIcon: Icon(Icons.pets),
                ),
                validator: Validators.validateRequired,
              ),
              const SizedBox(height: 16),

              // Espèce
              DropdownButtonFormField<AnimalSpecies>(
                value: _selectedSpecies,
                decoration: const InputDecoration(
                  labelText: 'Espèce *',
                  prefixIcon: Icon(Icons.category),
                ),
                items: AnimalSpecies.values.map((species) {
                  return DropdownMenuItem(
                    value: species,
                    child: Text(_getSpeciesLabel(species)),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() => _selectedSpecies = value!);
                },
              ),
              const SizedBox(height: 16),

              // Âge
              TextFormField(
                controller: _ageController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Âge (mois)',
                  prefixIcon: Icon(Icons.cake),
                ),
              ),
              const SizedBox(height: 16),

              // Sexe
              DropdownButtonFormField<AnimalGender>(
                value: _selectedGender,
                decoration: const InputDecoration(
                  labelText: 'Sexe',
                  prefixIcon: Icon(Icons.wc),
                ),
                items: AnimalGender.values.map((gender) {
                  return DropdownMenuItem(
                    value: gender,
                    child: Text(gender == AnimalGender.male ? 'Mâle' : 'Femelle'),
                  );
                }).toList(),
                onChanged: (value) => setState(() => _selectedGender = value),
              ),
              const SizedBox(height: 16),

              // Race
              TextFormField(
                controller: _breedController,
                decoration: const InputDecoration(
                  labelText: 'Race',
                  prefixIcon: Icon(Icons.badge),
                ),
              ),
              const SizedBox(height: 16),

              // Poids et Taille
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _weightController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Poids (kg)',
                        prefixIcon: Icon(Icons.monitor_weight),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      controller: _sizeController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Taille (cm)',
                        prefixIcon: Icon(Icons.height),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Couleur
              TextFormField(
                controller: _colorController,
                decoration: const InputDecoration(
                  labelText: 'Couleur',
                  prefixIcon: Icon(Icons.palette),
                ),
              ),
              const SizedBox(height: 16),

              // Vaccination et Stérilisation
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<bool>(
                      value: _isVaccinated,
                      decoration: const InputDecoration(
                        labelText: 'Vacciné',
                        prefixIcon: Icon(Icons.medical_services),
                      ),
                      items: const [
                        DropdownMenuItem(value: true, child: Text('Oui')),
                        DropdownMenuItem(value: false, child: Text('Non')),
                      ],
                      onChanged: (value) => setState(() => _isVaccinated = value),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: DropdownButtonFormField<bool>(
                      value: _isSterilized,
                      decoration: const InputDecoration(
                        labelText: 'Stérilisé',
                        prefixIcon: Icon(Icons.healing),
                      ),
                      items: const [
                        DropdownMenuItem(value: true, child: Text('Oui')),
                        DropdownMenuItem(value: false, child: Text('Non')),
                      ],
                      onChanged: (value) => setState(() => _isSterilized = value),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Description
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  prefixIcon: Icon(Icons.description),
                ),
                maxLines: 4,
                maxLength: 1000,
              ),
              const SizedBox(height: 24),

              // Statuts
              Text(
                'Statuts *',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: AnimalStatus.values.map((status) {
                  return FilterChip(
                    label: Text(_getStatusLabel(status)),
                    selected: _selectedStatus.contains(status),
                    onSelected: (selected) {
                      setState(() {
                        if (selected) {
                          _selectedStatus.add(status);
                        } else {
                          _selectedStatus.remove(status);
                        }
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),

              // Traits/Caractère
              Text(
                'Caractère',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: AnimalTrait.values.map((trait) {
                  return FilterChip(
                    label: Text(_getTraitLabel(trait)),
                    selected: _selectedTraits.contains(trait),
                    onSelected: (selected) {
                      setState(() {
                        if (selected) {
                          _selectedTraits.add(trait);
                        } else {
                          _selectedTraits.remove(trait);
                        }
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 32),

              // Bouton Créer
              ElevatedButton(
                onPressed: animalState.isCreating ? null : _handleCreate,
                child: animalState.isCreating
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Créer l\'animal'),
              ),
            ],
          ),
        ),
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
