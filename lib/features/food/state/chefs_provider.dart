import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/chef_model.dart';

/// Provider for all available home chefs
final allChefsProvider = Provider<List<ChefModel>>((ref) {
  return [
    const ChefModel(
      id: '1',
      name: 'Almas Kitchen',
      // Professional kitchen/chef image (Matches design)
      imageUrl: 'https://images.unsplash.com/photo-1556910103-1c02745aae4d?q=80&w=2070&auto=format&fit=crop',
      services: ['Breakfast', 'Lunch'],
      rating: 4.8,
      reviewCount: 124,
    ),
    const ChefModel(
      id: '2',
      name: 'Aymans Kitchen',
      imageUrl: 'https://images.unsplash.com/photo-1565557623262-b51c2513a641?q=80&w=1971&auto=format&fit=crop',
      services: ['Lunch', 'Dinner'],
      rating: 4.9,
      reviewCount: 98,
    ),
    const ChefModel(
      id: '3',
      name: 'Fatima Cooks',
      imageUrl: 'https://images.unsplash.com/photo-1626777552726-4a6b54c97e46?q=80&w=1931&auto=format&fit=crop',
      services: ['Dinner', 'Snacks'],
      rating: 4.7,
      reviewCount: 156,
    ),
    const ChefModel(
      id: '4',
      name: 'Sara\'s Kitchen',
      imageUrl: 'https://images.unsplash.com/photo-1626132647523-66f5bf380027?q=80&w=1740&auto=format&fit=crop',
      services: ['Breakfast', 'Snacks'],
      rating: 4.6,
      reviewCount: 87,
    ),
    const ChefModel(
      id: '5',
      name: 'Zainab\'s Delights',
      // Professional food platter image (Matches design)
      imageUrl: 'https://images.unsplash.com/photo-1606787366850-de6330128bfc?q=80&w=2070&auto=format&fit=crop',
      services: ['Lunch', 'Dinner'],
      rating: 4.9,
      reviewCount: 203,
    ),
    const ChefModel(
      id: '6',
      name: 'Maryam\'s Kitchen',
      imageUrl: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?q=80&w=1780&auto=format&fit=crop',
      services: ['Breakfast', 'Lunch', 'Dinner'],
      rating: 5.0,
      reviewCount: 312,
    ),
  ];
});

/// State notifier for managing chef filtering and search
class ChefsFilterState {
  final String searchQuery;
  final String? selectedService;

  const ChefsFilterState({
    this.searchQuery = '',
    this.selectedService,
  });

  ChefsFilterState copyWith({
    String? searchQuery,
    String? selectedService,
  }) {
    return ChefsFilterState(
      searchQuery: searchQuery ?? this.searchQuery,
      selectedService: selectedService ?? this.selectedService,
    );
  }
}

/// Notifier for chef filtering (Riverpod 3.x)
class ChefsFilterNotifier extends Notifier<ChefsFilterState> {
  @override
  ChefsFilterState build() {
    return const ChefsFilterState();
  }

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void setSelectedService(String? service) {
    state = ChefsFilterState(
      searchQuery: state.searchQuery,
      selectedService: service,
    );
  }

  void clearFilters() {
    state = const ChefsFilterState();
  }
}

/// Provider for chef filter state
final chefsFilterProvider = NotifierProvider<ChefsFilterNotifier, ChefsFilterState>(ChefsFilterNotifier.new);

/// Provider for filtered chefs based on search and service filter
final filteredChefsProvider = Provider<List<ChefModel>>((ref) {
  final allChefs = ref.watch(allChefsProvider);
  final filterState = ref.watch(chefsFilterProvider);

  var filtered = allChefs;

  // Filter by selected service
  if (filterState.selectedService != null && filterState.selectedService!.isNotEmpty) {
    filtered = filtered.where((chef) {
      return chef.services.contains(filterState.selectedService);
    }).toList();
  }

  // Filter by search query
  if (filterState.searchQuery.isNotEmpty) {
    final query = filterState.searchQuery.toLowerCase();
    filtered = filtered.where((chef) {
      return chef.name.toLowerCase().contains(query) ||
          chef.services.any((service) => service.toLowerCase().contains(query));
    }).toList();
  }

  return filtered;
});
