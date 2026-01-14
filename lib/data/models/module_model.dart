import 'package:flutter/material.dart';

class ModuleModel {
  final String title;
  final IconData icon;
  final Color color;
  final String route;

  const ModuleModel({
    required this.title,
    required this.icon,
    required this.color,
    required this.route,
  });
}
