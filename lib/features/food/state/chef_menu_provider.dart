import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/menu_item_model.dart';

/// Provider for all menu items across all chefs
final allMenuItemsProvider = Provider<List<MenuItemModel>>((ref) {
  return [
    // Almas Kitchen Menu Items (Updated as requested)
    const MenuItemModel(
      id: '1',
      chefId: '1',
      name: 'Special Halwa Puri',
      imageUrl: 'https://images.unsplash.com/photo-1589301760014-d929f3979dbc?q=80&w=2070&auto=format&fit=crop', // Fried Puri/Bread
      category: 'Halwa Puri',
      price: 250.0,
      description: 'Our signature Halwa Puri with chana and achaar',
    ),
    const MenuItemModel(
      id: '2',
      chefId: '1',
      name: 'Traditional Lassi',
      imageUrl: 'https://images.unsplash.com/photo-1550507992-eb63ffee0847?q=80&w=2070&auto=format&fit=crop', // Yogurt drink
      category: 'Lassi',
      price: 120.0,
      description: 'Refreshing sweet/salted lassi',
    ),
    const MenuItemModel(
      id: '3',
      chefId: '1',
      name: 'Spicy Channa',
      imageUrl: 'https://images.unsplash.com/photo-1542367592-8849eb950fd8?q=80&w=2070&auto=format&fit=crop', // Chana/Chickpeas
      category: 'Chana',
      price: 100.0,
      description: 'Traditional lahore chana',
    ),
    const MenuItemModel(
      id: '4',
      chefId: '1',
      name: 'Aloo Paratha',
      imageUrl: 'https://images.unsplash.com/photo-1593001874117-c99c5edbb0b4?q=80&w=2070&auto=format&fit=crop', // Paratha
      category: 'Paratha',
      price: 80.0,
      description: 'Stuffed aloo paratha',
    ),
    const MenuItemModel(
      id: '5',
      chefId: '1',
      name: 'Cheese Omelette',
      imageUrl: 'https://images.unsplash.com/photo-1525351484163-7529414344d8?q=80&w=2080&auto=format&fit=crop', // Egg
      category: 'Omelette',
      price: 150.0,
      description: '2 eggs omelette with cheese',
    ),
    const MenuItemModel(
      id: '6',
      chefId: '1',
      name: 'Kashmiri Tea',
      imageUrl: 'https://images.unsplash.com/photo-1544787210-22bb190ec55b?q=80&w=2070&auto=format&fit=crop', // Tea
      category: 'Tea',
      price: 90.0,
      description: 'Pink tea with nuts',
    ),
    
    // Aymans Kitchen Menu Items
    const MenuItemModel(
      id: '7',
      chefId: '2',
      name: 'Biryani Special',
      imageUrl: 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?q=80&w=1780&auto=format&fit=crop',
      category: 'Lunch',
      price: 350.0,
      description: 'Aromatic chicken biryani',
    ),
    const MenuItemModel(
      id: '8',
      chefId: '2',
      name: 'Karahi Chicken',
      imageUrl: 'https://images.unsplash.com/photo-1603894584373-5ac82b2ae398?q=80&w=1780&auto=format&fit=crop',
      category: 'Dinner',
      price: 400.0,
      description: 'Spicy chicken karahi',
    ),
    
    // Fatima Cooks Menu Items
    const MenuItemModel(
      id: '9',
      chefId: '3',
      name: 'Nihari',
      imageUrl: 'https://images.unsplash.com/photo-1585937421612-70a008356f36?q=80&w=1740&auto=format&fit=crop',
      category: 'Dinner',
      price: 450.0,
      description: 'Slow-cooked beef nihari',
    ),
    const MenuItemModel(
      id: '10',
      chefId: '3',
      name: 'Samosas',
      imageUrl: 'https://images.unsplash.com/photo-1626132647523-66f5bf380027?q=80&w=1740&auto=format&fit=crop',
      category: 'Snacks',
      price: 150.0,
      description: 'Crispy vegetable samosas',
    ),
  ];
});

/// State for menu filtering
class MenuFilterState {
  final String searchQuery;
  final String? selectedCategory;

  const MenuFilterState({
    this.searchQuery = '',
    this.selectedCategory,
  });

  MenuFilterState copyWith({
    String? searchQuery,
    String? selectedCategory,
  }) {
    return MenuFilterState(
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCategory: selectedCategory ?? this.selectedCategory,
    );
  }
}

/// Notifier for menu filtering (Riverpod 3.x)
class MenuFilterNotifier extends Notifier<MenuFilterState> {
  @override
  MenuFilterState build() {
    return const MenuFilterState();
  }

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void setSelectedCategory(String? category) {
    state = MenuFilterState(
      searchQuery: state.searchQuery,
      selectedCategory: category,
    );
  }

  void clearFilters() {
    state = const MenuFilterState();
  }
}

/// Provider for menu filter state
final menuFilterProvider = NotifierProvider<MenuFilterNotifier, MenuFilterState>(MenuFilterNotifier.new);

/// Provider for filtered menu items for a specific chef
final filteredMenuItemsProvider = Provider.family<List<MenuItemModel>, String>((ref, chefId) {
  final allItems = ref.watch(allMenuItemsProvider);
  final filterState = ref.watch(menuFilterProvider);

  // First filter by chef ID
  var filtered = allItems.where((item) => item.chefId == chefId).toList();

  // Filter by selected category
  if (filterState.selectedCategory != null && filterState.selectedCategory!.isNotEmpty) {
    filtered = filtered.where((item) {
      return item.category == filterState.selectedCategory;
    }).toList();
  }

  // Filter by search query
  if (filterState.searchQuery.isNotEmpty) {
    final query = filterState.searchQuery.toLowerCase();
    filtered = filtered.where((item) {
      return item.name.toLowerCase().contains(query) ||
          item.description.toLowerCase().contains(query);
    }).toList();
  }

  return filtered;
});
