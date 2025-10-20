import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/data_sources/random_user_api.dart';
import '../../data/repositories/user_repository_impl.dart';
import '../../domain/repositories/user_repository.dart';
import '../../domain/use_cases/get_users_use_case.dart';

// API Service Provider
final randomUserApiProvider = Provider<RandomUserApi>((ref) {
  return RandomUserApiImpl();
});

// Repository Provider
final userRepositoryProvider = Provider<UserRepository>((ref) {
  final apiService = ref.watch(randomUserApiProvider);
  return UserRepositoryImpl(apiService: apiService);
});

// Use Case Provider
final getUsersUseCaseProvider = Provider<GetUsersUseCase>((ref) {
  final repository = ref.watch(userRepositoryProvider);
  return GetUsersUseCase(repository: repository);
});

// Liked Users State Provider - Manages like state across screens
final likedUsersProvider = StateNotifierProvider<LikedUsersNotifier, Set<String>>((ref) {
  return LikedUsersNotifier();
});

class LikedUsersNotifier extends StateNotifier<Set<String>> {
  LikedUsersNotifier() : super({});

  void toggleLike(String userId) {
    if (state.contains(userId)) {
      state = {...state}..remove(userId);
    } else {
      state = {...state, userId};
    }
  }

  bool isLiked(String userId) => state.contains(userId);
}
