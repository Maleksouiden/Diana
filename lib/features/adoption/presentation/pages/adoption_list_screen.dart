import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/error/error_handler.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../domain/entities/adoption_entity.dart';
import '../providers/adoption_providers.dart';

/// Écran de liste des annonces d'adoption
class AdoptionListScreen extends ConsumerStatefulWidget {
  const AdoptionListScreen({super.key});

  @override
  ConsumerState<AdoptionListScreen> createState() => _AdoptionListScreenState();
}

class _AdoptionListScreenState extends ConsumerState<AdoptionListScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(adoptionControllerProvider.notifier).loadOpenAdoptions();
    });
  }

  @override
  Widget build(BuildContext context) {
    final adoptionState = ref.watch(adoptionControllerProvider);

    ref.listen(adoptionControllerProvider, (previous, next) {
      if (next.error != null) {
        ErrorHandler.showError(context, next.error!);
        ref.read(adoptionControllerProvider.notifier).clearError();
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Adoptions'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              // TODO: Navigation vers écran de création d'annonce
            },
          ),
        ],
      ),
      body: adoptionState.isLoading
          ? const LoadingWidget()
          : adoptionState.adoptions.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.pets,
                        size: 64,
                        color: Colors.grey.shade400,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Aucune annonce disponible',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ],
                  ),
                )
              : RefreshIndicator(
                  onRefresh: () async {
                    await ref
                        .read(adoptionControllerProvider.notifier)
                        .loadOpenAdoptions();
                  },
                  child: ListView.builder(
                    padding: const EdgeInsets.all(8),
                    itemCount: adoptionState.adoptions.length,
                    itemBuilder: (context, index) {
                      final adoption = adoptionState.adoptions[index];
                      return _buildAdoptionCard(context, adoption);
                    },
                  ),
                ),
    );
  }

  Widget _buildAdoptionCard(BuildContext context, AdoptionEntity adoption) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: InkWell(
        onTap: () {
          context.push('/adoption/${adoption.id}');
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      adoption.title,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                  Chip(
                    label: Text(_getStatusLabel(adoption.status)),
                    backgroundColor: _getStatusColor(adoption.status),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              if (adoption.location != null) ...[
                Row(
                  children: [
                    Icon(Icons.location_on, size: 16, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(
                      adoption.location!,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
              ],
              Text(
                adoption.description,
                style: Theme.of(context).textTheme.bodyMedium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              if (adoption.photos.isNotEmpty) ...[
                const SizedBox(height: 8),
                SizedBox(
                  height: 100,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: adoption.photos.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            adoption.photos[index],
                            width: 100,
                            height: 100,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                width: 100,
                                height: 100,
                                color: Colors.grey.shade200,
                                child: const Icon(Icons.image),
                              );
                            },
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  String _getStatusLabel(AdoptionStatus status) {
    switch (status) {
      case AdoptionStatus.open:
        return 'Ouverte';
      case AdoptionStatus.pending:
        return 'En cours';
      case AdoptionStatus.closed:
        return 'Fermée';
    }
  }

  Color _getStatusColor(AdoptionStatus status) {
    switch (status) {
      case AdoptionStatus.open:
        return Colors.green.shade100;
      case AdoptionStatus.pending:
        return Colors.orange.shade100;
      case AdoptionStatus.closed:
        return Colors.grey.shade300;
    }
  }
}
