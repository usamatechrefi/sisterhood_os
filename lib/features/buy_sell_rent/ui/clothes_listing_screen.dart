import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import 'clothing_detail_screen.dart';

/// Model for Clothing Item
class ClothingItem {
  final String title;
  final String imageUrl;
  final String price;

  const ClothingItem({
    required this.title,
    required this.imageUrl,
    required this.price,
  });
}

class ClothesListingScreen extends StatelessWidget {
  const ClothesListingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock data based on the design image
    final clothes = List.generate(8, (index) => const ClothingItem(
      title: 'New Navy Ninja Balaclava Hoodies For Men | Ninja',
      imageUrl: 'https://img.freepik.com/free-photo/man-wearing-hoodie-portrait_23-2149021434.jpg', // Professional placeholder
      price: 'RS 1500',
    ));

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
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Header & Search
            Container(
              padding: const EdgeInsets.all(20),
              color: const Color(0xFFFAF9FD),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Clothes',
                        style: GoogleFonts.poppins(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: AppColors.deepPurple,
                        ),
                      ),
                      // Search bar integrated into header area for mobile efficiency
                      Container(
                        width: 150,
                        height: 36,
                        decoration: BoxDecoration(
                          color: const Color(0xFFEBE3F0),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Search',
                            hintStyle: GoogleFonts.poppins(color: Colors.black45, fontSize: 12),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                            suffixIcon: const Icon(Icons.search, color: Colors.black45, size: 18),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            // Grid of Clothes
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // 2 columns for better focus on content
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 24,
                  childAspectRatio: 0.7, // Taller cards for images and text
                ),
                itemCount: clothes.length,
                itemBuilder: (context, index) {
                  return _buildClothesCard(context, clothes[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildClothesCard(BuildContext context, ClothingItem item) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ClothingDetailScreen(item: item),
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image Container
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFFEBE3F0),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.02),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  item.imageUrl,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(Icons.checkroom, size: 40, color: AppColors.deepPurple.withOpacity(0.3));
                  },
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          // Title
          Text(
            item.title,
            style: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF7A4B91), // Specific purple from design
              height: 1.3,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          // Price
          Text(
            item.price,
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: AppColors.deepPurple,
            ),
          ),
        ],
      ),
    );
  }
}
