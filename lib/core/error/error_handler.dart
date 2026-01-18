import 'package:flutter/material.dart';

import '../constants/app_strings.dart';
import '../utils/app_logger.dart';

/// Gestionnaire d'erreurs global
class ErrorHandler {
  ErrorHandler._();

  /// Affiche une erreur dans un SnackBar
  static void showError(
    BuildContext context,
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) {
    AppLogger.error(message, error, stackTrace, 'ErrorHandler');

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Theme.of(context).colorScheme.error,
          behavior: SnackBarBehavior.floating,
          action: SnackBarAction(
            label: 'OK',
            textColor: Colors.white,
            onPressed: () {},
          ),
        ),
      );
    }
  }

  /// Affiche une erreur générique
  static void showGenericError(BuildContext context) {
    showError(context, AppStrings.errorGeneric);
  }

  /// Affiche une erreur réseau
  static void showNetworkError(BuildContext context) {
    showError(context, AppStrings.errorNetwork);
  }

  /// Affiche un message de succès
  static void showSuccess(
    BuildContext context,
    String message,
  ) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          action: SnackBarAction(
            label: 'OK',
            textColor: Colors.white,
            onPressed: () {},
          ),
        ),
      );
    }
  }
}
