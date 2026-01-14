import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/config/app_routes.dart';
import '../../state/laundry_provider.dart';
import '../laundry_tailoring_screen.dart'; // To reuse SafeNetworkImage

class TailorsListScreen extends ConsumerWidget {
  const TailorsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tailors = ref.watch(tailorsProvider);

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
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Section: Title and Search
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Tailors',
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF880E4F),
                    ),
                  ),
                  // Search Bar
                  Container(
                    width: 180,
                    height: 40,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF3E5F5),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search',
                        hintStyle: GoogleFonts.poppins(
                          color: const Color(0xFF4A148C).withOpacity(0.4),
                          fontSize: 13,
                        ),
                        prefixIcon: const Icon(Icons.search, color: Color(0xFF4A148C), size: 18),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(vertical: 10),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // Tagline
              Center(
                child: Text(
                  'Quick Alterations one click away',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF880E4F),
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // List of Tailors using reusable TailorCard
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: tailors.length,
                separatorBuilder: (context, index) => const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  return TailorCard(tailor: tailors[index]);
                },
              ),
              
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

/// Reusable Tailor Card Widget using SafeNetworkImage
class TailorCard extends StatelessWidget {
  final TailorModel tailor;

  const TailorCard({super.key, required this.tailor});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRoutes.chat,
          arguments: tailor,
        );
      },
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        height: 70,
        child: Row(
          children: [
            // Tailor Profile Image (Pexels Stable URL)
            SafeNetworkImage(
              imageUrl: tailor.imageUrl,
              width: 70,
              height: 70,
              borderRadius: 12,
              placeholderIcon: Icons.person_outline_rounded,
            ),
            const SizedBox(width: 16),
            // Tailor Name Container
            Expanded(
              child: Container(
                height: 50,
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFFEBE3F0),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.03),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Text(
                  tailor.name,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: const Color(0xFF4A148C).withOpacity(0.8),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
