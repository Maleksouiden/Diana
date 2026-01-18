import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/error/error_handler.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../domain/entities/adoption_entity.dart';
import '../providers/adoption_providers.dart';

/// Écran de détail d'une annonce d'adoption
class AdoptionDetailScreen extends ConsumerStatefulWidget {
  const AdoptionDetailScreen({
    super.key,
    required this.adoptionId,
  });

  final String adoptionId;

  @override
  ConsumerState<AdoptionDetailScreen> createState() =>
      _AdoptionDetailScreenState();
}

class _AdoptionDetailScreenState extends ConsumerState<AdoptionDetailScreen> {
  final _messageController = TextEditingController();
  bool _showRequestForm = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(adoptionControllerProvider.notifier)
          .loadAdoption(widget.adoptionId);
    });
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _handleSendRequest() async {
    if (_messageController.text.trim().isEmpty) {
      ErrorHandler.showError(context, 'Veuillez saisir un message');
      return;
    }

    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) {
      ErrorHandler.showError(context, 'Utilisateur non connecté');
      return;
    }

    final adoption = ref.read(adoptionControllerProvider).currentAdoption;
    if (adoption == null) return;

    final request = AdoptionRequestEntity(
      id: '', // Sera généré par Firestore
      adoptionId: adoption.id,
      applicantId: currentUser.uid,
      message: _messageController.text.trim(),
    );

    await ref.read(adoptionControllerProvider.notifier).sendAdoptionRequest(request);

    if (mounted) {
      final state = ref.read(adoptionControllerProvider);
      if (state.error == null) {
        setState(() {
          _showRequestForm = false;
          _messageController.clear();
        });
        ErrorHandler.showSuccess(context, 'Demande envoyée avec succès');
      }
    }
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
        title: const Text('Détails de l\'annonce'),
      ),
      body: adoptionState.isLoading
          ? const LoadingWidget()
          : adoptionState.currentAdoption == null
              ? Center(
                  child: Text(
                    'Annonce non trouvée',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                )
              : _buildAdoptionDetail(adoptionState.currentAdoption!),
      bottomNavigationBar: adoptionState.currentAdoption?.status ==
              AdoptionStatus.open
          ? _buildRequestButton(adoptionState.currentAdoption!)
          : null,
    );
  }

  Widget _buildAdoptionDetail(AdoptionEntity adoption) {
    final currentUser = FirebaseAuth.instance.currentUser;
    final isOwner = currentUser?.uid == adoption.ownerId;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Photos
          if (adoption.photos.isNotEmpty)
            SizedBox(
              height: 250,
              child: PageView.builder(
                itemCount: adoption.photos.length,
                itemBuilder: (context, index) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      adoption.photos[index],
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey.shade200,
                          child: const Icon(Icons.image, size: 64),
                        );
                      },
                    ),
                  );
                },
              ),
            )
          else
            Container(
              height: 250,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.pets, size: 64, color: Colors.grey),
            ),
          const SizedBox(height: 24),

          // Titre et statut
          Row(
            children: [
              Expanded(
                child: Text(
                  adoption.title,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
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
          const SizedBox(height: 16),

          // Localisation
          if (adoption.location != null) ...[
            Row(
              children: [
                const Icon(Icons.location_on, size: 20),
                const SizedBox(width: 8),
                Text(
                  adoption.location!,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ],
            ),
            const SizedBox(height: 16),
          ],

          // Description
          Text(
            'Description',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            adoption.description,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 24),

          // Conditions
          if (adoption.requirements != null) ...[
            Text(
              'Conditions d\'adoption',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              adoption.requirements!,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 24),
          ],

          // Demandes (si propriétaire)
          if (isOwner) ...[
            Text(
              'Demandes d\'adoption',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            _buildRequestsList(),
          ],
        ],
      ),
    );
  }

  Widget _buildRequestsList() {
    final requests = ref.watch(adoptionControllerProvider).requests;

    if (requests.isEmpty) {
      return const Card(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Text('Aucune demande pour le moment'),
        ),
      );
    }

    return Column(
      children: requests.map((request) {
        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            title: Text('Demande #${request.id.substring(0, 8)}'),
            subtitle: Text(request.message),
            trailing: Chip(
              label: Text(_getRequestStatusLabel(request.status)),
            ),
            onTap: () {
              // TODO: Dialog pour accepter/refuser
            },
          ),
        );
      }).toList(),
    );
  }

  Widget _buildRequestButton(AdoptionEntity adoption) {
    if (_showRequestForm) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _messageController,
              decoration: const InputDecoration(
                labelText: 'Message de motivation',
                hintText: 'Expliquez pourquoi vous souhaitez adopter...',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      setState(() {
                        _showRequestForm = false;
                        _messageController.clear();
                      });
                    },
                    child: const Text('Annuler'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: ref.watch(adoptionControllerProvider).isSendingRequest
                        ? null
                        : _handleSendRequest,
                    child: ref.watch(adoptionControllerProvider).isSendingRequest
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Envoyer'),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(16),
      child: ElevatedButton.icon(
        onPressed: () {
          setState(() {
            _showRequestForm = true;
          });
        },
        icon: const Icon(Icons.send),
        label: const Text('Envoyer une demande'),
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

  String _getRequestStatusLabel(AdoptionRequestStatus status) {
    switch (status) {
      case AdoptionRequestStatus.pending:
        return 'En attente';
      case AdoptionRequestStatus.accepted:
        return 'Acceptée';
      case AdoptionRequestStatus.rejected:
        return 'Refusée';
      case AdoptionRequestStatus.cancelled:
        return 'Annulée';
    }
  }
}
