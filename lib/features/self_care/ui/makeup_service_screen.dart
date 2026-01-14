import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../food/data/models/menu_item_model.dart';
import '../../food/state/cart_provider.dart';
import '../../food/ui/widgets/add_to_cart_bottom_sheet.dart';
import 'makeup_service_detail_screen.dart';

/// Model for Makeup Service Item
class MakeupServiceItem {
  final String id;
  final String title;
  final String subtitle;
  final String price;
  final String imageUrl;

  const MakeupServiceItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.imageUrl,
  });

  MenuItemModel toMenuItem() {
    // Parse price string like "Rs:1450" or "RS 1500"
    final priceValue = double.tryParse(price.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0.0;
    
    return MenuItemModel(
      id: id,
      chefId: 'makeup_service',
      name: title,
      imageUrl: imageUrl,
      category: subtitle,
      price: priceValue,
      description: subtitle,
    );
  }
}

class MakeupServiceScreen extends ConsumerWidget {
  const MakeupServiceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Mock Data based on the uploaded image
    // Updated with high-quality, distinct makeup images
    final services = [
      const MakeupServiceItem(
        id: '1',
        title: 'Eye Makeup Without Lashes',
        subtitle: 'Natural Look',
        price: 'Rs:1450',
        imageUrl: 'https://images.unsplash.com/photo-1487412912498-0447578fcca8?q=80&w=2070&auto=format&fit=crop',
      ),
      const MakeupServiceItem(
        id: '2',
        title: 'Eye Makeup Without Lashes',
        subtitle: 'Signature Smokey',
        price: 'Rs:1450',
        imageUrl: 'https://images.unsplash.com/photo-1512496015851-a90fb38ba796?q=80&w=2070&auto=format&fit=crop',
      ),
      const MakeupServiceItem(
        id: '3',
        title: 'Signature Full Makeup',
        subtitle: 'Party Glam',
        price: 'Rs:2450',
        imageUrl: 'https://images.unsplash.com/photo-1522335789203-aabd1fc54bc9?q=80&w=2070&auto=format&fit=crop',
      ),
      const MakeupServiceItem(
        id: '4',
        title: 'Eye Makeup Without Lashes',
        subtitle: 'Soft Glow',
        price: 'Rs:1450',
        imageUrl: 'https://images.unsplash.com/photo-1515688594390-b649af70d282?q=80&w=2012&auto=format&fit=crop',
      ),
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header & Search
            Container(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
              color: const Color(0xFFFAF9FD),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Makeup Services',
                        style: GoogleFonts.poppins(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: AppColors.deepPurple,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  
                  // Search Bar (Full width on mobile for better UX)
                  Container(
                    height: 45,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEBE3F0),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search',
                        hintStyle: GoogleFonts.poppins(
                          color: Colors.black45,
                          fontSize: 14,
                        ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        suffixIcon: const Icon(Icons.search, color: Colors.black45),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Service List
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(20),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 1, // Using 1 column (List) for these detailed cards on mobile is often better, 
                                     // but design shows 2 columns. 
                                     // Let's try 1 column wide cards first as the text is long. 
                                     // Actually, image shows grid. I'll do 1 column for mobile readability 
                                     // OR I can do a responsive LayoutBuilder. 
                                     // Let's stick to 1 column cards for "list view" style as they contain long text.
                                     // User request: "Adapt... mobile-friendly layout".
                                     childAspectRatio: 1.9, // Adjusted to 1.9 to providing more vertical space for card content and prevent overflow
                  mainAxisSpacing: 16,
                ),
                itemCount: services.length,
                itemBuilder: (context, index) {
                  return _buildServiceCard(context, ref, services[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildServiceCard(BuildContext context, WidgetRef ref, MakeupServiceItem service) {
    return InkWell(
      onTap: () {
        // Navigate to Service Detail
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MakeupServiceDetailScreen(service: service),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFEBE3F0), // Light purple card bg
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Image
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                bottomLeft: Radius.circular(20),
              ),
              child: Image.network(
                service.imageUrl,
                width: 110,
                height: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (c, e, s) => Container(
                  width: 110,
                  color: Colors.grey[300],
                  child: const Icon(Icons.face, size: 40, color: Colors.grey),
                ),
              ),
            ),
            
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      service.title,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      service.subtitle,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.black54,
                      ),
                    ),
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Add Button
                        ElevatedButton(
                          onPressed: () {
                            final menuItem = service.toMenuItem();
                            ref.read(cartProvider.notifier).addToCart(menuItem, 1);
                            AddToCartBottomSheet.show(context, menuItem, 1);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.deepPurple, // Purple button
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            minimumSize: const Size(0, 32), // Compact button
                            elevation: 0,
                          ),
                          child: Text(
                            'Add +',
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        
                        // Price
                        Text(
                          service.price,
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                      ],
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
