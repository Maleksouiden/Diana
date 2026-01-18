import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/match_entity.dart';
import '../repositories/match_repository.dart';

/// Use case pour récupérer les matches d'un utilisateur
class GetMatchesUseCase {
  GetMatchesUseCase(this._repository);

  final MatchRepository _repository;

  Future<Either<Failure, List<MatchEntity>>> call(String userId) {
    return _repository.getMatchesByUserId(userId);
  }
}

/// Use case pour récupérer l'historique des swipes
class GetSwipesUseCase {
  GetSwipesUseCase(this._repository);

  final MatchRepository _repository;

  Future<Either<Failure, List<MatchEntity>>> call(String userId) {
    return _repository.getSwipesByUserId(userId);
  }
}
