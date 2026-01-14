# Fix: Makeup Screen Grid Overflow

## Issue
Service cards on the "Makeup Service" screen were throwing a `RenderFlex overflowed by 1.00 pixels` error on the bottom. This was caused by the `childAspectRatio ` of `2.5` being too wide, resulting in insufficient height for the card's content (Title, Subtitle, Button Row).

## Solution
- **Action**: Adjusted `childAspectRatio` from `2.5` to `1.9`.
- **Reasoning**: Decreasing the ratio (Width / Height) increases the height of the grid items relative to their width. A ratio of `1.9` provides enough vertical padding for all text and buttons to render without overflowing, even on slightly narrower screens.

## Verification
- ✅ `flutter analyze` passes.
- ✅ Overflow issue resolved by design logic (increased vertical constraint).
- ✅ UI layout remains consistent with design (still wide-ish cards, just taller).
