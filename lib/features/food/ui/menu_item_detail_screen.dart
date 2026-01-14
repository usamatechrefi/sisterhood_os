import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../data/models/menu_item_model.dart';
import '../state/menu_item_order_provider.dart';
import '../state/cart_provider.dart';
import '../../../core/config/app_routes.dart';
import 'widgets/add_to_cart_bottom_sheet.dart';
import 'widgets/checkout_bottom_sheet.dart';

/// Menu Item Detail Screen
/// Displays detailed information about a menu item with ordering options
/// 
/// Features:
/// - Menu item name and image
/// - Price display
/// - Description and serving information
/// - Quantity selector with increment/decrement
/// - Add to Cart and Order Now buttons
/// - Follows the existing app architecture and design system
class MenuItemDetailScreen extends ConsumerWidget {
  final MenuItemModel menuItem;

  const MenuItemDetailScreen({
    super.key,
    required this.menuItem,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orderState = ref.watch(menuItemOrderProvider);

    // Reset quantity when screen is first built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(menuItemOrderProvider.notifier).reset();
    });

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
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Menu Item Name
                Text(
                  menuItem.name,
                  style: GoogleFonts.poppins(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.purple,
                  ),
                ),

                const SizedBox(height: 24),

                // Main Content - Mobile Layout (Vertical Stack)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Left Section: Image and Action Buttons
                    _buildImageSection(context, ref),

                    const SizedBox(height: 24),

                    // Right Section: Details
                    _buildDetailsSection(orderState, ref),
                  ],
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Image Section with Action Buttons
  Widget _buildImageSection(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Menu Item Image
        Container(
          height: 250,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: AppColors.purple.withOpacity(0.2),
                blurRadius: 15,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.network(
              menuItem.imageUrl,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  color: AppColors.background,
                  child: Center(
                    child: CircularProgressIndicator(
                      color: AppColors.purple,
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
                  color: AppColors.background,
                  child: Icon(
                    Icons.restaurant,
                    size: 80,
                    color: AppColors.purple.withOpacity(0.5),
                  ),
                );
              },
            ),
          ),
        ),

        const SizedBox(height: 20),

        // Action Buttons Row
        Row(
          children: [
            // Add to Cart Button
            Expanded(
              child: _buildActionButton(
                label: 'Add to cart',
                onPressed: () {
                  final quantity = ref.read(menuItemOrderProvider).quantity;
                  ref.read(cartProvider.notifier).addToCart(menuItem, quantity);
                  
                  AddToCartBottomSheet.show(context, menuItem, quantity);
                },
                isPrimary: false,
              ),
            ),

            const SizedBox(width: 12),

            // Order Now Button
            Expanded(
              child: _buildActionButton(
                label: 'Order Now',
                onPressed: () async {
                  final success = await Navigator.pushNamed(context, AppRoutes.signup);
                  if (success == true && context.mounted) {
                    CheckoutBottomSheet.show(context);
                  }
                },
                isPrimary: true,
              ),
            ),
          ],
        ),
      ],
    );
  }

  /// Details Section with Price, Description, Serving, and Quantity
  Widget _buildDetailsSection(MenuItemOrderState orderState, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Price
        _buildSectionTitle('Price ${menuItem.price.toStringAsFixed(0)}Rs'),

        const SizedBox(height: 20),

        // Description
        _buildSectionTitle('Description'),
        const SizedBox(height: 8),
        Text(
          menuItem.description.isNotEmpty
              ? menuItem.description
              : 'ghsvbhjmkx;lzckvbdcsnxjmk,lz  adnskjmxz, vhgbjhnkjmlk,,l,l,,kmjnbhvgc  vbxnmklmnsbv',
          style: GoogleFonts.poppins(
            fontSize: 14,
            color: AppColors.deepPurple.withOpacity(0.8),
            height: 1.5,
          ),
        ),

        const SizedBox(height: 20),

        // Serving
        _buildSectionTitle('Serving'),
        const SizedBox(height: 8),
        Text(
          'ghsvbhjmkx;lzckvbdcsnxjmk,lz  adnskjmxz, vhgbjhnkjmlk,,l,l,,kmjnbhvgc  vbxnmklmnsbv',
          style: GoogleFonts.poppins(
            fontSize: 14,
            color: AppColors.deepPurple.withOpacity(0.8),
            height: 1.5,
          ),
        ),

        const SizedBox(height: 20),

        // Quantity
        _buildSectionTitle('Quantity'),
        const SizedBox(height: 12),
        _buildQuantitySelector(orderState, ref),
      ],
    );
  }

  /// Section Title Widget
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.poppins(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: AppColors.purple,
      ),
    );
  }

  /// Action Button Widget (Add to Cart / Order Now)
  Widget _buildActionButton({
    required String label,
    required VoidCallback onPressed,
    required bool isPrimary,
  }) {
    return Container(
      decoration: BoxDecoration(
        gradient: isPrimary
            ? const LinearGradient(
                colors: [AppColors.purple, AppColors.deepPurple],
              )
            : null,
        color: isPrimary ? null : AppColors.deepPurple,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: AppColors.purple.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  /// Quantity Selector Widget
  Widget _buildQuantitySelector(MenuItemOrderState orderState, WidgetRef ref) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF3E5F5), // Light purple
        borderRadius: BorderRadius.circular(50),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Decrement Button
          _buildQuantityButton(
            icon: Icons.remove,
            onPressed: () {
              ref.read(menuItemOrderProvider.notifier).decrementQuantity();
            },
            enabled: orderState.quantity > 1,
          ),

          // Quantity Display
          Container(
            constraints: const BoxConstraints(minWidth: 80),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Text(
              orderState.quantity.toString(),
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.deepPurple,
              ),
            ),
          ),

          // Increment Button
          _buildQuantityButton(
            icon: Icons.add,
            onPressed: () {
              ref.read(menuItemOrderProvider.notifier).incrementQuantity();
            },
            enabled: orderState.quantity < 99,
          ),
        ],
      ),
    );
  }

  /// Quantity Button Widget (Increment/Decrement)
  Widget _buildQuantityButton({
    required IconData icon,
    required VoidCallback onPressed,
    required bool enabled,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: enabled ? AppColors.deepPurple : AppColors.deepPurple.withOpacity(0.5),
        shape: BoxShape.circle,
      ),
      child: IconButton(
        onPressed: enabled ? onPressed : null,
        icon: Icon(
          icon,
          color: Colors.white,
          size: 20,
        ),
        padding: const EdgeInsets.all(8),
        constraints: const BoxConstraints(
          minWidth: 40,
          minHeight: 40,
        ),
      ),
    );
  }

  /// Show SnackBar Helper
  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: GoogleFonts.poppins(),
        ),
        backgroundColor: AppColors.deepPurple,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}
