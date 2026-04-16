// lib/screens/client/service_request_screen.dart
import 'package:flutter/material.dart';
import '../../theme.dart';
import '../../data/mock_data.dart';
import '../technician_list_screen.dart'; // Used for populating the service category dropdown

class ServiceRequestScreen extends StatefulWidget {
  final String? technicianName;
  const ServiceRequestScreen({super.key, this.technicianName});

  @override
  State<ServiceRequestScreen> createState() => _ServiceRequestScreenState();
}

class _ServiceRequestScreenState extends State<ServiceRequestScreen> {
  // Controllers and State for Form Fields
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _timeController = TextEditingController();
  String? _selectedCategory;

  @override
  void initState() {
    super.initState();
    // Pre-select the category if the request came from a specific technician's profile
    if (widget.technicianName != null) {
      // Try to find a matching technician safely; mockTechnicians might be a list of strings
      dynamic technician;
      try {
        technician = mockTechnicians.firstWhere((t) {
          try {
            // If t is a String, compare directly; otherwise try to access a `name` property.
            if (t is String) return t == widget.technicianName;
            return (t as dynamic).name == widget.technicianName;
          } catch (_) {
            return false;
          }
        });
      } catch (_) {
        technician = null;
      }

      if (technician != null) {
        try {
          _selectedCategory = (technician as dynamic).category as String?;
        } catch (_) {
          // If technician doesn't have a category (e.g. it's a String), leave selection null.
          _selectedCategory = null;
        }
      }
    }
  }

  @override
  void dispose() {
    _dateController.dispose();
    _timeController.dispose();
    super.dispose();
  }

  // Helper function to show Date Picker
  Future<void> _selectDate(BuildContext context) async {
    FocusScope.of(context).requestFocus(FocusNode()); // Hide keyboard
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 90)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: primaryBlue, // Header background color
              onPrimary: Colors.white, // Header text color
              onSurface: textColor, // Body text color
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(foregroundColor: primaryBlue),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _dateController.text = '${picked.day}/${picked.month}/${picked.year}';
      });
    }
  }

  // Helper function to show Time Picker
  Future<void> _selectTime(BuildContext context) async {
    FocusScope.of(context).requestFocus(FocusNode()); // Hide keyboard
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: primaryBlue,
              onPrimary: Colors.white,
              onSurface: textColor,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(foregroundColor: primaryBlue),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _timeController.text = picked.format(context);
      });
    }
  }

  void _submitRequest(BuildContext context) {
    // UI only: Mock submission and confirmation
    if (_selectedCategory == null || _dateController.text.isEmpty || _timeController.text.isEmpty) {
       ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: const Text('Please fill all required fields.'), backgroundColor: Theme.of(context).colorScheme.error),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Service Request Submitted Successfully! Awaiting technician confirmation.'), backgroundColor: secondaryGreen),
    );
    // Navigate back to the home screen or profile screen
    Navigator.popUntil(context, ModalRoute.withName('/home'));
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Request Service${widget.technicianName != null ? ' from ${widget.technicianName!}' : ''}'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(
              'Tell us about your service need',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold, color: primaryBlue),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),

            // 1. Service Category
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: 'Service Category', prefixIcon: Icon(Icons.category)),
              value: _selectedCategory,
              items: mockCategories
                  .map((c) => DropdownMenuItem(value: c.title, child: Text(c.title)))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _selectedCategory = value;
                });
              },
            ),
            const SizedBox(height: 20),

            // 2. Problem Description
            TextFormField(
              decoration: const InputDecoration(labelText: 'Problem Description (Be specific)', prefixIcon: Icon(Icons.description)),
              maxLines: 5,
              keyboardType: TextInputType.multiline,
            ),
            const SizedBox(height: 20),

            // 3. Location
            TextFormField(
              decoration: const InputDecoration(labelText: 'Your Location (Area, House No.)', prefixIcon: Icon(Icons.location_on)),
            ),
            const SizedBox(height: 20),

            // 4. Preferred Date
            TextFormField(
              controller: _dateController,
              decoration: const InputDecoration(labelText: 'Preferred Date', prefixIcon: Icon(Icons.calendar_today)),
              readOnly: true,
              onTap: () => _selectDate(context),
            ),
            const SizedBox(height: 20),
            
            // 5. Preferred Time
            TextFormField(
              controller: _timeController,
              decoration: const InputDecoration(labelText: 'Preferred Time', prefixIcon: Icon(Icons.access_time)),
              readOnly: true,
              onTap: () => _selectTime(context),
            ),
            const SizedBox(height: 40),

            // 6. Submit Button
            ElevatedButton.icon(
              icon: const Icon(Icons.send),
              label: const Text('Submit Service Request'),
              onPressed: () => _submitRequest(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: secondaryGreen,
                minimumSize: const Size(double.infinity, 55),
              ),
            ),
          ],
        ),
      ),
    );
  }
}