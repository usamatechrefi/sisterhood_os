import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import 'makeup_service_screen.dart';

/// Self Care Service Model
class SelfCareService {
  final String title;
  final String imageUrl; 
  
  const SelfCareService(this.title, this.imageUrl);
}

class SelfCareScreen extends StatelessWidget {
  const SelfCareScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // List of services with professional image URLs
    final services = [
      const SelfCareService('Makeup', 'https://images.unsplash.com/photo-1522335789203-aabd1fc54bc9?q=80&w=2070&auto=format&fit=crop'),
      const SelfCareService('Waxing', 'https://images.unsplash.com/photo-1596178065887-1198b6148b2b?q=80&w=2070&auto=format&fit=crop'),
      const SelfCareService('Hair Styling', 'https://images.unsplash.com/photo-1562322140-8baeececf3df?q=80&w=2069&auto=format&fit=crop'),
      const SelfCareService('Massage', 'https://images.unsplash.com/photo-1519823551278-64ac92734fb1?q=80&w=2070&auto=format&fit=crop'),
      const SelfCareService('Hair Treatment', 'https://images.unsplash.com/photo-1500315331616-db4f707c24d1?q=80&w=2070&auto=format&fit=crop'),
      const SelfCareService('Mani Pedi', 'https://images.unsplash.com/photo-1632345031435-07cc66bc24b6?q=80&w=2070&auto=format&fit=crop'),
      const SelfCareService('Facial', 'https://images.unsplash.com/photo-1570172619644-dfd03ed5d881?q=80&w=2070&auto=format&fit=crop'),
      const SelfCareService('Mehndi', 'https://images.unsplash.com/photo-1563804365313-087094033100?q=80&w=2070&auto=format&fit=crop'),
    ];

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
              Text(
                'Self-care with comfort, privacy, and trust.',
                style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.deepPurple,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Verified women professionals because you deserve peace of mind.',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  color: AppColors.textDark,
                  fontWeight: FontWeight.w400,
                ),
              ),
              
              const SizedBox(height: 20),
              
              // Hero Image
              Container(
                width: double.infinity,
                height: 180,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(100),
                    bottomLeft: Radius.circular(100),
                    bottomRight: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                  image: const DecorationImage(
                    image: NetworkImage('https://images.unsplash.com/photo-1560750588-73207b1ef5b8?q=80&w=2070&auto=format&fit=crop'),
                    fit: BoxFit.cover,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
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

              const SizedBox(height: 30),
              
              Center(
                child: Text(
                  'Services',
                  style: GoogleFonts.poppins(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColors.deepPurple,
                  ),
                ),
              ),
              
              const SizedBox(height: 20),

              // Updated Services Grid/List - Using horizontal layout as requested "next to each name"
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: services.length,
                separatorBuilder: (context, index) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  return _buildServiceItem(context, services[index]);
                },
              ),
              
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildServiceItem(BuildContext context, SelfCareService service) {
    return InkWell(
      onTap: () {
        if (service.title == 'Makeup') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const MakeupServiceScreen(),
            ),
          );
        }
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 70,
        child: Row(
          children: [
            // Service Image on the left
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                color: const Color(0xFFE0E0E0),
                borderRadius: BorderRadius.circular(12),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  service.imageUrl,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return const Center(
                      child: CircularProgressIndicator(strokeWidth: 2),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.spa, color: Colors.grey),
                ),
              ),
            ),
            const SizedBox(width: 16),
            // Text inside a rounded rectangle for a premium feel
            Expanded(
              child: Container(
                height: 50,
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3E5F5), // Light purple background
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      service.title,
                      style: GoogleFonts.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.deepPurple,
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 14,
                      color: AppColors.deepPurple.withOpacity(0.5),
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
