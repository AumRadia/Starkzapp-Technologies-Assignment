import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../widgets/error_display_widget.dart';
import '../../widgets/profile_grid_card.dart';
import '../profile_detail/profile_detail_screen.dart';
import 'home_view_model.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(homeViewModelProvider);
    final viewModel = ref.read(homeViewModelProvider.notifier);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => viewModel.refresh(),
          child: _buildBody(context, ref, state, viewModel),
        ),
      ),
      floatingActionButton: state.users.isNotEmpty
          ? FloatingActionButton(
              onPressed: () => _showCountryFilter(context, ref, state),
              backgroundColor: Colors.white,
              elevation: 4,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Icon(
                    state.selectedCountries.isNotEmpty
                        ? Icons.filter_alt
                        : Icons.filter_alt_outlined,
                    color: state.selectedCountries.isNotEmpty
                        ? const Color(0xFFFF4458)
                        : Colors.black87,
                  ),
                  if (state.selectedCountries.isNotEmpty)
                    Positioned(
                      right: 0,
                      top: 0,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Color(0xFFFF4458),
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '${state.selectedCountries.length}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            )
          : null,
    );
  }

  Widget _buildBody(BuildContext context, WidgetRef ref, state, viewModel) {
    if (state.isLoading && state.users.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.error != null && state.users.isEmpty) {
      return ErrorDisplayWidget(
        message: state.error!,
        onRetry: () => viewModel.loadUsers(),
      );
    }

    if (state.users.isEmpty) {
      return const Center(child: Text('No profiles found'));
    }

    final displayUsers = state.filteredUsers;

    if (displayUsers.isEmpty && state.selectedCountries.isNotEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.search_off, size: 64, color: Colors.grey),
            const SizedBox(height: 16),
            Text(
              'No profiles found for selected countries',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => viewModel.clearFilter(),
              child: const Text('Clear Filter'),
            ),
          ],
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16, 
        mainAxisSpacing: 16, 
        childAspectRatio: 0.7, 
      ),
      itemCount: displayUsers.length,
      itemBuilder: (context, index) {
        final user = displayUsers[index];
        return ProfileGridCard(
          user: user,
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => ProfileDetailScreen(user: user),
              ),
            );
          },
        );
      },
    );
  }

  void _showCountryFilter(BuildContext context, WidgetRef ref, state) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Consumer(
          builder: (context, ref, child) {
            final currentState = ref.watch(homeViewModelProvider);
            final viewModel = ref.read(homeViewModelProvider.notifier);
            final countries = currentState.availableCountries;

            return Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Filter by Country',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF111827),
                            ),
                          ),
                          if (currentState.selectedCountries.isNotEmpty)
                            Text(
                              '${currentState.selectedCountries.length} selected',
                              style: const TextStyle(
                                fontSize: 14,
                                color: Color(0xFF6B7280),
                              ),
                            ),
                        ],
                      ),
                      if (currentState.selectedCountries.isNotEmpty)
                        TextButton(
                          onPressed: () {
                            viewModel.clearFilter();
                          },
                          child: const Text(
                            'Clear All',
                            style: TextStyle(
                              color: Color(0xFFFF4458),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Flexible(
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: countries.length,
                      itemBuilder: (context, index) {
                        final country = countries[index];
                        final isSelected = currentState.selectedCountries.contains(country);

                        return CheckboxListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                          title: Text(
                            country,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight:
                                  isSelected ? FontWeight.w600 : FontWeight.normal,
                              color: isSelected
                                  ? const Color(0xFFFF4458)
                                  : const Color(0xFF111827),
                            ),
                          ),
                          value: isSelected,
                          activeColor: const Color(0xFFFF4458),
                          onChanged: (bool? value) {
                            viewModel.toggleCountryFilter(country);
                          },
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFF4458),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        'Apply Filter${currentState.selectedCountries.isNotEmpty ? ' (${currentState.selectedCountries.length})' : ''}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
