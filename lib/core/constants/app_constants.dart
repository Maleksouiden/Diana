/// Constantes globales de l'application
class AppConstants {
  AppConstants._();

  // Application
  static const String appName = 'Animal Match App';

  // Network
  static const String baseUrl = 'https://api.example.com';
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);

  // Firebase Collections
  static const String usersCollection = 'users';
  static const String animalsCollection = 'animals';
  static const String matchesCollection = 'matches';
  static const String chatsCollection = 'chats';
  static const String messagesCollection = 'messages';
  static const String adoptionsCollection = 'adoptions';
  static const String adoptionRequestsCollection = 'adoption_requests';
  static const String favoritesCollection = 'favorites';
  static const String likesCollection = 'likes';
  static const String commentsCollection = 'comments';
  static const String reportsCollection = 'reports';
  static const String blocksCollection = 'blocks';
}
