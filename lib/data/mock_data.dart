// lib/data/mock_data.dart
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../models/technician_model.dart';

// --- Categories Data ---
final List<Category> mockCategories = [
  Category(title: 'Electrical Technicians', slug: 'electrical', icon: FontAwesomeIcons.bolt),
  Category(title: 'Plumbing Technicians', slug: 'plumbing', icon: FontAwesomeIcons.faucet),
  Category(title: 'Carpentry Technicians', slug: 'carpentry', icon: FontAwesomeIcons.hammer),
  Category(title: 'Mechanical Technicians', slug: 'mechanical', icon: FontAwesomeIcons.gears), // CHANGED 'cogs' to 'gears'
  Category(title: 'ICT Technicians (CCT, networking, etc.)', slug: 'ict', icon: FontAwesomeIcons.computer),
  Category(title: 'Electronics Technicians', slug: 'electronics', icon: FontAwesomeIcons.microchip),
  Category(title: 'Solar Technicians', slug: 'solar', icon: FontAwesomeIcons.solarPanel),
  Category(title: 'HVAC & Refrigeration', slug: 'hvac', icon: FontAwesomeIcons.snowflake),
  Category(title: 'Masonry & Construction', slug: 'masonry', icon: FontAwesomeIcons.building),
];

// --- Technician Data ---
// ... (Rest of the mock data remains the same)