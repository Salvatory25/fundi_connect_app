import 'package:flutter/material.dart'; // THIS LINE WAS MISSING

class StoriesScreen extends StatelessWidget {
  const StoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Success Stories")),
      body: const Center(child: Text("Success Stories Content")),
    );
  }
}