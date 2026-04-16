import 'package:flutter/material.dart'; // THIS LINE WAS MISSING

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Contact Us")),
      body: const Center(child: Text("Contact Us Page Content")),
    );
  }
}