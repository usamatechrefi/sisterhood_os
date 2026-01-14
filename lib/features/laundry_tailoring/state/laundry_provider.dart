import 'package:flutter_riverpod/flutter_riverpod.dart';

class LaundryServiceModel {
  final String id;
  final String title;
  final String imageUrl;

  const LaundryServiceModel({
    required this.id,
    required this.title,
    required this.imageUrl,
  });
}

final laundryServicesProvider = Provider<List<LaundryServiceModel>>((ref) {
  return [
    const LaundryServiceModel(
      id: 'tailors',
      title: 'Tailors',
      imageUrl: 'https://images.pexels.com/photos/4614234/pexels-photo-4614234.jpeg?auto=compress&cs=tinysrgb&w=800', // Sewing Machine
    ),
    const LaundryServiceModel(
      id: 'laundry',
      title: 'Laundry',
      imageUrl: 'https://images.pexels.com/photos/5591581/pexels-photo-5591581.jpeg?auto=compress&cs=tinysrgb&w=800', // Laundry Basket
    ),
  ];
});

final laundryHeroImageProvider = Provider<String>((ref) {
  return 'https://images.pexels.com/photos/5591586/pexels-photo-5591586.jpeg?auto=compress&cs=tinysrgb&w=800'; // Washing Machine closeup
});

final tailoringTallImageProvider = Provider<String>((ref) {
  return 'https://images.pexels.com/photos/3738096/pexels-photo-3738096.jpeg?auto=compress&cs=tinysrgb&w=800'; // Fabrics and Scissors
});

class TailorModel {
  final String id;
  final String name;
  final String imageUrl;

  const TailorModel({
    required this.id,
    required this.name,
    required this.imageUrl,
  });
}

final tailorsProvider = Provider<List<TailorModel>>((ref) {
  return [
    const TailorModel(
      id: '1',
      name: 'Shahida Tailors',
      imageUrl: 'https://images.pexels.com/photos/1181682/pexels-photo-1181682.jpeg?auto=compress&cs=tinysrgb&w=200',
    ),
    const TailorModel(
      id: '2',
      name: 'Ambreen Stitches',
      imageUrl: 'https://images.pexels.com/photos/1181519/pexels-photo-1181519.jpeg?auto=compress&cs=tinysrgb&w=200',
    ),
    const TailorModel(
      id: '3',
      name: 'Rukhsana Designs',
      imageUrl: 'https://images.pexels.com/photos/1181414/pexels-photo-1181414.jpeg?auto=compress&cs=tinysrgb&w=200',
    ),
    const TailorModel(
      id: '4',
      name: 'Farida Boutique',
      imageUrl: 'https://images.pexels.com/photos/1181514/pexels-photo-1181514.jpeg?auto=compress&cs=tinysrgb&w=200',
    ),
  ];
});
