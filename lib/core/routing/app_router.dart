import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/adoption/presentation/pages/adoption_detail_screen.dart';
import '../../features/adoption/presentation/pages/adoption_list_screen.dart';
import '../../features/animal/presentation/pages/animal_detail_screen.dart';
import '../../features/animal/presentation/pages/popular_animals_screen.dart';
import '../../features/favorites/presentation/pages/favorites_screen.dart';
import '../../features/moderation/presentation/pages/admin_validation_screen.dart';
import '../../features/moderation/presentation/pages/moderation_screen.dart';
import '../../features/animal/presentation/pages/create_animal_screen.dart';
import '../../features/auth/presentation/pages/login_screen.dart';
import '../../features/auth/presentation/pages/register_screen.dart';
import '../../features/auth/presentation/pages/enhanced_splash_page.dart';
import '../../features/auth/presentation/pages/onboarding_screen.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/user/presentation/pages/edit_profile_screen.dart';
import '../../features/user/presentation/pages/profile_screen.dart';

/// Configuration du routeur GoRouter
class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        name: 'splash',
        builder: (context, state) => const EnhancedSplashPage(),
      ),
      GoRoute(
        path: '/onboarding',
        name: 'onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        name: 'register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/home',
        name: 'home',
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: '/profile',
        name: 'profile',
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: '/edit-profile',
        name: 'edit-profile',
        builder: (context, state) => const EditProfileScreen(),
      ),
      GoRoute(
        path: '/create-animal',
        name: 'create-animal',
        builder: (context, state) => const CreateAnimalScreen(),
      ),
      GoRoute(
        path: '/animal/:id',
        name: 'animal-detail',
        builder: (context, state) {
          final animalId = state.pathParameters['id']!;
          return AnimalDetailScreen(animalId: animalId);
        },
      ),
      GoRoute(
        path: '/adoptions',
        name: 'adoptions',
        builder: (context, state) => const AdoptionListScreen(),
      ),
      GoRoute(
        path: '/adoption/:id',
        name: 'adoption-detail',
        builder: (context, state) {
          final adoptionId = state.pathParameters['id']!;
          return AdoptionDetailScreen(adoptionId: adoptionId);
        },
      ),
      GoRoute(
        path: '/favorites',
        name: 'favorites',
        builder: (context, state) => const FavoritesScreen(),
      ),
      GoRoute(
        path: '/popular-animals',
        name: 'popular-animals',
        builder: (context, state) => const PopularAnimalsScreen(),
      ),
      GoRoute(
        path: '/moderation',
        name: 'moderation',
        builder: (context, state) => const ModerationScreen(),
      ),
      GoRoute(
        path: '/admin-validation',
        name: 'admin-validation',
        builder: (context, state) => const AdminValidationScreen(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.red,
            ),
            const SizedBox(height: 16),
            Text(
              'Page non trouvée',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              state.uri.toString(),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => context.go('/home'),
              child: const Text('Retour à l\'accueil'),
            ),
          ],
        ),
      ),
    ),
  );
}
