import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/menu_item_model.dart';

/// Cart Item Model
class CartItemModel {
  final MenuItemModel menuItem;
  final int quantity;

  const CartItemModel({
    required this.menuItem,
    required this.quantity,
  });

  double get totalPrice => menuItem.price * quantity;

  CartItemModel copyWith({
    MenuItemModel? menuItem,
    int? quantity,
  }) {
    return CartItemModel(
      menuItem: menuItem ?? this.menuItem,
      quantity: quantity ?? this.quantity,
    );
  }
}

/// Cart State
class CartState {
  final List<CartItemModel> items;

  const CartState({
    this.items = const [],
  });
  
  double get totalAmount => items.fold(0, (sum, item) => sum + item.totalPrice);
  int get itemCount => items.fold(0, (sum, item) => sum + item.quantity);

  CartState copyWith({
    List<CartItemModel>? items,
  }) {
    return CartState(
      items: items ?? this.items,
    );
  }
}

/// Cart Notifier (Riverpod 3.x)
class CartNotifier extends Notifier<CartState> {
  @override
  CartState build() {
    return const CartState();
  }

  void addToCart(MenuItemModel item, int quantity) {
    if (quantity <= 0) return;

    final existingIndex = state.items.indexWhere((i) => i.menuItem.id == item.id);
    
    if (existingIndex >= 0) {
      // Update quantity if item exists
      final updatedItems = List<CartItemModel>.from(state.items);
      updatedItems[existingIndex] = updatedItems[existingIndex].copyWith(
        quantity: updatedItems[existingIndex].quantity + quantity,
      );
      state = state.copyWith(items: updatedItems);
    } else {
      // Add new item
      state = state.copyWith(
        items: [...state.items, CartItemModel(menuItem: item, quantity: quantity)],
      );
    }
  }

  void removeFromCart(String itemId) {
    state = state.copyWith(
      items: state.items.where((i) => i.menuItem.id != itemId).toList(),
    );
  }

  void updateQuantity(String itemId, int quantity) {
    if (quantity <= 0) {
      removeFromCart(itemId);
      return;
    }

    final updatedItems = state.items.map((item) {
      if (item.menuItem.id == itemId) {
        return item.copyWith(quantity: quantity);
      }
      return item;
    }).toList();

    state = state.copyWith(items: updatedItems);
  }

  void clearCart() {
    state = const CartState();
  }
}

/// Provider for cart state
final cartProvider = NotifierProvider<CartNotifier, CartState>(CartNotifier.new);
