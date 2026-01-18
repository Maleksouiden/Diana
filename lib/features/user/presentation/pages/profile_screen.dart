import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/error/error_handler.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../domain/entities/user_entity.dart';
import '../controllers/user_profile_controller.dart';
import '../providers/user_profile_providers.dart';

/// Écran de profil utilisateur
class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    // Charger le profil au démarrage
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(userProfileControllerProvider.notifier).loadCurrentUserProfile();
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

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon Profil'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              context.push('/edit-profile');
            },
          ),
        ],
      ),
      body: profileState.isLoading
          ? const LoadingWidget()
          : profileState.user == null
              ? Center(
                  child: Text(
                    'Impossible de charger le profil',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                )
              : _buildProfileContent(profileState.user!),
    );
  }

  Widget _buildProfileContent(UserEntity user) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Photo de profil
          Center(
            child: CircleAvatar(
              radius: 60,
              backgroundImage: user.photoUrl != null
                  ? NetworkImage(user.photoUrl!)
                  : null,
              child: user.photoUrl == null
                  ? Icon(
                      Icons.person,
                      size: 60,
                      color: Theme.of(context).colorScheme.primary,
                    )
                  : null,
            ),
          ),
          const SizedBox(height: 24),

          // Nom
          if (user.name != null) ...[
            _buildInfoRow(Icons.person, 'Nom', user.name!),
            const SizedBox(height: 16),
          ],

          // Email
          _buildInfoRow(Icons.email, 'Email', user.email),
          const SizedBox(height: 16),

          // Bio
          if (user.bio != null && user.bio!.isNotEmpty) ...[
            _buildInfoRow(Icons.info, 'Bio', user.bio!),
            const SizedBox(height: 16),
          ],

          // Localisation
          if (user.location != null && user.location!.isNotEmpty) ...[
            _buildInfoRow(Icons.location_on, 'Localisation', user.location!),
            const SizedBox(height: 16),
          ],

          // Préférences
          if (user.preferences.isNotEmpty) ...[
            Text(
              'Préférences',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: user.preferences
                  .map((pref) => Chip(
                        label: Text(_getPreferenceLabel(pref)),
                        avatar: Icon(_getPreferenceIcon(pref)),
                      ))
                  .toList(),
            ),
            const SizedBox(height: 24),
          ],

          // Liste des animaux
          Text(
            'Mes Animaux (${user.animalIds.length})',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          if (user.animalIds.isEmpty)
            Text(
              'Aucun animal enregistré',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey,
                  ),
            )
          else
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: user.animalIds.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: const Icon(Icons.pets),
                  title: Text('Animal ${index + 1}'),
                  subtitle: Text('ID: ${user.animalIds[index]}'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    // TODO: Navigation vers le détail de l'animal
                  },
                );
              },
            ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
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
    );
  }

  String _getPreferenceLabel(UserPreference preference) {
    switch (preference) {
      case UserPreference.adoption:
        return 'Adoption';
      case UserPreference.meeting:
        return 'Rencontre';
      case UserPreference.walk:
        return 'Balade';
    }
  }

  IconData _getPreferenceIcon(UserPreference preference) {
    switch (preference) {
      case UserPreference.adoption:
        return Icons.home;
      case UserPreference.meeting:
        return Icons.favorite;
      case UserPreference.walk:
        return Icons.directions_walk;
    }
  }
}
