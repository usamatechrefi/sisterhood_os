import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../data/models/chef_model.dart';
import '../data/models/menu_item_model.dart';
import '../state/chef_menu_provider.dart';
import 'menu_item_detail_screen.dart';

/// Chef Menu Screen
/// Displays the menu/services offered by a specific chef
/// 
/// Features:
/// - Chef header with image, name, and address
/// - Search functionality to find menu items
/// - Category filter dropdown (Breakfast, Lunch, Dinner, Snacks)
/// - Grid layout of menu item cards with images and names
/// - Follows the existing app architecture and design system
class ChefMenuScreen extends ConsumerWidget {
  final ChefModel chef;

  const ChefMenuScreen({
    super.key,
    required this.chef,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allItems = ref.watch(allMenuItemsProvider);
    final allChefItems = allItems.where((item) => item.chefId == chef.id).toList();
    final filteredItems = ref.watch(filteredMenuItemsProvider(chef.id));
    final filterState = ref.watch(menuFilterProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFFAF9FD), // Light purple background
      appBar: AppBar(
        title: Text(
          'Sisterhood OS',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 20,
          ),
        ),
        backgroundColor: AppColors.deepPurple,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Chef Header Section
              Container(
                color: const Color(0xFFF3E5F5), // Light purple header background
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Chef Info Row
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Chef Image
                        Container(
                          width: 70,
                          height: 70,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.purple.withOpacity(0.2),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(
                              chef.imageUrl,
                              fit: BoxFit.cover,
                              loadingBuilder: (context, child, loadingProgress) {
                                if (loadingProgress == null) return child;
                                return Container(
                                  color: AppColors.background,
                                  child: Center(
                                    child: CircularProgressIndicator(
                                      color: AppColors.purple,
                                      value: loadingProgress.expectedTotalBytes != null
                                          ? loadingProgress.cumulativeBytesLoaded /
                                              loadingProgress.expectedTotalBytes!
                                          : null,
                                    ),
                                  ),
                                );
                              },
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  color: AppColors.background,
                                  child: Icon(
                                    Icons.restaurant,
                                    size: 30,
                                    color: AppColors.purple.withOpacity(0.5),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),

                        const SizedBox(width: 16),

                        // Chef Name and Address
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${chef.name} Menu',
                                style: GoogleFonts.poppins(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.purple,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Address abc , lahore',
                                style: GoogleFonts.poppins(
                                  fontSize: 13,
                                  color: AppColors.deepPurple.withOpacity(0.7),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // Search and Filter Row
                    Row(
                      children: [
                        // Search Bar
                        Expanded(
                          flex: 3,
                          child: _buildSearchBar(ref),
                        ),

                        const SizedBox(width: 12),

                        // Category Filter Dropdown
                        Expanded(
                          flex: 2,
                          child: _buildCategoryFilter(ref, filterState, allChefItems),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Menu Items Grid
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: filteredItems.isEmpty
                    ? _buildEmptyState()
                    : _buildMenuItemsGrid(filteredItems),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  /// Search Bar Widget
  /// Allows users to search menu items by name or description
  Widget _buildSearchBar(WidgetRef ref) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFEFD7E8), // Light pink
        borderRadius: BorderRadius.circular(30),
      ),
      child: TextField(
        onChanged: (value) {
          ref.read(menuFilterProvider.notifier).setSearchQuery(value);
        },
        decoration: InputDecoration(
          hintText: 'Search',
          hintStyle: GoogleFonts.poppins(
            color: AppColors.deepPurple.withOpacity(0.5),
            fontSize: 14,
          ),
          prefixIcon: Icon(
            Icons.search,
            color: AppColors.deepPurple.withOpacity(0.7),
            size: 20,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
        ),
        style: GoogleFonts.poppins(
          color: AppColors.textDark,
          fontSize: 14,
        ),
      ),
    );
  }

  /// Category Filter Dropdown
  /// Allows users to filter menu items by category
  Widget _buildCategoryFilter(WidgetRef ref, MenuFilterState filterState, List<MenuItemModel> allChefItems) {
    // Get unique categories from the chef's menu items
    final Set<String> uniqueCategories = allChefItems.map((item) => item.category).toSet();
    final categories = ['All', ...uniqueCategories.toList()];
    
    final selectedValue = categories.contains(filterState.selectedCategory ?? 'All') 
        ? (filterState.selectedCategory ?? 'All') 
        : 'All';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFEFD7E8), // Light pink
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedValue,
          isExpanded: true,
          icon: Icon(
            Icons.arrow_drop_down,
            color: AppColors.deepPurple.withOpacity(0.7),
          ),
          dropdownColor: Colors.white,
          style: GoogleFonts.poppins(
            color: AppColors.textDark,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
          items: categories.map((String category) {
            return DropdownMenuItem<String>(
              value: category,
              child: Text(
                category,
                overflow: TextOverflow.ellipsis,
              ),
            );
          }).toList(),
          onChanged: (String? newValue) {
            if (newValue != null) {
              // If "All" is selected, clear the filter
              ref.read(menuFilterProvider.notifier).setSelectedCategory(
                newValue == 'All' ? null : newValue,
              );
            }
          },
        ),
      ),
    );
  }

  /// Empty State Widget
  /// Displayed when no menu items match the current filters
  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40.0),
        child: Column(
          children: [
            Icon(
              Icons.restaurant_menu,
              size: 80,
              color: AppColors.purple.withOpacity(0.3),
            ),
            const SizedBox(height: 16),
            Text(
              'No menu items found',
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.deepPurple.withOpacity(0.7),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Try adjusting your search or filters',
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: AppColors.deepPurple.withOpacity(0.5),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItemsGrid(List<MenuItemModel> items) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // Changed to 2 for better visibility of images as requested
        childAspectRatio: 0.85,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemBuilder: (context, index) {
        return _buildMenuItemCard(context, items[index]);
      },
    );
  }

  /// Individual Menu Item Card Widget
  /// Displays menu item image and name
  Widget _buildMenuItemCard(BuildContext context, MenuItemModel item) {
    return GestureDetector(
      onTap: () {
        // Navigate to Menu Item Detail screen
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MenuItemDetailScreen(menuItem: item),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFF3E5F5), // Light purple card background
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.purple.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Menu Item Image
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    item.imageUrl,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Container(
                        color: Colors.grey[200],
                        child: Center(
                          child: CircularProgressIndicator(
                            color: AppColors.purple,
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded /
                                    loadingProgress.expectedTotalBytes!
                                : null,
                          ),
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey[200],
                        child: Icon(
                          Icons.restaurant,
                          size: 30,
                          color: AppColors.purple.withOpacity(0.5),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),

            // Menu Item Name Button
            Container(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
              decoration: const BoxDecoration(
                color: AppColors.deepPurple,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(16),
                ),
              ),
              child: Text(
                item.name,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  height: 1.2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
