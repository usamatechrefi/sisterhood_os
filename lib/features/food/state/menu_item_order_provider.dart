import 'package:flutter_riverpod/flutter_riverpod.dart';

/// State for menu item order details
class MenuItemOrderState {
  final int quantity;

  const MenuItemOrderState({
    this.quantity = 1,
  });

  MenuItemOrderState copyWith({
    int? quantity,
  }) {
    return MenuItemOrderState(
      quantity: quantity ?? this.quantity,
    );
  }
}

/// Notifier for menu item order state (Riverpod 3.x)
class MenuItemOrderNotifier extends Notifier<MenuItemOrderState> {
  @override
  MenuItemOrderState build() {
    return const MenuItemOrderState();
  }

  void incrementQuantity() {
    if (state.quantity < 99) {
      state = state.copyWith(quantity: state.quantity + 1);
    }
  }

  void decrementQuantity() {
    if (state.quantity > 1) {
      state = state.copyWith(quantity: state.quantity - 1);
    }
  }

  void setQuantity(int quantity) {
    if (quantity >= 1 && quantity <= 99) {
      state = state.copyWith(quantity: quantity);
    }
  }

  void reset() {
    state = const MenuItemOrderState();
  }
}

/// Provider for menu item order state
final menuItemOrderProvider = NotifierProvider<MenuItemOrderNotifier, MenuItemOrderState>(MenuItemOrderNotifier.new);
