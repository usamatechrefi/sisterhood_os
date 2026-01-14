import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/config/app_routes.dart';
import '../state/laundry_provider.dart';

/// A robust, reusable network image component designed for production apps.
/// Handles loading, errors, and layout constraints safely with ultra-stable URLs.
class SafeNetworkImage extends StatelessWidget {
  final String imageUrl;
  final double? height;
  final double? width;
  final double borderRadius;
  final BoxFit fit;
  final IconData placeholderIcon;

  // Specific corner radii support
  final double topLeftRadius;
  final double topRightRadius;
  final double bottomLeftRadius;
  final double bottomRightRadius;

  const SafeNetworkImage({
    super.key,
    required this.imageUrl,
    this.height,
    this.width,
    this.borderRadius = 16,
    this.topLeftRadius = 0,
    this.topRightRadius = 0,
    this.bottomLeftRadius = 0,
    this.bottomRightRadius = 0,
    this.fit = BoxFit.cover,
    this.placeholderIcon = Icons.image_outlined,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: _getBorderRadius(),
      ),
      child: ClipRRect(
        borderRadius: _getBorderRadius(),
        child: Image.network(
          imageUrl,
          height: height,
          width: width,
          fit: fit,
          // Force a reload if necessary by adding a unique key, but let's trust the stable URL first
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return Center(
              child: SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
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
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                   Icon(placeholderIcon, color: Colors.grey[400], size: 28),
                   const SizedBox(height: 4),
                   const Text(
                    'Tap to retry',
                    style: TextStyle(fontSize: 10, color: Colors.grey),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  BorderRadius _getBorderRadius() {
    if (topLeftRadius > 0 || topRightRadius > 0 || bottomLeftRadius > 0 || bottomRightRadius > 0) {
      return BorderRadius.only(
        topLeft: Radius.circular(topLeftRadius > 0 ? topLeftRadius : borderRadius),
        topRight: Radius.circular(topRightRadius > 0 ? topRightRadius : borderRadius),
        bottomLeft: Radius.circular(bottomLeftRadius > 0 ? bottomLeftRadius : borderRadius),
        bottomRight: Radius.circular(bottomRightRadius > 0 ? bottomRightRadius : borderRadius),
      );
    }
    return BorderRadius.circular(borderRadius);
  }
}

class LaundryTailoringScreen extends ConsumerWidget {
  const LaundryTailoringScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final laundryServices = ref.watch(laundryServicesProvider);
    final heroImageUrl = ref.watch(laundryHeroImageProvider);
    final tailoringTallImage = ref.watch(tailoringTallImageProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFFAF9FD),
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
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.zero,
        children: [
          // 1. Header Hero Section using Pexels URLs
          _buildHeroSection(ref, heroImageUrl),

          const SizedBox(height: 32),

          // 2. Services Section Grid
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Tall Visual Visual (Pexels Stable URL)
                  Expanded(
                    flex: 4,
                    child: SafeNetworkImage(
                      imageUrl: tailoringTallImage,
                      borderRadius: 32,
                      placeholderIcon: Icons.content_cut_rounded,
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Service Cards (Pexels Stable URLs)
                  Expanded(
                    flex: 5,
                    child: Column(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pushNamed(context, AppRoutes.tailorsList),
                          child: _ServiceCard(
                            title: laundryServices[0].title,
                            imageUrl: laundryServices[0].imageUrl,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _ServiceCard(
                          title: laundryServices[1].title,
                          imageUrl: laundryServices[1].imageUrl,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 48),
        ],
      ),
    );
  }

  Widget _buildHeroSection(WidgetRef ref, String heroImageUrl) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Laundry day, handled — wash. fold. deliver.',
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF880E4F),
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Perfect fit, every time stitching with sisterhood care.',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: const Color(0xFF8E24AA),
                        fontWeight: FontWeight.w400,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              // Hero Image (Pexels Stable URL)
              Expanded(
                flex: 2,
                child: SafeNetworkImage(
                  imageUrl: heroImageUrl,
                  height: 140,
                  borderRadius: 24,
                  placeholderIcon: Icons.local_laundry_service_outlined,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          // Search Bar
          Container(
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFFF3E5F5).withOpacity(0.8),
              borderRadius: BorderRadius.circular(24),
            ),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search services...',
                hintStyle: GoogleFonts.poppins(
                  color: const Color(0xFF4A148C).withOpacity(0.4),
                  fontSize: 14,
                ),
                prefixIcon: const Icon(Icons.search, color: Color(0xFF4A148C), size: 20),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 10),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final String title;
  final String imageUrl;

  const _ServiceCard({required this.title, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 182,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
              child: SafeNetworkImage(
                imageUrl: imageUrl,
                topLeftRadius: 22,
                topRightRadius: 22,
                borderRadius: 22,
              ),
            ),
          ),
          SizedBox(
            height: 48,
            child: Center(
              child: Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF4A148C),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
