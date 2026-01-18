import 'package:flutter/material.dart';

/// Widget d'état vide réutilisable avec animations
class EmptyStateWidget extends StatelessWidget {
  const EmptyStateWidget({
    super.key,
    required this.icon,
    required this.title,
    this.message,
    this.actionLabel,
    this.onAction,
    this.iconSize = 64,
  });

  final IconData icon;
  final String title;
  final String? message;
  final String? actionLabel;
  final VoidCallback? onAction;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Center(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Icône animée
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.0, end: 1.0),
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeOut,
                builder: (context, value, child) {
                  return Transform.scale(
                    scale: value,
                    child: Opacity(
                      opacity: value,
                      child: Icon(
                        icon,
                        size: iconSize,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 24),
              // Titre
              Text(
                title,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.onSurface,
                ),
                textAlign: TextAlign.center,
              ),
              if (message != null) ...[
                const SizedBox(height: 12),
                Text(
                  message!,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
              if (actionLabel != null && onAction != null) ...[
                const SizedBox(height: 32),
                ElevatedButton.icon(
                  onPressed: onAction,
                  icon: const Icon(Icons.add),
                  label: Text(actionLabel!),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// États vides pré-configurés pour différents cas d'usage
class EmptyStates {
  EmptyStates._();

  static Widget favorites(BuildContext context) {
    return const EmptyStateWidget(
      icon: Icons.favorite_border,
      title: 'Aucun favori',
      message: 'Les animaux que vous ajoutez en favoris apparaîtront ici.',
    );
  }

  static Widget adoptions(BuildContext context) {
    return const EmptyStateWidget(
      icon: Icons.pets,
      title: 'Aucune annonce disponible',
      message: 'Il n\'y a pas d\'annonces d\'adoption pour le moment.',
    );
  }

  static Widget messages(BuildContext context) {
    return const EmptyStateWidget(
      icon: Icons.chat_bubble_outline,
      title: 'Aucun message',
      message: 'Commencez une conversation avec un propriétaire après un match!',
    );
  }

  static Widget search(BuildContext context) {
    return const EmptyStateWidget(
      icon: Icons.search_off,
      title: 'Aucun résultat',
      message: 'Essayez de modifier vos critères de recherche.',
    );
  }

  static Widget reports(BuildContext context) {
    return const EmptyStateWidget(
      icon: Icons.flag_outlined,
      title: 'Aucun signalement',
      message: 'Aucun signalement à traiter pour le moment.',
    );
  }

  static Widget custom({
    required BuildContext context,
    required IconData icon,
    required String title,
    String? message,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    return EmptyStateWidget(
      icon: icon,
      title: title,
      message: message,
      actionLabel: actionLabel,
      onAction: onAction,
    );
  }
}
