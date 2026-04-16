// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import '../theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fundi Connect'),
        automaticallyImplyLeading: false, // No back button on home
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // 1. Clean Hero Section
            _buildHeroSection(context),
            const SizedBox(height: 30),

            // 2. Call-to-action Buttons
            _buildCTAs(context),
            const SizedBox(height: 40),

            // 3. How the App Works (3 Steps)
            Text(
              'How Fundi Connect Works',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: primaryBlue),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            _buildStep(1, 'Find a Fundi', 'Search by category, location, or skill and find the perfect technician.'),
            _buildStep(2, 'Request Service', 'View their profile, check ratings, and request service with a detailed form.'),
            _buildStep(3, 'Get it Done', 'The technician accepts the request and completes the job. Pay and leave a review!'),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroSection(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Text(
              'Your Connection to Skilled Technicians.',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            const Text(
              'Find certified experts for electrical, plumbing, ICT, and more, right in your city.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCTAs(BuildContext context) {
    return Column(
      children: [
        ElevatedButton(
          onPressed: () => Navigator.pushNamed(context, '/categories'),
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(double.infinity, 50),
            backgroundColor: primaryBlue,
          ),
          child: const Text('Find a Technician', style: TextStyle(fontSize: 18)),
        ),
        const SizedBox(height: 15),
        OutlinedButton(
          onPressed: () => Navigator.pushNamed(context, '/register', arguments: 'technician'),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(double.infinity, 50),
            side: const BorderSide(color: secondaryGreen),
            foregroundColor: secondaryGreen,
          ),
          child: const Text('Become a Technician', style: TextStyle(fontSize: 18)),
        ),
      ],
    );
  }

  Widget _buildStep(int number, String title, String description) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: secondaryGreen,
            child: Text('$number', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 4),
                Text(description, style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}