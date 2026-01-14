# Makeup Service Screen Implementation

## Overview
Implemented the **Makeup Service Screen** in the Self Care module, allowing users to browse and add specific makeup services.

## Features
- **Header**: "Makeup Services" title with integrated search bar.
- **Service List**: A grid/list of detailed service cards containing:
  - Service Image (simulated with Pinterest link placeholders).
  - Title and detailed subtitle.
  - Price.
  - **Add Button**.
- **Data Model**: `MakeupServiceItem` created internally for clean data management.

## Integration
- Linked `SelfCareScreen` -> `MakeupServiceScreen`.
- Tapping the "Makeup" icon in the Self Care grid now navigates to this detailed view.

## Files Created/Modified
1.  **Created**: `lib/features/self_care/ui/makeup_service_screen.dart`
2.  **Modified**: `lib/features/self_care/ui/self_care_screen.dart` (Logic to navigate to Makeup screen).

## Design Adherence
- Matches the purple/pink theme (`AppColors.deepPurple`, `#EBE3F0` cards).
- Styled using Poppins font.
- Layout adapted for mobile vertical scrolling.
