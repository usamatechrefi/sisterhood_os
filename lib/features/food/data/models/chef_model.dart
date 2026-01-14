/// Chef Model
/// Represents a home chef/service provider in the food module
class ChefModel {
  final String id;
  final String name;
  final String imageUrl;
  final List<String> services; // e.g., ['Breakfast', 'Lunch']
  final double rating;
  final int reviewCount;

  const ChefModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.services,
    this.rating = 0.0,
    this.reviewCount = 0,
  });
}
