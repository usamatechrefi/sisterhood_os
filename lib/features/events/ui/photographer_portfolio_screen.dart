import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../state/events_provider.dart';
import '../../../core/config/app_routes.dart';
import '../../laundry_tailoring/state/laundry_provider.dart';
import '../../laundry_tailoring/state/chat_provider.dart';
import '../data/models/event_service_model.dart';

class PhotographerPortfolioScreen extends ConsumerWidget {
  const PhotographerPortfolioScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final photographer = ModalRoute.of(context)!.settings.arguments as EventServiceModel;
    final portfolioImages = ref.watch(photographerPortfolioImagesProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFFAF9FD), // Very light purple tint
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
            // Header: Photographer Name and Chat Now Button
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      photographer.title,
                      style: GoogleFonts.poppins(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF880E4F),
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  // Chat Now Button
                  Container(
                    height: 36,
                    decoration: BoxDecoration(
                      color: const Color(0xFF880E4F), // Using the dark pink/purple brand color
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: TextButton(
                      onPressed: () {
                        // Navigate to the shared Chat Screen
                        // Mapping EventServiceModel to TailorModel for compatibility
                        Navigator.pushNamed(
                          context,
                          AppRoutes.chat,
                          arguments: TailorModel(
                            id: photographer.id,
                            name: photographer.title,
                            imageUrl: photographer.imageUrl,
                          ),
                        );
                      },
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                      ),
                      child: Text(
                        'Chat Now',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Portfolio Image Grid
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: portfolioImages.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // 2 items per row for mobile
                  childAspectRatio: 1.2, // Rectangular aspect ratio as shown in image
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemBuilder: (context, index) {
                  return _buildPortfolioImage(portfolioImages[index]);
                },
              ),
            ),
            
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildPortfolioImage(String imageUrl) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFEBE3F0), // Light purple background placeholder
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.network(
          imageUrl,
          fit: BoxFit.cover,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return Container(
              color: const Color(0xFFE0E0E0),
              child: const Center(
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            );
          },
          errorBuilder: (context, error, stackTrace) => Container(
            color: const Color(0xFFE0E0E0),
            child: const Icon(Icons.photo_camera, color: Colors.grey),
          ),
        ),
      ),
    );
  }
}
