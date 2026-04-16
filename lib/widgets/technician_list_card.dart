// lib/widgets/technician_list_card.dart
import 'package:flutter/material.dart';
import '../models/technician_model.dart';
import '../theme.dart';

class TechnicianListCard extends StatelessWidget {
  final Technician technician;
  final VoidCallback onViewProfile;

  const TechnicianListCard({
    super.key,
    required this.technician,
    required this.onViewProfile,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Top Section: Avatar, Name, Category, Location ---
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Technician Avatar (First letter of name)
                CircleAvatar(
                  radius: 30,
                  backgroundColor: primaryBlue.withOpacity(0.1),
                  child: Text(
                    technician.name[0].toUpperCase(),
                    style: const TextStyle(color: primaryBlue, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Name
                      Text(
                        technician.name,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      // Category
                      Text(technician.category, style: const TextStyle(color: primaryBlue, fontSize: 14)),
                      const SizedBox(height: 4),
                      // Location
                      Row(
                        children: [
                          const Icon(Icons.location_on, size: 14, color: Colors.grey),
                          const SizedBox(width: 4),
                          Text(technician.location, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            
            const Divider(height: 20),

            // --- Bottom Section: Rating and CTA ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Rating Stars and Count
                Row(
                  children: [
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
                    Text(
                      technician.rating.toStringAsFixed(1),
                      style: const TextStyle(fontSize: 14),
                    ),
                  ],
                ),
                
                // "View Profile" button
                OutlinedButton(
                  onPressed: onViewProfile,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: primaryBlue,
                    side: const BorderSide(color: primaryBlue),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  ),
                  child: const Text('View Profile'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}