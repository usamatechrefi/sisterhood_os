import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../state/events_provider.dart';
import '../data/models/event_service_model.dart';
import '../../../core/config/app_routes.dart';

class PhotographyServicesScreen extends ConsumerWidget {
  const PhotographyServicesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final photographyItems = ref.watch(photographyItemsProvider);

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
            // Header Section: Title and Search
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                   Text(
                    'Photography',
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF880E4F),
                    ),
                  ),
                  // Compact Search Bar
                  Container(
                    width: 140,
                    height: 36,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEFD7E8),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search',
                        hintStyle: GoogleFonts.poppins(
                          color: const Color(0xFF4A148C).withOpacity(0.5),
                          fontSize: 12,
                        ),
                        prefixIcon: const Icon(Icons.search, color: Color(0xFF4A148C), size: 16),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.only(bottom: 12),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Tagline centered
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
              child: Center(
                child: Text(
                  'Capture the moments you’ll never want to forget.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF880E4F), // Using the darker pink/purple from image
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Search Bar for mobile (The image shows it at the top right, but for mobile we might want a full one too? 
            // In the image it's on the right of titled.)

            // List of horizontal cards
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: photographyItems.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                return _buildPhotographyCard(context, photographyItems[index]);
              },
            ),
            
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildPhotographyCard(BuildContext context, EventServiceModel item) {
    return Container(
      height: 60,
      child: Row(
        children: [
          // Square Image on the left
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: const Color(0xFFE0E0E0),
              borderRadius: BorderRadius.circular(4),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: Image.network(
                item.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const Icon(Icons.photo_camera, color: Colors.grey),
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Text inside a rounded rectangle
          Expanded(
            child: GestureDetector(
              onTap: () {
                Navigator.pushNamed(
                  context, 
                  AppRoutes.photographerPortfolio,
                  arguments: item,
                );
              },
              child: Container(
                height: 46,
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3E5F5), // Light purple background
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  item.title,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: const Color(0xFF8E24AA), // Descriptive text color
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
