import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/food_category_model.dart';

final foodCategoriesProvider = Provider<List<FoodCategoryModel>>((ref) {
  return [
    const FoodCategoryModel(
      id: '1',
      title: 'Breakfast',
      // Very high traffic, stable Unsplash image for breakfast
      imageUrl: 'https://images.unsplash.com/photo-1482049016688-2d3e1b311543?q=80&w=2070&auto=format&fit=crop', 
    ),
    const FoodCategoryModel(
      id: '2',
      title: 'Lunch',
      // High traffic lunch image
      imageUrl: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?q=80&w=2080&auto=format&fit=crop',
    ),
    const FoodCategoryModel(
      id: '3',
      title: 'Dinner',
      // High traffic dinner image
      imageUrl: 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?q=80&w=2070&auto=format&fit=crop',
    ),
    const FoodCategoryModel(
      id: '4',
      title: 'Snacks',
      // High traffic snack image
      imageUrl: 'https://images.unsplash.com/photo-1626132647523-66f5bf380027?q=80&w=1740&auto=format&fit=crop',
    ),
  ];
});

final heroImageProvider = Provider<String>((ref) {
  // Main hero image (very stable)
  return 'https://images.unsplash.com/photo-1588166524941-3bf61a9c41db?q=80&w=1884&auto=format&fit=crop';
});
