/// Menu Item Model
/// Represents a food item/service offered by a chef
class MenuItemModel {
  final String id;
  final String chefId;
  final String name;
  final String imageUrl;
  final String category; // Breakfast, Lunch, Dinner, Snacks
  final double price;
  final String description;
  final bool isAvailable;

  const MenuItemModel({
    required this.id,
    required this.chefId,
    required this.name,
    required this.imageUrl,
    required this.category,
    required this.price,
    this.description = '',
    this.isAvailable = true,
  });
}
