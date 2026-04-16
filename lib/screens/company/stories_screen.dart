// TODO Implement this library.import 'package:flutter/material.dart';

class StoriesScreen extends StatelessWidget {
  const StoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Success Stories")),
      body: const Center(
        child: Text("Read how FundiConnect is changing lives in Tanzania."),
      ),
    );
  }
}