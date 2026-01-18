import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/error/error_handler.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../domain/entities/user_entity.dart';
import '../controllers/user_profile_controller.dart';
import '../providers/user_profile_providers.dart';

/// Écran d'édition du profil utilisateur
class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key});

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _bioController;
  late TextEditingController _locationController;
  List<UserPreference> _selectedPreferences = [];

  @override
  void initState() {
    super.initState();
    final profileState = ref.read(userProfileControllerProvider);
    final user = profileState.user;

    _nameController = TextEditingController(text: user?.name ?? '');
    _bioController = TextEditingController(text: user?.bio ?? '');
    _locationController = TextEditingController(text: user?.location ?? '');
    _selectedPreferences = List.from(user?.preferences ?? []);

    // Charger le profil si pas déjà chargé
    if (user == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref
            .read(userProfileControllerProvider.notifier)
            .loadCurrentUserProfile();
      });
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _bioController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  Future<void> _handleSave() async {
    if (_formKey.currentState!.validate()) {
      await ref.read(userProfileControllerProvider.notifier).updateProfile(
            name: _nameController.text.trim().isEmpty
                ? null
                : _nameController.text.trim(),
            bio: _bioController.text.trim().isEmpty
                ? null
                : _bioController.text.trim(),
            location: _locationController.text.trim().isEmpty
                ? null
                : _locationController.text.trim(),
            preferences: _selectedPreferences,
          );

      if (mounted) {
        final state = ref.read(userProfileControllerProvider);
        if (state.error == null) {
          context.pop();
          ErrorHandler.showSuccess(context, 'Profil mis à jour avec succès');
        }
      }
    }
  }

  void _togglePreference(UserPreference preference) {
    setState(() {
      if (_selectedPreferences.contains(preference)) {
        _selectedPreferences.remove(preference);
      } else {
        _selectedPreferences.add(preference);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final profileState = ref.watch(userProfileControllerProvider);

    // Écouter les erreurs
    ref.listen<UserProfileState>(
      userProfileControllerProvider,
      (previous, next) {
        if (next.error != null) {
          ErrorHandler.showError(context, next.error!);
          ref.read(userProfileControllerProvider.notifier).clearError();
        }
      },
    );

    // Synchroniser les controllers avec l'état si le user change
    if (profileState.user != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_nameController.text != (profileState.user?.name ?? '')) {
          _nameController.text = profileState.user?.name ?? '';
        }
        if (_bioController.text != (profileState.user?.bio ?? '')) {
          _bioController.text = profileState.user?.bio ?? '';
        }
        if (_locationController.text != (profileState.user?.location ?? '')) {
          _locationController.text = profileState.user?.location ?? '';
        }
        _selectedPreferences = List.from(profileState.user?.preferences ?? []);
      });
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Modifier le profil'),
        actions: [
          if (profileState.isUpdating)
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            )
          else
            TextButton(
              onPressed: _handleSave,
              child: const Text('Enregistrer'),
            ),
        ],
      ),
      body: profileState.isLoading
          ? const LoadingWidget()
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Photo de profil (placeholder)
                    Center(
                      child: Stack(
                        children: [
                          CircleAvatar(
                            radius: 60,
                            backgroundImage: profileState.user?.photoUrl != null
                                ? NetworkImage(profileState.user!.photoUrl!)
                                : null,
                            child: profileState.user?.photoUrl == null
                                ? Icon(
                                    Icons.person,
                                    size: 60,
                                    color: Theme.of(context).colorScheme.primary,
                                  )
                                : null,
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: CircleAvatar(
                              radius: 20,
                              child: IconButton(
                                icon: const Icon(Icons.camera_alt, size: 20),
                                onPressed: () {
                                  // TODO: Implémenter la sélection de photo
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Nom
                    TextFormField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        labelText: 'Nom',
                        prefixIcon: Icon(Icons.person),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Email (lecture seule)
                    TextFormField(
                      initialValue: profileState.user?.email ?? '',
                      decoration: const InputDecoration(
                        labelText: 'Email',
                        prefixIcon: Icon(Icons.email),
                      ),
                      enabled: false,
                    ),
                    const SizedBox(height: 16),

                    // Bio
                    TextFormField(
                      controller: _bioController,
                      decoration: const InputDecoration(
                        labelText: 'Bio',
                        prefixIcon: Icon(Icons.info),
                        hintText: 'Décrivez-vous en quelques mots...',
                      ),
                      maxLines: 4,
                      maxLength: 500,
                    ),
                    const SizedBox(height: 16),

                    // Localisation
                    TextFormField(
                      controller: _locationController,
                      decoration: const InputDecoration(
                        labelText: 'Localisation',
                        prefixIcon: Icon(Icons.location_on),
                        hintText: 'Ville, Pays',
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Préférences
                    Text(
                      'Préférences',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 8),
                    _buildPreferenceChip(
                      context,
                      UserPreference.adoption,
                      'Adoption',
                      Icons.home,
                    ),
                    const SizedBox(height: 8),
                    _buildPreferenceChip(
                      context,
                      UserPreference.meeting,
                      'Rencontre',
                      Icons.favorite,
                    ),
                    const SizedBox(height: 8),
                    _buildPreferenceChip(
                      context,
                      UserPreference.walk,
                      'Balade',
                      Icons.directions_walk,
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildPreferenceChip(
    BuildContext context,
    UserPreference preference,
    String label,
    IconData icon,
  ) {
    final isSelected = _selectedPreferences.contains(preference);
    return FilterChip(
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18),
          const SizedBox(width: 8),
          Text(label),
        ],
      ),
      selected: isSelected,
      onSelected: (selected) => _togglePreference(preference),
    );
  }
}
