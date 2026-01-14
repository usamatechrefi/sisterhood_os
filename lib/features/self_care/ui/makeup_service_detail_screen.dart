import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import 'makeup_service_screen.dart'; // Import for MakeupServiceItem
import '../../../core/config/app_routes.dart';
import 'self_care_checkout_screen.dart';
import '../../food/state/cart_provider.dart';
import '../../food/ui/widgets/add_to_cart_bottom_sheet.dart';

/// Makeup Service Detail Screen
///
/// Displays detailed information about a selected makeup service,
/// including reviews and related recommendations.
class MakeupServiceDetailScreen extends ConsumerWidget {
  final MakeupServiceItem service;

  const MakeupServiceDetailScreen({
    super.key,
    required this.service,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title & Subtitle
              Text(
                service.title,
                style: GoogleFonts.poppins(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.deepPurple,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                service.subtitle,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  color: AppColors.deepPurple.withOpacity(0.8),
                  fontWeight: FontWeight.w500,
                ),
              ),
              
              const SizedBox(height: 20),

              // Main Image & Price & Book Section
              // On mobile, we stack them.
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  service.imageUrl,
                  width: double.infinity,
                  height: 250,
                  fit: BoxFit.cover,
                  errorBuilder: (c, e, s) => Container(
                    height: 250,
                    color: Colors.grey[300],
                    child: const Icon(Icons.face, size: 80, color: Colors.grey),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Price
              Text(
                service.price, // e.g. Rs:3000
                style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.deepPurple,
                ),
              ),

              const SizedBox(height: 20),

              // Action Buttons Row
              Row(
                children: [
                  // Add to Cart Button
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        final menuItem = service.toMenuItem();
                        ref.read(cartProvider.notifier).addToCart(menuItem, 1);
                        AddToCartBottomSheet.show(context, menuItem, 1);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFF3E5F5), // Light purple
                        foregroundColor: AppColors.deepPurple,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: const BorderSide(color: AppColors.deepPurple),
                        ),
                        elevation: 0,
                      ),
                      child: Text(
                        'Add to cart',
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Main Add to Order Button
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () async {
                        final success = await Navigator.pushNamed(context, AppRoutes.signup);
                        if (success == true && context.mounted) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SelfCareCheckoutScreen(selectedService: service),
                            ),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.deepPurple,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        'Add to Order',
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Reviews Box
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFEBE3F0), // Light purple box
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'What users are saying about us',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: AppColors.deepPurple,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Professional, hygienic, and timely service. Highly recommended!',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // "You May Also Like" Header
              Text(
                'You May Also Like',
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.deepPurple,
                ),
              ),

              const SizedBox(height: 16),

              // Recommendations Row
              SizedBox(
                height: 200, // Fixed height for horizontal list
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _buildRecommendationItem(
                      'https://i.pinimg.com/736x/21/5a/0f/215a0f28247071f49615024796332155.jpg',
                      'Add to Order',
                    ),
                    const SizedBox(width: 16),
                    _buildRecommendationItem(
                      'https://i.pinimg.com/736x/21/5a/0f/215a0f28247071f49615024796332155.jpg',
                      'Add to Order',
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecommendationItem(String imageUrl, String buttonText) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(
            imageUrl,
            width: 120,
            height: 120,
            fit: BoxFit.cover,
            errorBuilder: (c, e, s) => Container(
              width: 120,
              height: 120,
              color: Colors.grey[300],
            ),
          ),
        ),
        const SizedBox(height: 12),
        // Removed duplicate Add to Order button to ensure only one exists on screen.
      ],
    );
  }
}
