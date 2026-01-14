import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import 'buy_items_screen.dart';

/// Screen for Buy, Sell, and Rent functionality
class BuySellRentScreen extends StatelessWidget {
  const BuySellRentScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
              // Header Section with Image
              Stack(
                children: [
                   // Text Content
                   Padding(
                     padding: const EdgeInsets.only(right: 100), // Make room for image on right
                     child: Column(
                       crossAxisAlignment: CrossAxisAlignment.start,
                       children: [
                          Text(
                            'Trusted buy, sell & rent — within the sisterhood.',
                            style: GoogleFonts.poppins(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: AppColors.deepPurple,
                              height: 1.2,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Where sisterhood meets trusted deals.',
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: AppColors.purple,
                            ),
                          ),
                       ],
                     ),
                   ),
                   // Top Right Visual
                   Positioned(
                     right: 0,
                     top: 0,
                     child: Container(
                       width: 100,
                       height: 100,
                       decoration: const BoxDecoration(
                         shape: BoxShape.circle,
                        color: Colors.white, 
                       ),
                       // Placeholder for the shopping illustration
                       child: ClipOval(
                         child: Image.network(
                           'https://img.freepik.com/free-vector/shopping-online-concept-illustration_114360-1084.jpg?w=740&t=st=1700000000~exp=1700000600~hmac=dummy', 
                           fit: BoxFit.cover,
                           errorBuilder: (c, e, s) => Icon(Icons.shopping_bag, size: 40, color: AppColors.purple.withOpacity(0.5)),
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
                  color: const Color(0xFFEBE3F0),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search',
                    hintStyle: GoogleFonts.poppins(color: Colors.black54),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                    suffixIcon: const Icon(Icons.search, color: Colors.black54),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // Categories Row/Grid
              // Using Row with Expanded for equal width spacing on mobile
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildCategoryCard(context, 'BUY', Icons.shopping_bag_outlined, 'assets/images/buy_icon.png'),
                  const SizedBox(width: 12),
                  _buildCategoryCard(context, 'Sell', Icons.real_estate_agent_outlined, 'assets/images/sell_icon.png'),
                  const SizedBox(width: 12),
                  _buildCategoryCard(context, 'Rent', Icons.key_outlined, 'assets/images/rent_icon.png'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryCard(BuildContext context, String title, IconData iconFallback, String assetPath) {
    return Expanded(
      child: Container(
        height: 140, // Fixed height for square-ish look
        decoration: BoxDecoration(
          color: const Color(0xFFEBE3F0), // Light purple card bg
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
             BoxShadow(
               color: Colors.black.withOpacity(0.03),
               blurRadius: 6,
               offset: const Offset(0, 4),
             ),
          ],
        ),
        child: InkWell(
          onTap: () {
            if (title.toUpperCase() == 'BUY') {
              Navigator.push(
                context, 
                MaterialPageRoute(builder: (context) => const BuyItemsScreen()),
              );
            }
          },
          borderRadius: BorderRadius.circular(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Image / Icon
              Container(
                width: 60,
                height: 60,
                color: Colors.transparent, // Placeholder for image bg
                child: Image.asset(
                  assetPath,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(iconFallback, size: 40, color: AppColors.deepPurple);
                  },
                ),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.deepPurple,
                  textStyle: const TextStyle(letterSpacing: 0.5),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
