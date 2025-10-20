import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../domain/use_cases/get_users_use_case.dart';
import '../../providers/user_providers.dart';
import 'home_state.dart';

final homeViewModelProvider = StateNotifierProvider<HomeViewModel, HomeState>((ref) {
  final getUsersUseCase = ref.watch(getUsersUseCaseProvider);
  return HomeViewModel(getUsersUseCase: getUsersUseCase);
});

class HomeViewModel extends StateNotifier<HomeState> {
  final GetUsersUseCase getUsersUseCase;

  HomeViewModel({required this.getUsersUseCase}) : super(const HomeState()) {
    loadUsers();
  }

  Future<void> loadUsers() async {
    state = state.copyWith(isLoading: true, clearError: true);

    final result = await getUsersUseCase();

    result.fold(
      (failure) {
        state = state.copyWith(
          isLoading: false,
          error: failure.message,
        );
      },
      (users) {
        state = state.copyWith(
          users: users,
          isLoading: false,
          clearError: true,
        );
      },
    );
  }

  Future<void> refresh() async {
    await loadUsers();
  }

  void toggleCountryFilter(String country) {
    final currentCountries = Set<String>.from(state.selectedCountries);
    
    if (currentCountries.contains(country)) {
      currentCountries.remove(country);
    } else {
      currentCountries.add(country);
    }
    
    state = state.copyWith(selectedCountries: currentCountries);
  }

  void clearFilter() {
    state = state.copyWith(clearCountries: true);
  }
}
