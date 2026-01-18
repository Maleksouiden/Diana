import 'package:flutter/material.dart';

/// Configuration globale pour les widgets d'erreur
class GlobalErrorWidgetConfig {
  GlobalErrorWidgetConfig._();

  /// Configure le builder d'erreur global
  static void configure() {
    ErrorWidget.builder = (FlutterErrorDetails details) {
      // Logger l'erreur
      debugPrint('Global Error: ${details.exception}');
      debugPrint('Stack trace: ${details.stack}');

      // Afficher une page d'erreur personnalisée
      return Material(
        child: Container(
          color: Colors.white,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.error_outline,
                  size: 64,
                  color: Colors.red,
                ),
                const SizedBox(height: 16),
                const Text(
                  'Une erreur est survenue',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Text(
                    details.exception.toString(),
                    style: const TextStyle(fontSize: 12),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    };
  }
}

/// Widget wrapper pour gérer les erreurs dans le widget tree
class GlobalErrorWidget extends StatelessWidget {
  const GlobalErrorWidget({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return child;
  }
}
