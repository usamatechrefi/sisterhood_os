# Self Care Checkout & Flow Update

## Overview
Implemented the final stage of the Self Care flow: the **Checkout Screen**, and refined the Detail Screen to have a clear singular Call-to-Action.

## Features
- **Checkout Screen** (`self_care_checkout_screen.dart`):
  - **Date & Time**: Mock calendar and time selector.
  - **Item Review**: Shows the item being booked.
  - **Address**: Input fields for user address.
  - **Billing**: Detailed breakdown of cost and payment method.
  - **Navigation**: "Book Now" finalizes the flow (simulated).

- **Detail Screen Refactoring**:
  - Renamed "Book Now" to **"Add to Order"**.
  - Removed secondary "Add to Order" buttons from recommendations to prevent confusion.
  - Linked the main button to the new Checkout Screen.

## Flow
1.  **Makeup Services** list.
2.  **Detail Screen**: User reviews details and clicks "Add to Order".
3.  **Checkout Screen**: User enters details and books.

## Visuals
- Consistent purple theme (`#EBE3F0`, `AppColors.deepPurple`).
- Stacked mobile-friendly layout on all new screens.
