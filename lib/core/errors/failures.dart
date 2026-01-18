import 'package:equatable/equatable.dart';

/// Classe de base pour les erreurs de l'application
abstract class Failure extends Equatable {
  const Failure([this.message]);

  final String? message;

  @override
  List<Object?> get props => [message];
}

/// Erreur liée au serveur
class ServerFailure extends Failure {
  const ServerFailure([super.message]);
}

/// Erreur liée au cache/local storage
class CacheFailure extends Failure {
  const CacheFailure([super.message]);
}

/// Erreur liée au réseau
class NetworkFailure extends Failure {
  const NetworkFailure([super.message]);
}

/// Erreur d'authentification
class AuthFailure extends Failure {
  const AuthFailure([super.message]);
}

/// Erreur de validation
class ValidationFailure extends Failure {
  const ValidationFailure([super.message]);
}
