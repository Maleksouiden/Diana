import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/match_entity.dart';
import '../repositories/match_repository.dart';

/// Use case pour effectuer un swipe
class SwipeUseCase {
  SwipeUseCase(this._repository);

  final MatchRepository _repository;

  Future<Either<Failure, MatchEntity>> call({
    required String userId,
    required String animalId,
    required String targetUserId,
    required String targetAnimalId,
    required SwipeType swipeType,
  }) {
    return _repository.swipe(
      userId: userId,
      animalId: animalId,
      targetUserId: targetUserId,
      targetAnimalId: targetAnimalId,
      swipeType: swipeType,
    );
  }
}

/// Use case pour vérifier un match
class CheckMatchUseCase {
  CheckMatchUseCase(this._repository);

  final MatchRepository _repository;

  Future<Either<Failure, bool>> call({
    required String userId,
    required String targetUserId,
    required String animalId,
    required String targetAnimalId,
  }) {
    return _repository.checkMatch(
      userId: userId,
      targetUserId: targetUserId,
      animalId: animalId,
      targetAnimalId: targetAnimalId,
    );
  }
}
