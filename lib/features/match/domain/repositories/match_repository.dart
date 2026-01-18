import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/match_entity.dart';

/// Interface du repository de matching
abstract class MatchRepository {
  /// Enregistre un swipe (like ou pass)
  Future<Either<Failure, MatchEntity>> swipe({
    required String userId,
    required String animalId,
    required String targetUserId,
    required String targetAnimalId,
    required SwipeType swipeType,
  });

  /// Vérifie si deux utilisateurs se sont mutuellement likés (match)
  Future<Either<Failure, bool>> checkMatch({
    required String userId,
    required String targetUserId,
    required String animalId,
    required String targetAnimalId,
  });

  /// Récupère tous les matches d'un utilisateur
  Future<Either<Failure, List<MatchEntity>>> getMatchesByUserId(String userId);

  /// Récupère l'historique des swipes d'un utilisateur
  Future<Either<Failure, List<MatchEntity>>> getSwipesByUserId(String userId);

  /// Supprime un match
  Future<Either<Failure, void>> deleteMatch(String matchId);
}
