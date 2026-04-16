// lib/screens/auth/registration_screen.dart
import 'package:flutter/material.dart';
import '../../theme.dart';
import '../../data/mock_data.dart'; // Used for fetching technician categories

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  // State variable to toggle between client and technician registration
  String _userRole = 'Client'; // Default role

  // Form controllers (used for input, though validation/submission is mock)
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _bioController = TextEditingController();
  
  String? _selectedRegion;
  String? _selectedCategory;

  @override
  void dispose() {
    // Dispose controllers to free up memory
    _fullNameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _cityController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  // --- UI Build Methods ---

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registration'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(
              'Join Fundi Connect',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold, color: primaryBlue),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            // Role Switcher (Client vs Technician)
            _buildRoleSwitcher(),
            const SizedBox(height: 30),

            // Common Registration Fields
            _buildCommonFields(),
            
            // Conditional Technician Fields
            if (_userRole == 'Technician') _buildTechnicianFields(),

            const SizedBox(height: 30),
            
            // Register Button
            ElevatedButton(
              onPressed: () => _handleRegistration(context),
              child: Text('Register as $_userRole'),
            ),
            const SizedBox(height: 15),
            
            // Link back to Login
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Already have an account? Login', style: TextStyle(color: secondaryGreen)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRoleSwitcher() {
    return SegmentedButton<String>(
      segments: const [
        ButtonSegment(value: 'Client', label: Text('Client')),
        ButtonSegment(value: 'Technician', label: Text('Technician')),
      ],
      selected: <String>{_userRole},
      onSelectionChanged: (Set<String> newSelection) {
        setState(() {
          _userRole = newSelection.first;
        });
      },
      style: SegmentedButton.styleFrom(
        selectedBackgroundColor: primaryBlue.withOpacity(0.1),
        selectedForegroundColor: primaryBlue,
        side: const BorderSide(color: primaryBlue),
      ),
    );
  }

  Widget _buildCommonFields() {
    return Column(
      children: [
        TextFormField(
          controller: _fullNameController,
          decoration: const InputDecoration(labelText: 'Full Name', prefixIcon: Icon(Icons.badge_outlined)),
        ),
        const SizedBox(height: 20),
        TextFormField(
          controller: _phoneController,
          decoration: const InputDecoration(labelText: 'Phone Number', prefixIcon: Icon(Icons.phone)),
          keyboardType: TextInputType.phone,
        ),
        const SizedBox(height: 20),
        TextFormField(
          controller: _emailController,
          decoration: const InputDecoration(labelText: 'Email Address', prefixIcon: Icon(Icons.email_outlined)),
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 20),
        TextFormField(
          controller: _passwordController,
          decoration: const InputDecoration(labelText: 'Password', prefixIcon: Icon(Icons.lock_outline)),
          obscureText: true,
        ),
        const SizedBox(height: 20),
        TextFormField(
          controller: _confirmPasswordController,
          decoration: const InputDecoration(labelText: 'Confirm Password', prefixIcon: Icon(Icons.lock_reset)),
          obscureText: true,
        ),
      ],
    );
  }

  Widget _buildTechnicianFields() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 30),
        Text(
          'Technician Specific Details',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, color: textColor),
        ),
        const SizedBox(height: 20),
        
        // Location (Region & City)
        DropdownButtonFormField<String>(
          decoration: const InputDecoration(labelText: 'Location (Region)', prefixIcon: Icon(Icons.map_outlined)),
          value: _selectedRegion,
          items: ['Dar es Salaam', 'Arusha', 'Mwanza', 'Zanzibar','Tabora','Dodoma','Mbeya','Tanga','Kilimanjaro','Morogoro','Iringa','Singida','Mtwara','Lindi','Ruvuma','Kagera','Shinyanga','Geita','Manyara','Njombe','Simiyu','Katavi','Rukwa','Pwani','Kaskazini Unguja','Kusini Unguja','Mjini Magharibi','Kaskazini Pemba','Kusini Pemba','Unguja Mjini','Pemba Mjini','Mahonda','Chake Chake','Wete','Mkoani','Vitongoji','Michewenira','Salnero',]
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: (value) {
            setState(() {
              _selectedRegion = value;
            });
          },
        ),
        const SizedBox(height: 20),
        TextFormField(
          controller: _cityController,
          decoration: const InputDecoration(labelText: 'City/Area', prefixIcon: Icon(Icons.location_city)),
        ),
        const SizedBox(height: 20),
        
        // Technician Category
        DropdownButtonFormField<String>(
          decoration: const InputDecoration(labelText: 'Technician Category', prefixIcon: Icon(Icons.category_outlined)),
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
        
        // Short Bio / Skills Description
        TextFormField(
          controller: _bioController,
          decoration: const InputDecoration(labelText: 'Short Bio / Skills Description', prefixIcon: Icon(Icons.info_outline)),
          maxLines: 3,
        ),
      ],
    );
  }

  // --- Mock Logic ---
  void _handleRegistration(BuildContext context) {
    // --- UI ONLY: MOCK DATA VALIDATION ---
    if (_fullNameController.text.isEmpty || 
        _emailController.text.isEmpty || 
        _passwordController.text.isEmpty || 
        _passwordController.text != _confirmPasswordController.text) 
    {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: const Text('Please fill all fields and ensure passwords match.'), backgroundColor: Theme.of(context).colorScheme.error),
      );
      return;
    }

    if (_userRole == 'Technician') {
      if (_selectedRegion == null || _selectedCategory == null || _cityController.text.isEmpty || _bioController.text.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: const Text('Please fill all Technician specific fields.'), backgroundColor: Theme.of(context).colorScheme.error),
        );
        return;
      }
    }
    
    // --- Successful Mock Registration ---
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Registration for $_userRole Successful! Please log in.'), backgroundColor: secondaryGreen),
    );
    // Navigate back to the login screen
    Navigator.pop(context);
  }
}