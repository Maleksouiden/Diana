import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/block_entity.dart';
import '../repositories/block_repository.dart';

/// Use case pour bloquer un utilisateur
class BlockUserUseCase {
  BlockUserUseCase(this._repository);

  final BlockRepository _repository;

  Future<Either<Failure, BlockEntity>> call({
    required String blockerId,
    required String blockedId,
    String? reason,
  }) {
    return _repository.blockUser(
      blockerId: blockerId,
      blockedId: blockedId,
      reason: reason,
    );
  }
}

/// Use case pour débloquer un utilisateur
class UnblockUserUseCase {
  UnblockUserUseCase(this._repository);

  final BlockRepository _repository;

  Future<Either<Failure, void>> call({
    required String blockerId,
    required String blockedId,
  }) {
    return _repository.unblockUser(
      blockerId: blockerId,
      blockedId: blockedId,
    );
  }
}

/// Use case pour vérifier si un utilisateur est bloqué
class IsBlockedUseCase {
  IsBlockedUseCase(this._repository);

  final BlockRepository _repository;

  Future<Either<Failure, bool>> call({
    required String blockerId,
    required String blockedId,
  }) {
    return _repository.isBlocked(
      blockerId: blockerId,
      blockedId: blockedId,
    );
  }
}

/// Use case pour récupérer les utilisateurs bloqués
class GetBlockedUsersUseCase {
  GetBlockedUsersUseCase(this._repository);

  final BlockRepository _repository;

  Future<Either<Failure, List<BlockEntity>>> call(String blockerId) {
    return _repository.getBlockedUsers(blockerId);
  }
}
