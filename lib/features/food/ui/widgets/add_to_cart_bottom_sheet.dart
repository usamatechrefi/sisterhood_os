import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sisterhood_os/features/food/state/menu_item_order_provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../data/models/menu_item_model.dart';
import '../../state/cart_provider.dart';
import 'checkout_bottom_sheet.dart';

/// Add to Cart Bottom Sheet
/// Displays a modal sheet to confirm adding an item to cart and viewing cart summary
/// 
/// Features:
/// - Cart header with purple background
/// - List of added items (for context)
/// - Total price calculation
/// - "Proceed to checkout" button
/// - Follows the existing design system
class AddToCartBottomSheet extends ConsumerWidget {
  final MenuItemModel currentItem;
  final int initialQuantity;

  const AddToCartBottomSheet({
    super.key,
    required this.currentItem,
    required this.initialQuantity,
  });

  static void show(BuildContext context, MenuItemModel item, int quantity) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => AddToCartBottomSheet(
        currentItem: item,
        initialQuantity: quantity,
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Add item to cart immediately when the sheet opens (preview logic)
    // In a real app, you might want a separate "confirm" step, but per the design 
    // it seems like a "Cart" view. We'll show the current cart content.
    final cartState = ref.watch(cartProvider);

    return Container(
      height: MediaQuery.of(context).size.height * 0.75, // 75% height
      decoration: const BoxDecoration(
        color: Color(0xFFEBE3F0), // Light purple cart background
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
            decoration: const BoxDecoration(
              color: AppColors.deepPurple,
              borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Cart',
                  style: GoogleFonts.poppins(
                    fontSize: 24,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close, color: Colors.white),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  style: IconButton.styleFrom(
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                ),
              ],
            ),
          ),

          // Items List
          Expanded(
            child: cartState.items.isEmpty
                ? _buildEmptyCart()
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
                    itemCount: cartState.items.length,
                    separatorBuilder: (context, index) => const SizedBox(height: 16),
                    itemBuilder: (context, index) {
                      return _buildCartItemTile(context, ref, cartState.items[index]);
                    },
                  ),
          ),

          // Footer
          Container(
            padding: EdgeInsets.only(
              left: 24,
              right: 24,
              top: 20,
              bottom: MediaQuery.of(context).padding.bottom + 20,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFEBE3F0),
              boxShadow: [
                BoxShadow(
                  color: AppColors.purple.withOpacity(0.1),
                  offset: const Offset(0, -4),
                  blurRadius: 10,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Total Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total :',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                    Text(
                      '${cartState.totalAmount.toStringAsFixed(0)}rs',
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Proceed Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context); // Close cart sheet
                      CheckoutBottomSheet.show(context); // Open checkout sheet
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.deepPurple,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 4,
                    ),
                    child: Text(
                      'Proceed to checkout',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyCart() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 64,
            color: AppColors.deepPurple.withOpacity(0.3),
          ),
          const SizedBox(height: 16),
          Text(
            'Your cart is empty',
            style: GoogleFonts.poppins(
              fontSize: 16,
              color: AppColors.deepPurple.withOpacity(0.6),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCartItemTile(BuildContext context, WidgetRef ref, CartItemModel item) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.6),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Item Image (Small square)
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.grey[200],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                item.menuItem.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const Icon(Icons.fastfood, size: 30, color: Colors.grey),
              ),
            ),
          ),

          const SizedBox(width: 16),

          // Name and Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.menuItem.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                ),
                Text(
                  item.menuItem.category,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),

          // Quantity Controls
          Row(
            children: [
              _buildQtyBtn(
                icon: Icons.remove, 
                onTap: () {
                   ref.read(cartProvider.notifier).updateQuantity(item.menuItem.id, item.quantity - 1);
                }
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  '${item.quantity}',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              _buildQtyBtn(
                icon: Icons.add, 
                onTap: () {
                  ref.read(cartProvider.notifier).addToCart(item.menuItem, 1);
                }
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQtyBtn({required IconData icon, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: AppColors.deepPurple.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 16, color: AppColors.deepPurple),
      ),
    );
  }
}
