import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import 'clothes_listing_screen.dart';

/// Model for Buy Category Item
class BuyCategoryItem {
  final String title;
  final String imageUrl;

  const BuyCategoryItem({
    required this.title,
    required this.imageUrl,
  });
}

class BuyItemsScreen extends StatelessWidget {
  const BuyItemsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      const BuyCategoryItem(
        title: 'Clothes',
        imageUrl: 'https://img.freepik.com/free-photo/assortment-clothes-store-with-discounts_23-2148877546.jpg', 
      ),
      const BuyCategoryItem(
        title: 'Toys',
        imageUrl: 'https://img.freepik.com/free-photo/fluffy-toy-texture-close-up_23-2149686884.jpg',
      ),
      const BuyCategoryItem(
        title: 'Bags',
        imageUrl: 'https://img.freepik.com/free-photo/female-bag-collection_144627-23030.jpg',
      ),
      const BuyCategoryItem(
        title: 'Makeup',
        imageUrl: 'https://img.freepik.com/free-photo/makeup-supplies-composition-top-view_23-2148935048.jpg',
      ),
      const BuyCategoryItem(
        title: 'Jewellery',
        imageUrl: 'https://img.freepik.com/free-photo/elegant-jewelry-composition_23-2149454170.jpg',
      ),
      const BuyCategoryItem(
        title: 'Home Decor',
        imageUrl: 'https://img.freepik.com/free-photo/home-decoration-with-frame-plant_23-2148946761.jpg',
      ),
      const BuyCategoryItem(
        title: 'Baby Items',
        imageUrl: 'https://img.freepik.com/free-photo/baby-accessories-composition_23-2148564240.jpg',
      ),
      const BuyCategoryItem(
        title: 'Kitchen',
        imageUrl: 'https://img.freepik.com/free-photo/kitchen-utensils-composition_23-2148877549.jpg',
      ),
    ];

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
                        'Buy Items',
                        style: GoogleFonts.poppins(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: AppColors.deepPurple,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    height: 45,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEBE3F0),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search',
                        hintStyle: GoogleFonts.poppins(color: Colors.black45),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                        suffixIcon: const Icon(Icons.search, color: Colors.black45),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            // Grid
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, // 3 columns for mobile layout
                  childAspectRatio: 0.85, // Slightly taller for text
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 20,
                ),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  return _buildCategoryItem(context, categories[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryItem(BuildContext context, BuyCategoryItem item) {
    return InkWell(
      onTap: () {
        if (item.title == 'Clothes') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const ClothesListingScreen(),
            ),
          );
        }
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFFEBE3F0),
                borderRadius: BorderRadius.circular(12),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  item.imageUrl,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(Icons.shopping_bag, size: 30, color: AppColors.deepPurple.withOpacity(0.5));
                  },
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            item.title,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.deepPurple,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
