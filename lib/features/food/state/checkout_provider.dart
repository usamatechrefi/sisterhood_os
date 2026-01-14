import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Checkout Form State
class CheckoutState {
  final bool isLoading;
  final String? error;

  const CheckoutState({
    this.isLoading = false,
    this.error,
  });

  CheckoutState copyWith({
    bool? isLoading,
    String? error,
  }) {
    return CheckoutState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

/// Checkout Notifier
class CheckoutNotifier extends Notifier<CheckoutState> {
  @override
  CheckoutState build() {
    return const CheckoutState();
  }

  Future<void> placeOrder({
    required String fullName,
    required String email,
    required String phone,
    required String address,
    required String instructions,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));
      
      // Order placed successfully
      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      rethrow;
    }
  }
}

/// Provider for checkout state
final checkoutProvider = NotifierProvider<CheckoutNotifier, CheckoutState>(CheckoutNotifier.new);
