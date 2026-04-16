import 'package:flutter/material.dart';
import '../../theme.dart';

class ServiceDetailScreen extends StatelessWidget {
  final String serviceName;
  // Use a proper constructor
  const ServiceDetailScreen({super.key, required this.serviceName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('$serviceName Services')),
      body: Center(
        child: Text('Verification for $serviceName fundis in Arusha.'),
      ),
    );
  }
}