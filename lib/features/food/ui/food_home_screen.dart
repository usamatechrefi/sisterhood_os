import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/config/app_routes.dart';
import '../state/food_browsing_provider.dart';
import '../data/models/food_category_model.dart';

class FoodHomeScreen extends ConsumerWidget {
  const FoodHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(foodCategoriesProvider);
    final heroImageUrl = ref.watch(heroImageProvider);

    return Scaffold(
      backgroundColor: Colors.white,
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
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Section - Mobile Optimized
            Container(
              color: const Color(0xFFFAE8F4), // Very light pinkish-purple
              padding: const EdgeInsets.fromLTRB(20, 20, 10, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                             Text(
                               'Home Made Meals at Your Office Door',
                               style: GoogleFonts.poppins(
                                 fontSize: 22,
                                 fontWeight: FontWeight.bold,
                                 color: AppColors.deepPurple,
                                 height: 1.2,
                               ),
                             ),
                             const SizedBox(height: 8),
                             Text(
                               'Safe, fresh, and sister-approved.',
                               style: GoogleFonts.poppins(
                                 fontSize: 13,
                                 color: Color(0xFF8E24AA),
                                 fontWeight: FontWeight.w500,
                               ),
                             ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        flex: 2,
                        child: Transform.translate(
                          offset: const Offset(10, 0),
                          child: Container(
                            height: 150,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              image: DecorationImage(
                                image: NetworkImage(heroImageUrl),
                                fit: BoxFit.cover,
                              ),
                              border: Border.all(color: Colors.white, width: 2),
                              boxShadow: [
                                 BoxShadow(
                                   color: Colors.black.withOpacity(0.1),
                                   blurRadius: 15,
                                   offset: const Offset(0, 8),
                                 )
                              ]
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  // Search Bar
                   Container(
                     decoration: BoxDecoration(
                       color: const Color(0xFFEFD7E8), // Darker pinkish background for input
                       borderRadius: BorderRadius.circular(30),
                     ),
                     child: TextField(
                       decoration: InputDecoration(
                         hintText: 'Search',
                         hintStyle: GoogleFonts.poppins(
                           color: Color(0xFF4A148C).withOpacity(0.6),
                           fontSize: 14,
                         ),
                         prefixIcon: const Icon(Icons.search, color: Color(0xFF4A148C)),
                         border: InputBorder.none,
                         contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                       ),
                     ),
                   ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Categories Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(
                'kya khao gi?',
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF880E4F), // Dark Pink/Purple
                ),
              ),
            ),
            
            const SizedBox(height: 16),

            // Categories Grid
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: categories.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.85,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemBuilder: (context, index) {
                  return _buildCategoryCard(context, categories[index]);
                },
              ),
            ),
             
             const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryCard(BuildContext context, FoodCategoryModel category) {
    return InkWell(
      onTap: () {
        // Navigate to All Home Chefs screen
        Navigator.pushNamed(context, AppRoutes.allHomeChefs);
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFEBE3F0), // Matching the light purple design
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12.0), // Padding to make image 'inside'
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.network(
                    category.imageUrl,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Container(
                        color: Colors.grey[200],
                        child: const Center(child: CircularProgressIndicator()),
                      );
                    },
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 12.0, top: 4),
              child: Text(
                category.title, // 'Breakfast', 'Lunch' etc
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF7B1FA2),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
