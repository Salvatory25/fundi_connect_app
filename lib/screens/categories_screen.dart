// lib/screens/categories_screen.dart
import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../theme.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Technician Categories'),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16.0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 3 / 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: mockCategories.length,
        itemBuilder: (context, index) {
          final category = mockCategories[index];
          return _CategoryGridItem(
            categoryTitle: category.title,
            icon: category.icon,
            onTap: () {
              Navigator.pushNamed(context, '/list', arguments: category.title);
            },
          );
        },
      ),
    );
  }
}

class _CategoryGridItem extends StatelessWidget {
  final String categoryTitle;
  final IconData icon;
  final VoidCallback onTap;

  const _CategoryGridItem({
    required this.categoryTitle,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Card(
        color: Colors.white,
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Icon(icon, size: 40, color: primaryBlue),
              const SizedBox(height: 10),
              Text(
                categoryTitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: textColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}