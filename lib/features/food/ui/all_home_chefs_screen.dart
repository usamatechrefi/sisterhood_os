import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/config/app_routes.dart';
import '../state/chefs_provider.dart';
import '../data/models/chef_model.dart';
import 'chef_menu_screen.dart';

/// All Home Chefs Screen
/// Displays a searchable and filterable list of all available home chefs
/// 
/// Features:
/// - Search functionality to find chefs by name or service
/// - Service filter dropdown (Breakfast, Lunch, Dinner, Snacks)
/// - Grid layout of chef cards with images, names, and services
/// - Follows the existing app architecture and design system
class AllHomeChefsScreen extends ConsumerWidget {
  const AllHomeChefsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filteredChefs = ref.watch(filteredChefsProvider);
    final filterState = ref.watch(chefsFilterProvider);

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
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Page Heading
                Text(
                  'All Home Chefs',
                  style: GoogleFonts.poppins(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: AppColors.purple,
                  ),
                ),
                
                const SizedBox(height: 20),

                // Search Bar
                _buildSearchBar(ref),

                const SizedBox(height: 16),

                // Service Filter Dropdown
                _buildServiceFilter(ref, filterState),

                const SizedBox(height: 24),

                // Results count
                Text(
                  '${filteredChefs.length} chef${filteredChefs.length != 1 ? 's' : ''} found',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: AppColors.deepPurple.withOpacity(0.7),
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 16),

                // Chef Cards Grid
                filteredChefs.isEmpty
                    ? _buildEmptyState()
                    : _buildChefsGrid(filteredChefs),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Search Bar Widget
  /// Allows users to search chefs by name or service type
  Widget _buildSearchBar(WidgetRef ref) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF3E5F5), // Light purple
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: AppColors.purple.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        onChanged: (value) {
          ref.read(chefsFilterProvider.notifier).setSearchQuery(value);
        },
        decoration: InputDecoration(
          hintText: 'Search',
          hintStyle: GoogleFonts.poppins(
            color: AppColors.deepPurple.withOpacity(0.5),
            fontSize: 15,
          ),
          prefixIcon: Icon(
            Icons.search,
            color: AppColors.deepPurple.withOpacity(0.7),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 14,
          ),
        ),
        style: GoogleFonts.poppins(
          color: AppColors.textDark,
          fontSize: 15,
        ),
      ),
    );
  }

  /// Service Filter Dropdown
  /// Allows users to filter chefs by service type (Breakfast, Lunch, Dinner, Snacks)
  Widget _buildServiceFilter(WidgetRef ref, ChefsFilterState filterState) {
    final services = ['All', 'Breakfast', 'Lunch', 'Dinner', 'Snacks'];
    final selectedValue = filterState.selectedService ?? 'All';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.deepPurple.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.purple.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedValue,
          isExpanded: true,
          icon: const Icon(
            Icons.arrow_drop_down_circle_outlined,
            color: AppColors.deepPurple,
          ),
          dropdownColor: Colors.white,
          style: GoogleFonts.poppins(
            color: AppColors.textDark,
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
          items: services.map((String service) {
            return DropdownMenuItem<String>(
              value: service,
              child: Text(service),
            );
          }).toList(),
          onChanged: (String? newValue) {
            if (newValue != null) {
              // If "All" is selected, clear the filter
              ref.read(chefsFilterProvider.notifier).setSelectedService(
                newValue == 'All' ? null : newValue,
              );
            }
          },
        ),
      ),
    );
  }

  /// Empty State Widget
  /// Displayed when no chefs match the current filters
  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40.0),
        child: Column(
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 80,
              color: AppColors.purple.withOpacity(0.3),
            ),
            const SizedBox(height: 16),
            Text(
              'No chefs found',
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

  /// Chefs Grid Widget
  /// Displays chef cards in a responsive grid layout
  Widget _buildChefsGrid(List<ChefModel> chefs) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: chefs.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // 2 cards per row
        childAspectRatio: 0.75, // Card height ratio
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemBuilder: (context, index) {
        return _buildChefCard(context, chefs[index]);
      },
    );
  }

  /// Individual Chef Card Widget
  /// Displays chef image, name, and services offered
  Widget _buildChefCard(BuildContext context, ChefModel chef) {
    return GestureDetector(
      onTap: () {
        // Navigate to Chef Menu screen with the selected chef
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChefMenuScreen(chef: chef),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: AppColors.purple.withOpacity(0.15),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Chef Image
            Expanded(
              flex: 3,
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(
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
                            size: 50,
                            color: AppColors.purple.withOpacity(0.5),
                          ),
                        );
                      },
                    ),
                    // Gradient overlay for better text readability
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        height: 60,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withOpacity(0.3),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Chef Info Section
            Expanded(
              flex: 2,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: const BoxDecoration(
                  color: AppColors.deepPurple,
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(20),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Chef Name
                    Text(
                      chef.name,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    
                    const SizedBox(height: 6),

                    // Services offered
                    Flexible(
                      child: Text(
                        chef.services.join(' • '),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.poppins(
                          fontSize: 11,
                          color: Colors.white.withOpacity(0.9),
                          height: 1.3,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
