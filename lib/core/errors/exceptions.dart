/// Classe de base pour les exceptions de l'application
abstract class AppException implements Exception {
  const AppException([this.message]);

  final String? message;
}

/// Exception liée au serveur
class ServerException extends AppException {
  const ServerException([super.message]);
}

/// Exception liée au cache
class CacheException extends AppException {
  const CacheException([super.message]);
}

/// Exception liée au réseau
class NetworkException extends AppException {
  const NetworkException([super.message]);
}

/// Exception d'authentification
class AuthException extends AppException {
  const AuthException([super.message]);
}
