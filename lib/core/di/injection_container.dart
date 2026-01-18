import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';

import '../../features/auth/data/datasources/auth_remote_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/get_current_user_usecase.dart';
import '../../features/auth/domain/usecases/sign_in_with_apple_usecase.dart';
import '../../features/auth/domain/usecases/sign_in_with_email_usecase.dart';
import '../../features/auth/domain/usecases/sign_in_with_facebook_usecase.dart';
import '../../features/auth/domain/usecases/sign_in_with_google_usecase.dart';
import '../../features/auth/domain/usecases/sign_out_usecase.dart';
import '../../features/auth/domain/usecases/sign_up_with_email_usecase.dart';
import '../../features/user/data/datasources/user_remote_datasource.dart';
import '../../features/user/data/repositories/user_repository_impl.dart';
import '../../features/user/domain/repositories/user_repository.dart';
import '../../features/user/domain/usecases/get_user_profile_usecase.dart';
import '../../features/user/domain/usecases/update_user_profile_usecase.dart';
import '../../features/animal/data/datasources/animal_remote_datasource.dart';
import '../../features/animal/data/repositories/animal_repository_impl.dart';
import '../../features/animal/domain/repositories/animal_repository.dart';
import '../../features/animal/domain/usecases/create_animal_usecase.dart';
import '../../features/animal/domain/usecases/delete_animal_usecase.dart';
import '../../features/animal/domain/usecases/get_animal_usecase.dart';
import '../../features/animal/domain/usecases/update_animal_usecase.dart';
import '../../features/adoption/data/datasources/adoption_remote_datasource.dart';
import '../../features/adoption/data/repositories/adoption_repository_impl.dart';
import '../../features/adoption/domain/repositories/adoption_repository.dart';
import '../../features/adoption/domain/usecases/adoption_request_usecase.dart';
import '../../features/adoption/domain/usecases/create_adoption_usecase.dart';
import '../../features/adoption/domain/usecases/get_adoption_usecase.dart';
import '../../features/favorites/data/datasources/favorite_remote_datasource.dart';
import '../../features/favorites/data/repositories/favorite_repository_impl.dart';
import '../../features/favorites/domain/repositories/favorite_repository.dart';
import '../../features/favorites/domain/usecases/favorite_usecase.dart';
import '../../features/animal/data/datasources/comment_remote_datasource.dart';
import '../../features/animal/data/datasources/like_remote_datasource.dart';
import '../../features/animal/data/repositories/comment_repository_impl.dart';
import '../../features/animal/data/repositories/like_repository_impl.dart';
import '../../features/animal/domain/repositories/comment_repository.dart';
import '../../features/animal/domain/repositories/like_repository.dart';
import '../../features/animal/domain/usecases/comment_usecase.dart';
import '../../features/animal/domain/usecases/like_usecase.dart';
import '../../features/moderation/data/datasources/block_remote_datasource.dart';
import '../../features/moderation/data/datasources/report_remote_datasource.dart';
import '../../features/moderation/data/repositories/block_repository_impl.dart';
import '../../features/moderation/data/repositories/report_repository_impl.dart';
import '../../features/moderation/domain/repositories/block_repository.dart';
import '../../features/moderation/domain/repositories/report_repository.dart';
import '../../features/moderation/domain/usecases/block_usecase.dart';
import '../../features/moderation/domain/usecases/report_usecase.dart';

/// Service locator pour l'injection de dépendances
final sl = GetIt.instance;

/// Initialise l'injection de dépendances
Future<void> init() async {
  // Data Sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(FirebaseAuth.instance),
  );

  // Repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl()),
  );

  // Use Cases - Auth
  sl.registerLazySingleton(() => SignInWithEmailUseCase(sl()));
  sl.registerLazySingleton(() => SignUpWithEmailUseCase(sl()));
  sl.registerLazySingleton(() => SignInWithGoogleUseCase(sl()));
  sl.registerLazySingleton(() => SignInWithFacebookUseCase(sl()));
  sl.registerLazySingleton(() => SignInWithAppleUseCase(sl()));
  sl.registerLazySingleton(() => SignOutUseCase(sl()));
  sl.registerLazySingleton(() => GetCurrentUserUseCase(sl()));

  // Data Sources - User
  sl.registerLazySingleton<UserRemoteDataSource>(
    () => UserRemoteDataSourceImpl(
      FirebaseFirestore.instance,
      FirebaseAuth.instance,
    ),
  );

  // Repositories - User
  sl.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(sl()),
  );

  // Use Cases - User
  sl.registerLazySingleton(() => GetUserProfileUseCase(sl()));
  sl.registerLazySingleton(() => GetCurrentUserProfileUseCase(sl()));
  sl.registerLazySingleton(() => UpdateUserProfileUseCase(sl()));
  sl.registerLazySingleton(() => UpdateUserProfilePartialUseCase(sl()));

  // Data Sources - Animal
  sl.registerLazySingleton<AnimalRemoteDataSource>(
    () => AnimalRemoteDataSourceImpl(
      FirebaseFirestore.instance,
      FirebaseAuth.instance,
    ),
  );

  // Repositories - Animal
  sl.registerLazySingleton<AnimalRepository>(
    () => AnimalRepositoryImpl(sl()),
  );

  // Use Cases - Animal
  sl.registerLazySingleton(() => CreateAnimalUseCase(sl()));
  sl.registerLazySingleton(() => GetAnimalByIdUseCase(sl()));
  sl.registerLazySingleton(() => GetAnimalsByOwnerIdUseCase(sl()));
  sl.registerLazySingleton(() => UpdateAnimalUseCase(sl()));
  sl.registerLazySingleton(() => DeleteAnimalUseCase(sl()));

  // Data Sources - Adoption
  sl.registerLazySingleton<AdoptionRemoteDataSource>(
    () => AdoptionRemoteDataSourceImpl(
      FirebaseFirestore.instance,
      FirebaseAuth.instance,
    ),
  );

  // Repositories - Adoption
  sl.registerLazySingleton<AdoptionRepository>(
    () => AdoptionRepositoryImpl(sl()),
  );

  // Use Cases - Adoption
  sl.registerLazySingleton(() => CreateAdoptionUseCase(sl()));
  sl.registerLazySingleton(() => GetAdoptionByIdUseCase(sl()));
  sl.registerLazySingleton(() => GetOpenAdoptionsUseCase(sl()));
  sl.registerLazySingleton(() => GetAdoptionsByOwnerIdUseCase(sl()));
  sl.registerLazySingleton(() => CreateAdoptionRequestUseCase(sl()));
  sl.registerLazySingleton(() => GetRequestsByAdoptionIdUseCase(sl()));
  sl.registerLazySingleton(() => GetRequestsByApplicantIdUseCase(sl()));
  sl.registerLazySingleton(() => UpdateRequestStatusUseCase(sl()));

  // Data Sources - Favorites
  sl.registerLazySingleton<FavoriteRemoteDataSource>(
    () => FavoriteRemoteDataSourceImpl(
      FirebaseFirestore.instance,
      FirebaseAuth.instance,
    ),
  );

  // Repositories - Favorites
  sl.registerLazySingleton<FavoriteRepository>(
    () => FavoriteRepositoryImpl(sl()),
  );

  // Use Cases - Favorites
  sl.registerLazySingleton(() => AddFavoriteUseCase(sl()));
  sl.registerLazySingleton(() => RemoveFavoriteUseCase(sl()));
  sl.registerLazySingleton(() => IsFavoriteUseCase(sl()));
  sl.registerLazySingleton(() => GetFavoritesByUserIdUseCase(sl()));

  // Data Sources - Likes
  sl.registerLazySingleton<LikeRemoteDataSource>(
    () => LikeRemoteDataSourceImpl(
      FirebaseFirestore.instance,
      FirebaseAuth.instance,
    ),
  );

  // Repositories - Likes
  sl.registerLazySingleton<LikeRepository>(
    () => LikeRepositoryImpl(sl()),
  );

  // Use Cases - Likes
  sl.registerLazySingleton(() => AddLikeUseCase(sl()));
  sl.registerLazySingleton(() => RemoveLikeUseCase(sl()));
  sl.registerLazySingleton(() => HasLikedUseCase(sl()));
  sl.registerLazySingleton(() => GetLikeCountUseCase(sl()));
  sl.registerLazySingleton(() => GetPopularAnimalIdsUseCase(sl()));

  // Data Sources - Comments
  sl.registerLazySingleton<CommentRemoteDataSource>(
    () => CommentRemoteDataSourceImpl(
      FirebaseFirestore.instance,
      FirebaseAuth.instance,
    ),
  );

  // Repositories - Comments
  sl.registerLazySingleton<CommentRepository>(
    () => CommentRepositoryImpl(sl()),
  );

  // Use Cases - Comments
  sl.registerLazySingleton(() => AddCommentUseCase(sl()));
  sl.registerLazySingleton(() => UpdateCommentUseCase(sl()));
  sl.registerLazySingleton(() => DeleteCommentUseCase(sl()));
  sl.registerLazySingleton(() => GetCommentsByAnimalIdUseCase(sl()));
  sl.registerLazySingleton(() => GetCommentCountUseCase(sl()));

  // Data Sources - Reports
  sl.registerLazySingleton<ReportRemoteDataSource>(
    () => ReportRemoteDataSourceImpl(
      FirebaseFirestore.instance,
      FirebaseAuth.instance,
    ),
  );

  // Repositories - Reports
  sl.registerLazySingleton<ReportRepository>(
    () => ReportRepositoryImpl(sl()),
  );

  // Use Cases - Reports
  sl.registerLazySingleton(() => CreateReportUseCase(sl()));
  sl.registerLazySingleton(() => GetAllReportsUseCase(sl()));
  sl.registerLazySingleton(() => UpdateReportStatusUseCase(sl()));
  sl.registerLazySingleton(() => HasReportedUseCase(sl()));

  // Data Sources - Blocks
  sl.registerLazySingleton<BlockRemoteDataSource>(
    () => BlockRemoteDataSourceImpl(
      FirebaseFirestore.instance,
      FirebaseAuth.instance,
    ),
  );

  // Repositories - Blocks
  sl.registerLazySingleton<BlockRepository>(
    () => BlockRepositoryImpl(sl()),
  );

  // Use Cases - Blocks
  sl.registerLazySingleton(() => BlockUserUseCase(sl()));
  sl.registerLazySingleton(() => UnblockUserUseCase(sl()));
  sl.registerLazySingleton(() => IsBlockedUseCase(sl()));
  sl.registerLazySingleton(() => GetBlockedUsersUseCase(sl()));
}
