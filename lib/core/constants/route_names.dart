/// Noms des routes (alternative aux constantes de chaînes)
enum RouteNames {
  splash,
  login,
  register,
  home,
}

extension RouteNamesExtension on RouteNames {
  String get path {
    switch (this) {
      case RouteNames.splash:
        return '/';
      case RouteNames.login:
        return '/login';
      case RouteNames.register:
        return '/register';
      case RouteNames.home:
        return '/home';
    }
  }
}
