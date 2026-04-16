import 'package:flutter/material.dart'; // THIS LINE WAS MISSING

class CareersScreen extends StatelessWidget {
  const CareersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Careers")),
      body: const Center(child: Text("Careers Page Content")),
    );
  }
}