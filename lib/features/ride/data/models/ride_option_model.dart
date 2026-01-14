import 'package:flutter/material.dart';

/// Model for Ride Options
class RideOption {
  final String id;
  final String name;
  final String iconAsset;
  final Color backgroundColor;

  const RideOption({
    required this.id,
    required this.name,
    required this.iconAsset,
    required this.backgroundColor,
  });
}
