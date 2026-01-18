import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/injection_container.dart' as di;
import '../../../../core/error/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../adoption/domain/entities/adoption_entity.dart';
import '../../../adoption/domain/repositories/adoption_repository.dart';

/// Écran de validation des annonces par l'admin
class AdminValidationScreen extends ConsumerStatefulWidget {
  const AdminValidationScreen({super.key});

  @override
  ConsumerState<AdminValidationScreen> createState() =>
      _AdminValidationScreenState();
}

class _AdminValidationScreenState
    extends ConsumerState<AdminValidationScreen> {
  @override
  void initState() {
    super.initState();
    _loadPendingAdoptions();
  }

  Future<void> _loadPendingAdoptions() async {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Validation des Annonces'),
      ),
      body: FutureBuilder<Either<Failure, List<AdoptionEntity>>>(
        future: di.sl<AdoptionRepository>().getPendingAdoptions(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingWidget();
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('Erreur: ${snapshot.error}'),
            );
          }

          return snapshot.data?.fold(
            (failure) => Center(
              child: Text('Erreur: ${failure.message}'),
            ),
            (adoptions) {
              if (adoptions.isEmpty) {
                return const Center(
                  child: Text('Aucune annonce en attente de validation'),
                );
              }

              return RefreshIndicator(
                onRefresh: _loadPendingAdoptions,
                child: ListView.builder(
                  itemCount: adoptions.length,
                  itemBuilder: (context, index) {
                    final adoption = adoptions[index];
                    return _buildAdoptionCard(adoption);
                  },
                ),
              );
            },
          ) ?? const Center(child: Text('Chargement...'));
        },
      ),
    );
  }

  Widget _buildAdoptionCard(AdoptionEntity adoption) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: ListTile(
        title: Text(adoption.title),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(adoption.description),
            const SizedBox(height: 4),
            Text('Propriétaire: ${adoption.ownerId.substring(0, 8)}...'),
            Text('Animal: ${adoption.animalId.substring(0, 8)}...'),
            if (adoption.createdAt != null)
              Text('Créée le: ${_formatDate(adoption.createdAt)}'),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.check, color: Colors.green),
              onPressed: () => _approveAdoption(adoption),
            ),
            IconButton(
              icon: const Icon(Icons.close, color: Colors.red),
              onPressed: () => _rejectAdoption(adoption),
            ),
          ],
        ),
        onTap: () {
          context.push('/adoption/${adoption.id}');
        },
      ),
    );
  }

  Future<void> _approveAdoption(AdoptionEntity adoption) async {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) return;

    final repository = di.sl<AdoptionRepository>();
    final result = await repository.approveAdoption(
      adoptionId: adoption.id,
      adminId: currentUser.uid,
    );

    result.fold(
      (failure) {
        ErrorHandler.showError(context, failure.message ?? 'Erreur');
      },
      (_) {
        ErrorHandler.showSuccess(context, 'Annonce approuvée');
        _loadPendingAdoptions();
      },
    );
  }

  Future<void> _rejectAdoption(AdoptionEntity adoption) async {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) return;

    final repository = di.sl<AdoptionRepository>();
    final result = await repository.rejectAdoption(
      adoptionId: adoption.id,
      adminId: currentUser.uid,
    );

    result.fold(
      (failure) {
        ErrorHandler.showError(context, failure.message ?? 'Erreur');
      },
      (_) {
        ErrorHandler.showSuccess(context, 'Annonce rejetée');
        _loadPendingAdoptions();
      },
    );
  }

  String _formatDate(DateTime? date) {
    if (date == null) return 'Date inconnue';
    return '${date.day}/${date.month}/${date.year}';
  }
}
