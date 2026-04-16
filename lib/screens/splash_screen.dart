// lib/screens/splash_screen.dart
import 'package:flutter/material.dart';
import '../theme.dart'; // Import the theme to use primaryBlue and other colors

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Start the navigation process after the splash screen duration
    _navigateToNextScreen();
  }

  // Simulate loading time and navigate to the Login screen
  void _navigateToNextScreen() async {
    // Delay for 3 seconds to show the splash screen content
    await Future.delayed(const Duration(seconds: 3));
    
    // Check if the widget is still mounted before navigating
    if (mounted) {
      // Navigate to Login screen and replace the current route
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Use the primary brand color for the background
      backgroundColor: primaryBlue,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Fundi Connect Logo Placeholder (Clean and visible on blue background)
            Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: const Icon(
                Icons.handyman, // Icon representing a technician/skilled worker
                size: 80,
                color: primaryBlue,
              ),
            ),
            const SizedBox(height: 30),
            
            // App Title
            const Text(
              'Fundi Connect',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 10),
            
            // Tagline
            const Text(
              'Connecting Skills to Needs',
              style: TextStyle(
                fontSize: 16,
                color: Colors.white70,
              ),
            ),

            const SizedBox(height: 100),
            
            // Loading Indicator
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              strokeWidth: 3,
            ),
          ],
        ),
      ),
    );
  }
}