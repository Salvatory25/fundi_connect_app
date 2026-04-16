// lib/models/technician_model.dart
import 'package:flutter/material.dart';

class Technician {
  final String id;
  final String name;
  final String category;
  final String location;
  final double rating;
  final String bio;

  Technician({
    required this.id,
    required this.name,
    required this.category,
    required this.location,
    required this.rating,
    required this.bio,
  });
}

class Category {
  final String title;
  final IconData icon;

  Category({required this.title, required this.icon, required String slug});
}