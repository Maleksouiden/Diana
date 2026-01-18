import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../../domain/entities/adoption_entity.dart';
import '../models/adoption_model.dart';
import '../models/adoption_request_model.dart';

/// Interface de la source de données distante pour les adoptions
abstract class AdoptionRemoteDataSource {
  Future<AdoptionModel> createAdoption(AdoptionModel adoption);
  Future<AdoptionModel> getAdoptionById(String adoptionId);
  Future<List<AdoptionModel>> getOpenAdoptions();
  Future<List<AdoptionModel>> getPendingAdoptions();
  Future<List<AdoptionModel>> getAdoptionsByOwnerId(String ownerId);
  Future<AdoptionModel> updateAdoption(AdoptionModel adoption);
  Future<AdoptionModel> closeAdoption(String adoptionId);
  Future<AdoptionModel> approveAdoption({
    required String adoptionId,
    required String adminId,
  });
  Future<AdoptionModel> rejectAdoption({
    required String adoptionId,
    required String adminId,
    String? reason,
  });
  Future<AdoptionRequestModel> createAdoptionRequest(AdoptionRequestModel request);
  Future<List<AdoptionRequestModel>> getRequestsByAdoptionId(String adoptionId);
  Future<List<AdoptionRequestModel>> getRequestsByApplicantId(String applicantId);
  Future<AdoptionRequestModel> updateRequestStatus({
    required String requestId,
    required AdoptionRequestStatus status,
  });
  Future<void> deleteAdoption(String adoptionId);
}

/// Implémentation avec Firestore
class AdoptionRemoteDataSourceImpl implements AdoptionRemoteDataSource {
  AdoptionRemoteDataSourceImpl(
    this._firestore,
    this._firebaseAuth,
  );

  final FirebaseFirestore _firestore;
  final FirebaseAuth _firebaseAuth;

  CollectionReference<Map<String, dynamic>> get _adoptionsCollection =>
      _firestore.collection(AppConstants.adoptionsCollection);

  CollectionReference<Map<String, dynamic>> get _requestsCollection =>
      _firestore.collection(AppConstants.adoptionRequestsCollection);

  @override
  Future<AdoptionModel> createAdoption(AdoptionModel adoption) async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser == null) {
        throw const ServerException('No authenticated user');
      }

      if (adoption.ownerId != currentUser.uid) {
        throw const ServerException('Cannot create adoption for another user');
      }

      final data = adoption.toFirestore();
      data['createdAt'] = FieldValue.serverTimestamp();
      data['updatedAt'] = FieldValue.serverTimestamp();

      final docRef = await _adoptionsCollection.add(data);
      return getAdoptionById(docRef.id);
    } on FirebaseException catch (e) {
      throw ServerException('Failed to create adoption: ${e.message}');
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(e.toString());
    }
  }

  @override
  Future<AdoptionModel> getAdoptionById(String adoptionId) async {
    try {
      final doc = await _adoptionsCollection.doc(adoptionId).get();

      if (!doc.exists) {
        throw const ServerException('Adoption not found');
      }

      return AdoptionModel.fromFirestore(doc);
    } on FirebaseException catch (e) {
      throw ServerException('Failed to get adoption: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<AdoptionModel>> getOpenAdoptions() async {
    try {
      final querySnapshot = await _adoptionsCollection
          .where('status', isEqualTo: 'open')
          .orderBy('createdAt', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => AdoptionModel.fromFirestore(doc))
          .toList();
    } on FirebaseException catch (e) {
      throw ServerException('Failed to get adoptions: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<AdoptionModel>> getAdoptionsByOwnerId(String ownerId) async {
    try {
      final querySnapshot = await _adoptionsCollection
          .where('ownerId', isEqualTo: ownerId)
          .orderBy('createdAt', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => AdoptionModel.fromFirestore(doc))
          .toList();
    } on FirebaseException catch (e) {
      throw ServerException('Failed to get adoptions: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<AdoptionModel> updateAdoption(AdoptionModel adoption) async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser == null) {
        throw const ServerException('No authenticated user');
      }

      if (adoption.ownerId != currentUser.uid) {
        throw const ServerException('Cannot update another user adoption');
      }

      final updates = adoption.toFirestore();
      updates['updatedAt'] = FieldValue.serverTimestamp();

      await _adoptionsCollection.doc(adoption.id).update(updates);
      return getAdoptionById(adoption.id);
    } on FirebaseException catch (e) {
      throw ServerException('Failed to update adoption: ${e.message}');
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(e.toString());
    }
  }

  @override
  Future<AdoptionModel> closeAdoption(String adoptionId) async {
    try {
      final adoption = await getAdoptionById(adoptionId);
      final currentUser = _firebaseAuth.currentUser;

      if (currentUser == null || adoption.ownerId != currentUser.uid) {
        throw const ServerException('Cannot close another user adoption');
      }

      await _adoptionsCollection.doc(adoptionId).update({
        'status': 'closed',
        'updatedAt': FieldValue.serverTimestamp(),
      });

      return getAdoptionById(adoptionId);
    } on FirebaseException catch (e) {
      throw ServerException('Failed to close adoption: ${e.message}');
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(e.toString());
    }
  }

  @override
  Future<AdoptionRequestModel> createAdoptionRequest(
    AdoptionRequestModel request,
  ) async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser == null) {
        throw const ServerException('No authenticated user');
      }

      if (request.applicantId != currentUser.uid) {
        throw const ServerException('Cannot create request for another user');
      }

      // Vérifier que l'annonce existe et est ouverte
      final adoption = await getAdoptionById(request.adoptionId);
      if (adoption.status != AdoptionStatus.open) {
        throw const ServerException('Adoption is not open');
      }

      // Vérifier qu'il n'y a pas déjà une demande en attente
      final existingRequests = await getRequestsByAdoptionId(request.adoptionId);
      final hasPendingRequest = existingRequests.any(
        (r) => r.applicantId == request.applicantId &&
            r.status == AdoptionRequestStatus.pending,
      );

      if (hasPendingRequest) {
        throw const ServerException('You already have a pending request');
      }

      final data = {
        'adoptionId': request.adoptionId,
        'applicantId': request.applicantId,
        'message': request.message,
        'status': 'pending',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      };

      final docRef = await _requestsCollection.add(data);
      final doc = await docRef.get();
      return AdoptionRequestModel.fromFirestore(doc);
    } on FirebaseException catch (e) {
      throw ServerException('Failed to create request: ${e.message}');
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<AdoptionRequestModel>> getRequestsByAdoptionId(
    String adoptionId,
  ) async {
    try {
      final querySnapshot = await _requestsCollection
          .where('adoptionId', isEqualTo: adoptionId)
          .orderBy('createdAt', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => AdoptionRequestModel.fromFirestore(doc))
          .toList();
    } on FirebaseException catch (e) {
      throw ServerException('Failed to get requests: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<AdoptionRequestModel>> getRequestsByApplicantId(
    String applicantId,
  ) async {
    try {
      final querySnapshot = await _requestsCollection
          .where('applicantId', isEqualTo: applicantId)
          .orderBy('createdAt', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => AdoptionRequestModel.fromFirestore(doc))
          .toList();
    } on FirebaseException catch (e) {
      throw ServerException('Failed to get requests: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<AdoptionRequestModel> updateRequestStatus({
    required String requestId,
    required AdoptionRequestStatus status,
  }) async {
    try {
      final request = await _requestsCollection.doc(requestId).get();
      if (!request.exists) {
        throw const ServerException('Request not found');
      }

      final requestData = request.data()!;
      final adoption = await getAdoptionById(requestData['adoptionId'] as String);
      final currentUser = _firebaseAuth.currentUser;

      if (currentUser == null || adoption.ownerId != currentUser.uid) {
        throw const ServerException('Only adoption owner can update requests');
      }

      await _requestsCollection.doc(requestId).update({
        'status': status == AdoptionRequestStatus.accepted
            ? 'accepted'
            : status == AdoptionRequestStatus.rejected
                ? 'rejected'
                : status == AdoptionRequestStatus.cancelled
                    ? 'cancelled'
                    : 'pending',
        'updatedAt': FieldValue.serverTimestamp(),
      });

      // Si acceptée, fermer l'annonce
      if (status == AdoptionRequestStatus.accepted) {
        await closeAdoption(adoption.id);
      }

      final updatedDoc = await _requestsCollection.doc(requestId).get();
      return AdoptionRequestModel.fromFirestore(updatedDoc);
    } on FirebaseException catch (e) {
      throw ServerException('Failed to update request: ${e.message}');
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> deleteAdoption(String adoptionId) async {
    try {
      final adoption = await getAdoptionById(adoptionId);
      final currentUser = _firebaseAuth.currentUser;

      if (currentUser == null || adoption.ownerId != currentUser.uid) {
        throw const ServerException('Cannot delete another user adoption');
      }

      await _adoptionsCollection.doc(adoptionId).delete();
    } on FirebaseException catch (e) {
      throw ServerException('Failed to delete adoption: ${e.message}');
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<AdoptionModel>> getPendingAdoptions() async {
    try {
      final querySnapshot = await _adoptionsCollection
          .where('status', isEqualTo: 'pending')
          .orderBy('createdAt', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => AdoptionModel.fromFirestore(doc))
          .toList();
    } on FirebaseException catch (e) {
      throw ServerException('Failed to get pending adoptions: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<AdoptionModel> approveAdoption({
    required String adoptionId,
    required String adminId,
  }) async {
    try {
      await _adoptionsCollection.doc(adoptionId).update({
        'status': 'open',
        'updatedAt': FieldValue.serverTimestamp(),
      });

      return getAdoptionById(adoptionId);
    } on FirebaseException catch (e) {
      throw ServerException('Failed to approve adoption: ${e.message}');
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(e.toString());
    }
  }

  @override
  Future<AdoptionModel> rejectAdoption({
    required String adoptionId,
    required String adminId,
    String? reason,
  }) async {
    try {
      await _adoptionsCollection.doc(adoptionId).update({
        'status': 'closed',
        'updatedAt': FieldValue.serverTimestamp(),
      });

      return getAdoptionById(adoptionId);
    } on FirebaseException catch (e) {
      throw ServerException('Failed to reject adoption: ${e.message}');
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(e.toString());
    }
  }
}
