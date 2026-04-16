import 'package:flutter/material.dart'; // THIS LINE WAS MISSING

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("About FundiConnect")),
      body: const Center(child: Text("About Us Page Content")),
    );
  }
}