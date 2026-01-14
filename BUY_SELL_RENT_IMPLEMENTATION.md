# Buy/Sell/Rent Module Implementation

## Overview
Implemented the **Sell / Rent / Share** module (Marketplace). This screen provides a gateway for users to Buy, Sell, or Rent items within the Sisterhood ecosystem.

## Features
- **Header**: "Trusted buy, sell & rent" branding with custom illustration.
- **Search**: Interactive search bar for finding items.
- **Categories**: Three prominent cards (**Buy**, **Sell**, **Rent**) styled responsively for mobile.

## Integration
- Linked Dashboard entry "Sell / Rent / Share" to `BuySellRentScreen`.
- Registered route `AppRoutes.marketplace` in `main.dart`.

## UI Details
- **Responsive Layout**: Category cards use `Expanded` to fill width evenly in a Row, ideal for standard mobile width.
- **Visuals**: Matched colors (`#EBE3F0` cards, Purple text) and icons with the provided design.
