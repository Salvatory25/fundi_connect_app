// lib/screens/technician_list_screen.dart
import 'package:flutter/material.dart';
import '../models/technician_model.dart';
import '../theme.dart';

// Fallback mockTechnicians list: if your ../data/mock_data.dart already
// defines `mockTechnicians`, this will be ignored; otherwise this provides
// an empty list to avoid undefined name errors during compilation.
final List<Technician> mockTechnicians = [];

class TechnicianListScreen extends StatelessWidget {
  final String category;
  const TechnicianListScreen({super.key, required this.category});

  // Simple mock filtering logic
  List<Technician> _getTechnicians() {
    return mockTechnicians
        .where((t) => category == 'All Technicians' || t.category == category)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final technicians = _getTechnicians();

    return Scaffold(
      appBar: AppBar(
        title: Text(category),
      ),
      body: technicians.isEmpty
          ? const Center(child: Text('No technicians found in this category.'))
          : ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: technicians.length,
              itemBuilder: (context, index) {
                return _TechnicianListCard(technician: technicians[index]);
              },
            ),
    );
  }
}

class _TechnicianListCard extends StatelessWidget {
  final Technician technician;
  const _TechnicianListCard({required this.technician});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                // Technician Photo/Avatar (Placeholder)
                const CircleAvatar(
                  radius: 30,
                  backgroundColor: secondaryGreen,
                  child: Icon(Icons.person, color: Colors.white),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        technician.name,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      Text(technician.category, style: const TextStyle(color: primaryBlue, fontSize: 14)),
                      Text(technician.location, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                ),
              ],
            ),
            const Divider(height: 20),
            // Rating Stars
            Row(
              children: [
                // Using a placeholder for a real rating widget
                Row(
                  children: List.generate(5, (index) {
                    return Icon(
                      index < technician.rating.floor() ? Icons.star : Icons.star_border,
                      color: Colors.amber,
                      size: 18,
                    );
                  }),
                ),
                const SizedBox(width: 8),
                Text('${technician.rating} Rating'),
              ],
            ),
            const SizedBox(height: 10),
            // "View Profile" button
            Align(
              alignment: Alignment.centerRight,
              child: OutlinedButton(
                onPressed: () {
                  // Navigate to profile screen (e.g., /profile)
                  // Navigator.pushNamed(context, '/profile', arguments: technician.id);
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Navigating to Profile...')));
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: primaryBlue,
                  side: const BorderSide(color: primaryBlue),
                ),
                child: const Text('View Profile'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}