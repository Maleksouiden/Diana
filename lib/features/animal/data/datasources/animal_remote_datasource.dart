import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/animal_model.dart';

/// Interface de la source de données distante pour les animaux
abstract class AnimalRemoteDataSource {
  Future<AnimalModel> createAnimal(AnimalModel animal);
  Future<AnimalModel> getAnimalById(String animalId);
  Future<List<AnimalModel>> getAnimalsByOwnerId(String ownerId);
  Future<AnimalModel> updateAnimal(AnimalModel animal);
  Future<AnimalModel> updateAnimalPartial(String animalId, Map<String, dynamic> updates);
  Future<void> deleteAnimal(String animalId);
  Stream<List<AnimalModel>> watchAnimalsByOwnerId(String ownerId);
}

/// Implémentation avec Firestore
class AnimalRemoteDataSourceImpl implements AnimalRemoteDataSource {
  AnimalRemoteDataSourceImpl(
    this._firestore,
    this._firebaseAuth,
  );

  final FirebaseFirestore _firestore;
  final FirebaseAuth _firebaseAuth;

  CollectionReference<Map<String, dynamic>> get _animalsCollection =>
      _firestore.collection(AppConstants.animalsCollection);

  @override
  Future<AnimalModel> createAnimal(AnimalModel animal) async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser == null) {
        throw const ServerException('No authenticated user');
      }

      // Vérifier que l'ownerId correspond à l'utilisateur connecté
      if (animal.ownerId != currentUser.uid) {
        throw const ServerException('Cannot create animal for another user');
      }

      final data = animal.toFirestore();
      data['createdAt'] = FieldValue.serverTimestamp();
      data['updatedAt'] = FieldValue.serverTimestamp();

      final docRef = await _animalsCollection.add(data);
      return getAnimalById(docRef.id);
    } on FirebaseException catch (e) {
      throw ServerException('Failed to create animal: ${e.message}');
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(e.toString());
    }
  }

  @override
  Future<AnimalModel> getAnimalById(String animalId) async {
    try {
      final doc = await _animalsCollection.doc(animalId).get();

      if (!doc.exists) {
        throw const ServerException('Animal not found');
      }

      return AnimalModel.fromFirestore(doc);
    } on FirebaseException catch (e) {
      throw ServerException('Failed to get animal: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<AnimalModel>> getAnimalsByOwnerId(String ownerId) async {
    try {
      final querySnapshot = await _animalsCollection
          .where('ownerId', isEqualTo: ownerId)
          .get();

      return querySnapshot.docs
          .map((doc) => AnimalModel.fromFirestore(doc))
          .toList();
    } on FirebaseException catch (e) {
      throw ServerException('Failed to get animals: ${e.message}');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<AnimalModel> updateAnimal(AnimalModel animal) async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser == null) {
        throw const ServerException('No authenticated user');
      }

      // Vérifier que l'animal appartient à l'utilisateur connecté
      if (animal.ownerId != currentUser.uid) {
        throw const ServerException('Cannot update another user animal');
      }

      final updates = animal.toFirestore();
      updates['updatedAt'] = FieldValue.serverTimestamp();

      await _animalsCollection.doc(animal.id).set(
            updates,
            SetOptions(merge: true),
          );

      return getAnimalById(animal.id);
    } on FirebaseException catch (e) {
      throw ServerException('Failed to update animal: ${e.message}');
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(e.toString());
    }
  }

  @override
  Future<AnimalModel> updateAnimalPartial(
    String animalId,
    Map<String, dynamic> updates,
  ) async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser == null) {
        throw const ServerException('No authenticated user');
      }

      // Vérifier que l'animal appartient à l'utilisateur
      final animal = await getAnimalById(animalId);
      if (animal.ownerId != currentUser.uid) {
        throw const ServerException('Cannot update another user animal');
      }

      final updateData = Map<String, dynamic>.from(updates);
      updateData['updatedAt'] = FieldValue.serverTimestamp();

      await _animalsCollection.doc(animalId).update(updateData);

      return getAnimalById(animalId);
    } on FirebaseException catch (e) {
      throw ServerException('Failed to update animal: ${e.message}');
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> deleteAnimal(String animalId) async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser == null) {
        throw const ServerException('No authenticated user');
      }

      // Vérifier que l'animal appartient à l'utilisateur
      final animal = await getAnimalById(animalId);
      if (animal.ownerId != currentUser.uid) {
        throw const ServerException('Cannot delete another user animal');
      }

      await _animalsCollection.doc(animalId).delete();
    } on FirebaseException catch (e) {
      throw ServerException('Failed to delete animal: ${e.message}');
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(e.toString());
    }
  }

  @override
  Stream<List<AnimalModel>> watchAnimalsByOwnerId(String ownerId) {
    try {
      return _animalsCollection
          .where('ownerId', isEqualTo: ownerId)
          .snapshots()
          .map((snapshot) => snapshot.docs
              .map((doc) => AnimalModel.fromFirestore(doc))
              .toList());
    } catch (e) {
      throw ServerException('Failed to watch animals: $e');
    }
  }
}
