import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/module_model.dart';

// City State
class CityNotifier extends Notifier<String> {
  @override
  String build() {
    return 'Lahore';
  }

  void setCity(String city) {
    state = city;
  }
}

final selectedCityProvider = NotifierProvider<CityNotifier, String>(CityNotifier.new);

// Available Cities (could be from API, but hardcoded for now)
final citiesProvider = Provider<List<String>>((ref) {
  return ['Lahore', 'Karachi', 'Islamabad', 'Rawalpindi', 'Peshawar'];
});

// Modules Data
final modulesProvider = Provider<List<ModuleModel>>((ref) {
  return [
    const ModuleModel(
      title: 'Home made food',
      icon: Icons.restaurant_menu_rounded,
      color: Color(0xFFFCE4EC), // Light Pink
      route: '/food',
    ),
    const ModuleModel(
      title: 'Pick & Drop',
      icon: Icons.directions_car_rounded,
      color: Color(0xFFFFEBEE), // Light Red
      route: '/ride',
    ),
    const ModuleModel(
      title: 'Emergency Help',
      icon: Icons.campaign_rounded,
      color: Color(0xFFE3F2FD), // Light Blue
      route: '/sos',
    ),
    const ModuleModel(
      title: 'Self-care at Home',
      icon: Icons.spa_rounded,
      color: Color(0xFFF3E5F5), // Light Purple
      route: '/self_care',
    ),
    const ModuleModel(
      title: 'Sell / Rent / Share',
      icon: Icons.shopping_bag_outlined,
      color: Color(0xFFE8F5E9), // Light Green
      route: '/marketplace',
    ),
    const ModuleModel(
      title: 'Event Support',
      icon: Icons.event_available_rounded,
      color: Color(0xFFFFF3E0), // Light Orange
      route: '/events',
    ),
    const ModuleModel(
      title: 'Laundry & Tailoring',
      icon: Icons.local_laundry_service_rounded,
      color: Color(0xFFEDE7F6), // Light Deep Purple
      route: '/laundry_tailoring',
    ),
  ];
});
