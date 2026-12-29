import 'package:flutter/material.dart';

class CategoryModel {
  /// NewsAPI category id, e.g. 'sports'.
  final String id;
  final IconData icon;
  final List<Color> gradient;

  const CategoryModel({
    required this.id,
    required this.icon,
    required this.gradient,
  });

  static const List<CategoryModel> categories = [
    CategoryModel(
      id: 'general',
      icon: Icons.public,
      gradient: [Color(0xFF1565C0), Color(0xFF42A5F5)],
    ),
    CategoryModel(
      id: 'business',
      icon: Icons.business_center,
      gradient: [Color(0xFF2E7D32), Color(0xFF66BB6A)],
    ),
    CategoryModel(
      id: 'entertainment',
      icon: Icons.movie,
      gradient: [Color(0xFF6A1B9A), Color(0xFFAB47BC)],
    ),
    CategoryModel(
      id: 'health',
      icon: Icons.health_and_safety,
      gradient: [Color(0xFFC62828), Color(0xFFEF5350)],
    ),
    CategoryModel(
      id: 'science',
      icon: Icons.science,
      gradient: [Color(0xFF00695C), Color(0xFF26A69A)],
    ),
    CategoryModel(
      id: 'sports',
      icon: Icons.sports_soccer,
      gradient: [Color(0xFFEF6C00), Color(0xFFFFA726)],
    ),
    CategoryModel(
      id: 'technology',
      icon: Icons.memory,
      gradient: [Color(0xFF283593), Color(0xFF5C6BC0)],
    ),
  ];
}
