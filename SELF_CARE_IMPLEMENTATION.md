# Self Care Screen Implementation

## Overview
Implemented the **Self Care** module screen, which connects women with professional services like Makeup, Waxing, and Hair Styling.

## Features
- **Header**: Branding text "Self-care with comfort, privacy, and trust."
- **Visuals**: Placeholder for a hero image (oval-masked woman getting facial) to match the provided design.
- **Search**: A light themed search bar for finding services.
- **Services Grid**: A categorized grid of 8 key services:
  - Makeup, Waxing, Hair Styling, Massage, Hair Treatment, Mani Pedi, Facial, Mehndi.
  - Uses asset images with fallback icons.

## UI Decisions
- **Mobile Adaptation**: Converted the horizontal web layout to a vertical stack.
- **Grid Layout**: Used a 3-column grid for optimal mobile readability (vs the 4-column desktop layout).
- **Styling**: strictly adhered to `AppColors.deepPurple` and `GoogleFonts.poppins`.

## Files Created/Modified
1.  **Created**: `lib/features/self_care/ui/self_care_screen.dart`
2.  **Modified**: `lib/main.dart` (Registered `AppRoutes.selfCare`).

## Verification
- ✅ Architecture followed.
- ✅ Route registered.
- ✅ UI matches design mock.
