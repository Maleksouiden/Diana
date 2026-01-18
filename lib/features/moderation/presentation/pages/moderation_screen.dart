import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/error/error_handler.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../domain/entities/report_entity.dart';
import '../providers/moderation_providers.dart';

/// Écran de modération (admin)
class ModerationScreen extends ConsumerStatefulWidget {
  const ModerationScreen({super.key});

  @override
  ConsumerState<ModerationScreen> createState() => _ModerationScreenState();
}

class _ModerationScreenState extends ConsumerState<ModerationScreen> {
  ReportStatus? _selectedStatus;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(moderationControllerProvider.notifier).loadReports();
    });
  }

  @override
  Widget build(BuildContext context) {
    final moderationState = ref.watch(moderationControllerProvider);

    ref.listen(moderationControllerProvider, (previous, next) {
      if (next.error != null) {
        ErrorHandler.showError(context, next.error!);
        ref.read(moderationControllerProvider.notifier).clearError();
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Modération'),
      ),
      body: Column(
        children: [
          // Filtres
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildFilterChip('Tous', null),
                  _buildFilterChip('En attente', ReportStatus.pending),
                  _buildFilterChip('Traité', ReportStatus.reviewed),
                  _buildFilterChip('Résolu', ReportStatus.resolved),
                  _buildFilterChip('Rejeté', ReportStatus.dismissed),
                ],
              ),
            ),
          ),
          // Liste des signalements
          Expanded(
            child: moderationState.isLoading
                ? const LoadingWidget()
                : moderationState.reports.isEmpty
                    ? const Center(
                        child: Text('Aucun signalement'),
                      )
                    : RefreshIndicator(
                        onRefresh: () async {
                          await ref
                              .read(moderationControllerProvider.notifier)
                              .loadReports(status: _selectedStatus);
                        },
                        child: ListView.builder(
                          itemCount: moderationState.reports.length,
                          itemBuilder: (context, index) {
                            final report = moderationState.reports[index];
                            return _buildReportCard(report);
                          },
                        ),
                      ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, ReportStatus? status) {
    final isSelected = _selectedStatus == status;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (selected) {
          setState(() {
            _selectedStatus = selected ? status : null;
          });
          ref
              .read(moderationControllerProvider.notifier)
              .loadReports(status: _selectedStatus);
        },
      ),
    );
  }

  Widget _buildReportCard(ReportEntity report) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: ListTile(
        title: Text(_getReportTypeLabel(report.reportType)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Raison: ${_getReportReasonLabel(report.reportReason)}'),
            if (report.description != null)
              Text('Description: ${report.description}'),
            Text('Statut: ${_getStatusLabel(report.status)}'),
            Text('Signalé le: ${_formatDate(report.createdAt)}'),
          ],
        ),
        trailing: PopupMenuButton<String>(
          onSelected: (value) {
            _handleStatusUpdate(report, value);
          },
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: 'reviewed',
              child: Text('Marquer comme traité'),
            ),
            const PopupMenuItem(
              value: 'resolved',
              child: Text('Résoudre'),
            ),
            const PopupMenuItem(
              value: 'dismissed',
              child: Text('Rejeter'),
            ),
          ],
        ),
        onTap: () {
          // Afficher les détails du signalement
        },
      ),
    );
  }

  Future<void> _handleStatusUpdate(
    ReportEntity report,
    String action,
  ) async {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) return;

    ReportStatus newStatus;
    switch (action) {
      case 'reviewed':
        newStatus = ReportStatus.reviewed;
        break;
      case 'resolved':
        newStatus = ReportStatus.resolved;
        break;
      case 'dismissed':
        newStatus = ReportStatus.dismissed;
        break;
      default:
        return;
    }

    await ref.read(moderationControllerProvider.notifier).updateReportStatus(
          reportId: report.id,
          status: newStatus,
          resolvedBy: currentUser.uid,
        );

    if (mounted &&
        ref.read(moderationControllerProvider).error == null) {
      ErrorHandler.showSuccess(context, 'Statut mis à jour');
    }
  }

  String _getReportTypeLabel(ReportType type) {
    switch (type) {
      case ReportType.profile:
        return 'Signalement de profil';
      case ReportType.message:
        return 'Signalement de message';
      case ReportType.animal:
        return 'Signalement d\'animal';
      case ReportType.adoption:
        return 'Signalement d\'annonce';
    }
  }

  String _getReportReasonLabel(ReportReason reason) {
    switch (reason) {
      case ReportReason.spam:
        return 'Spam';
      case ReportReason.inappropriateContent:
        return 'Contenu inapproprié';
      case ReportReason.harassment:
        return 'Harcèlement';
      case ReportReason.fakeProfile:
        return 'Profil fictif';
      case ReportReason.other:
        return 'Autre';
    }
  }

  String _getStatusLabel(ReportStatus status) {
    switch (status) {
      case ReportStatus.pending:
        return 'En attente';
      case ReportStatus.reviewed:
        return 'Traité';
      case ReportStatus.resolved:
        return 'Résolu';
      case ReportStatus.dismissed:
        return 'Rejeté';
    }
  }

  String _formatDate(DateTime? date) {
    if (date == null) return 'Date inconnue';
    return '${date.day}/${date.month}/${date.year}';
  }
}
