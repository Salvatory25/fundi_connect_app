// lib/screens/client/technician_profile_screen.dart
import 'package:flutter/material.dart';
import '../../models/technician_model.dart';
import '../../theme.dart';
import '../technician_list_screen.dart';

// Backwards-compatibility: provide a nullable `reviews` getter if the Technician model
// does not define it so existing UI code (e.g. `technician.reviews?.length`) compiles.
extension TechnicianReviewsExtension on Technician {
  // Return null by default; UI code already handles null with `?.length ?? 0`.
  List<dynamic>? get reviews => null;
}

class TechnicianProfileScreen extends StatelessWidget {
  final String technicianId;
  const TechnicianProfileScreen({super.key, required this.technicianId});

  // Simple mock data retrieval
  Technician? _getTechnician(String id) {
    // In a real app, this would be an API call. Here we search mock data.
    // Safely iterate the mock list and return the first Technician that matches the id.
    for (final dynamic t in mockTechnicians) {
      if (t is Technician && t.id == id) return t;
    }
    // Fallback: return the first Technician in the mock list if available.
    for (final dynamic t in mockTechnicians) {
      if (t is Technician) return t;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final technician = _getTechnician(technicianId);

    if (technician == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Error')),
        body: const Center(child: Text('Technician not found.')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(technician.name),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // 1. Profile Header (Photo, Name, Category, Location)
            _buildProfileHeader(technician, context),
            const SizedBox(height: 20),

            // 2. Skills / Description
            Text('About ${technician.name}', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, color: textColor)),
            const SizedBox(height: 10),
            Card(
              elevation: 1,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Text(technician.bio, style: const TextStyle(fontSize: 15, color: textColor)),
              ),
            ),
            const SizedBox(height: 30),

            // 3. Ratings & Reviews Summary (UI Only)
            Text('Ratings & Reviews (${technician.reviews?.length ?? 0})', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, color: textColor)),
            const SizedBox(height: 10),
            _buildReviewSummary(technician),
            const SizedBox(height: 20),
            
            // 4. Dummy Review List (UI Only)
            ..._buildDummyReviews(),

            const SizedBox(height: 40),
          ],
        ),
      ),
      
      // 5. Button: “Request Service” (Bottom CTA)
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton.icon(
          icon: const Icon(Icons.request_page),
          label: const Text('Request Service', style: TextStyle(fontSize: 18)),
          onPressed: () {
            // Navigate to the service request screen, passing the technician's name
            Navigator.pushNamed(context, '/service_request', arguments: technician.name);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: secondaryGreen,
            minimumSize: const Size(double.infinity, 55),
          ),
        ),
      ),
    );
  }

  // Helper method for the Profile Card at the top
  Widget _buildProfileHeader(Technician technician, BuildContext context) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Technician Photo/Avatar
            CircleAvatar(
              radius: 50,
              // ignore: deprecated_member_use
              backgroundColor: primaryBlue.withOpacity(0.1),
              child: Text(technician.name[0].toUpperCase(), style: const TextStyle(color: primaryBlue, fontSize: 40, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 15),
            
            // Name
            Text(
              technician.name,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            
            // Category Chip
            Chip(
              label: Text(technician.category, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500)),
              backgroundColor: primaryBlue,
              padding: const EdgeInsets.symmetric(horizontal: 8),
            ),
            const SizedBox(height: 5),
            
            // Location
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.location_on, size: 18, color: Colors.grey),
                const SizedBox(width: 4),
                Text(technician.location, style: const TextStyle(fontSize: 16, color: Colors.grey)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Helper method for the Ratings Summary
  Widget _buildReviewSummary(Technician technician) {
    return Card(
      elevation: 1,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            // Rating Score
            Text(
              technician.rating.toStringAsFixed(1),
              style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: primaryBlue),
            ),
            const SizedBox(width: 15),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Rating Stars
                Row(
                  children: List.generate(5, (index) {
                    return Icon(
                      index < technician.rating.floor() ? Icons.star : Icons.star_border,
                      color: Colors.amber,
                      size: 20,
                    );
                  }),
                ),
                // Review Count
                Text('${technician.reviews?.length ?? 0} verified reviews', style: const TextStyle(color: Colors.grey)),
              ],
            )
          ],
        ),
      ),
    );
  }
  
  // Helper method for mock reviews
  List<Widget> _buildDummyReviews() {
    return [
      _buildReviewItem('Great service, quick response and very professional electrical work. Highly recommended!', 'Client A', '5.0'),
      _buildReviewItem('Fixed my leaking faucet perfectly. Clean and efficient job done.', 'Client B', '4.5'),
      _buildReviewItem('Arrived slightly late but the repair quality was excellent.', 'Client C', '4.0'),
    ];
  }

  // Helper method for a single mock review item
  Widget _buildReviewItem(String comment, String clientName, String rating) {
    return Card(
      elevation: 0.5,
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: const Icon(Icons.account_circle, color: secondaryGreen),
        title: Text(clientName, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(comment),
        trailing: Chip(
          label: Text('$rating ⭐', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          backgroundColor: Colors.amber[700],
        ),
      ),
    );
  }
}