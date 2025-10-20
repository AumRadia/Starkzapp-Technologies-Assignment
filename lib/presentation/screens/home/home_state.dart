import '../../../domain/entities/user_entity.dart';

class HomeState {
  final List<UserEntity> users;
  final bool isLoading;
  final String? error;
  final Set<String> selectedCountries;

  const HomeState({
    this.users = const [],
    this.isLoading = false,
    this.error,
    this.selectedCountries = const {},
  });

  HomeState copyWith({
    List<UserEntity>? users,
    bool? isLoading,
    String? error,
    Set<String>? selectedCountries,
    bool clearError = false,
    bool clearCountries = false,
  }) {
    return HomeState(
      users: users ?? this.users,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
      selectedCountries: clearCountries ? {} : (selectedCountries ?? this.selectedCountries),
    );
  }

  List<UserEntity> get filteredUsers {
    if (selectedCountries.isEmpty) {
      return users;
    }
    return users.where((user) => selectedCountries.contains(user.country)).toList();
  }

  List<String> get availableCountries {
    final countries = users.map((user) => user.country).toSet().toList();
    countries.sort();
    return countries;
  }
}
