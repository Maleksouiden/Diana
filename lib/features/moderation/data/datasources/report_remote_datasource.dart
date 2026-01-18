import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../../domain/entities/report_entity.dart';
import '../models/report_model.dart';

/// Interface de la source de données distante pour les signalements
abstract class ReportRemoteDataSource {
  Future<ReportModel> createReport(ReportModel report);
  Future<ReportModel> getReportById(String reportId);
  Future<List<ReportModel>> getAllReports({
    ReportStatus? status,
    int limit = 50,
  });
  Future<List<ReportModel>> getReportsByReporterId(String reporterId);
  Future<ReportModel> updateReportStatus({
    required String reportId,
    required ReportStatus status,
    String? adminNotes,
    String? resolvedBy,
  });
  Future<bool> hasReported({
    required String reporterId,
    required ReportType reportType,
    String? targetUserId,
    String? targetAnimalId,
    String? targetMessageId,
    String? targetAdoptionId,
  });
}

/// Implémentation avec Firestore
class ReportRemoteDataSourceImpl implements ReportRemoteDataSource {
  ReportRemoteDataSourceImpl(
    this._firestore,
    this._firebaseAuth,
  );

  final FirebaseFirestore _firestore;
  final FirebaseAuth _firebaseAuth;

  CollectionReference<Map<String, dynamic>> get _reportsCollection =>
      _firestore.collection(AppConstants.reportsCollection);

  @override
  Future<ReportModel> createReport(ReportModel report) async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser == null || currentUser.uid != report.reporterId) {
        throw const ServerException('Not authorized');
      }

      final data = report.toFirestore();
      data['createdAt'] = FieldValue.serverTimestamp();
      data['updatedAt'] = FieldValue.serverTimestamp();

      final docRef = await _reportsCollection.add(data);
      final doc = await docRef.get();
      return ReportModel.fromFirestore(doc);
    } on FirebaseException catch (e) {
      throw ServerException('Failed to create report: ${e.message}');
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(e.toString());
    }
  }

  @override
  Future<ReportModel> getReportById(String reportId) async {
    try {
      final doc = await _reportsCollection.doc(reportId).get();

      if (!doc.exists) {
        throw const ServerException('Report not found');
      }

      return ReportModel.fromFirestore(doc);
    } on FirebaseException catch (e) {
      throw ServerException('Failed to get report: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<ReportModel>> getAllReports({
    ReportStatus? status,
    int limit = 50,
  }) async {
    try {
      Query<Map<String, dynamic>> query = _reportsCollection;

      if (status != null) {
        query = query.where('status', isEqualTo: _reportStatusToString(status));
      }

      query = query.orderBy('createdAt', descending: true).limit(limit);

      final querySnapshot = await query.get();

      return querySnapshot.docs
          .map((doc) => ReportModel.fromFirestore(doc))
          .toList();
    } on FirebaseException catch (e) {
      throw ServerException('Failed to get reports: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<ReportModel>> getReportsByReporterId(String reporterId) async {
    try {
      final querySnapshot = await _reportsCollection
          .where('reporterId', isEqualTo: reporterId)
          .orderBy('createdAt', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => ReportModel.fromFirestore(doc))
          .toList();
    } on FirebaseException catch (e) {
      throw ServerException('Failed to get reports: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<ReportModel> updateReportStatus({
    required String reportId,
    required ReportStatus status,
    String? adminNotes,
    String? resolvedBy,
  }) async {
    try {
      final updateData = <String, dynamic>{
        'status': _reportStatusToString(status),
        'updatedAt': FieldValue.serverTimestamp(),
      };

      if (adminNotes != null) {
        updateData['adminNotes'] = adminNotes;
      }

      if (resolvedBy != null) {
        updateData['resolvedBy'] = resolvedBy;
      }

      if (status == ReportStatus.resolved || status == ReportStatus.dismissed) {
        updateData['resolvedAt'] = FieldValue.serverTimestamp();
      }

      await _reportsCollection.doc(reportId).update(updateData);

      return getReportById(reportId);
    } on FirebaseException catch (e) {
      throw ServerException('Failed to update report: ${e.message}');
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(e.toString());
    }
  }

  @override
  Future<bool> hasReported({
    required String reporterId,
    required ReportType reportType,
    String? targetUserId,
    String? targetAnimalId,
    String? targetMessageId,
    String? targetAdoptionId,
  }) async {
    try {
      Query<Map<String, dynamic>> query = _reportsCollection
          .where('reporterId', isEqualTo: reporterId)
          .where('reportType', isEqualTo: _reportTypeToString(reportType));

      if (targetUserId != null) {
        query = query.where('targetUserId', isEqualTo: targetUserId);
      }
      if (targetAnimalId != null) {
        query = query.where('targetAnimalId', isEqualTo: targetAnimalId);
      }
      if (targetMessageId != null) {
        query = query.where('targetMessageId', isEqualTo: targetMessageId);
      }
      if (targetAdoptionId != null) {
        query = query.where('targetAdoptionId', isEqualTo: targetAdoptionId);
      }

      final querySnapshot = await query.limit(1).get();
      return querySnapshot.docs.isNotEmpty;
    } on FirebaseException catch (e) {
      throw ServerException('Failed to check report: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  String _reportTypeToString(ReportType type) {
    switch (type) {
      case ReportType.profile:
        return 'profile';
      case ReportType.message:
        return 'message';
      case ReportType.animal:
        return 'animal';
      case ReportType.adoption:
        return 'adoption';
    }
  }

  String _reportStatusToString(ReportStatus status) {
    switch (status) {
      case ReportStatus.pending:
        return 'pending';
      case ReportStatus.reviewed:
        return 'reviewed';
      case ReportStatus.resolved:
        return 'resolved';
      case ReportStatus.dismissed:
        return 'dismissed';
    }
  }
}
