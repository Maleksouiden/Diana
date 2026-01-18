import 'package:equatable/equatable.dart';

/// Entité Blocage utilisateur
class BlockEntity extends Equatable {
  const BlockEntity({
    required this.id,
    required this.blockerId, // ID de l'utilisateur qui bloque
    required this.blockedId, // ID de l'utilisateur bloqué
    this.reason, // Raison optionnelle du blocage
    this.createdAt,
  });

  final String id;
  final String blockerId;
  final String blockedId;
  final String? reason;
  final DateTime? createdAt;

  @override
  List<Object?> get props => [id, blockerId, blockedId, reason, createdAt];
}
