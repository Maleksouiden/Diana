import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/block_entity.dart';

/// Interface du repository des blocages
abstract class BlockRepository {
  /// Bloque un utilisateur
  Future<Either<Failure, BlockEntity>> blockUser({
    required String blockerId,
    required String blockedId,
    String? reason,
  });

  /// Débloque un utilisateur
  Future<Either<Failure, void>> unblockUser({
    required String blockerId,
    required String blockedId,
  });

  /// Vérifie si un utilisateur est bloqué par un autre
  Future<Either<Failure, bool>> isBlocked({
    required String blockerId,
    required String blockedId,
  });

  /// Récupère tous les utilisateurs bloqués par un utilisateur
  Future<Either<Failure, List<BlockEntity>>> getBlockedUsers(String blockerId);

  /// Vérifie si deux utilisateurs sont mutuellement bloqués
  Future<Either<Failure, bool>> areMutuallyBlocked({
    required String userId1,
    required String userId2,
  });
}
