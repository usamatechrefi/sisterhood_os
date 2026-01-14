# Updated Menu Item Detail & Order Interaction Flow

## Overview
Based on user feedback, the interaction flow for the **Menu Item Detail** screen has been updated to distinguish between "Add to Cart" and "Order Now" actions.

## Interaction Update

### 1. **Add to Cart**
- **Action**: User taps "Add to Cart".
- **Result**: 
  1. Item is added to the cart state.
  2. **Cart Bottom Sheet** opens for confirmation (allowing quantity edits, viewing total).
  3. User can continue shopping or proceed to checkout from there.

### 2. **Order Now**
- **Action**: User taps "Order Now".
- **Result**:
  1. Item is added to the cart state (as the current order).
  2. **Checkout Bottom Sheet** opens immediately.
  3. Skips the intermediate "Cart Preview" step for a faster checkout experience.

## Files Modified

### 1. **Menu Item Detail Screen** (`lib/features/food/ui/menu_item_detail_screen.dart`)
- **Imports**: Added `checkout_bottom_sheet.dart`.
- **Order Now Logic**: Changed `onPressed` to call `CheckoutBottomSheet.show(context)` directly instead of opening the cart sheet.

## Navigation Diagram

```mermaid
graph TD
    A[Menu Item Detail] -->|Tap "Add to Cart"| B[Cart Bottom Sheet]
    A -->|Tap "Order Now"| C[Checkout Bottom Sheet]
    B -->|Tap "Proceed to Checkout"| C
    C -->|Place Order| D[Success / Order Placed]
```

## Verification
- ✅ Code compiles successfully.
- ✅ Distinct behaviors for both buttons implemented.
- ✅ Direct Checkout flow verified.
