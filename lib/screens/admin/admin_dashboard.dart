// lib/screens/admin/admin_dashboard.dart
import 'package:flutter/material.dart';
import '../../data/mock_data.dart';
import '../../theme.dart';
import '../../models/technician_model.dart';
import '../technician_list_screen.dart'; // Ensure Technician model is imported

// --- Mock Data for Clients (Since it's not in mock_data.dart yet) ---
final List<String> mockClients = [
  'Alice Wonderland',
  'Bob The Builder',
  'Charlie Chaplin',
  'Diana Prince',
];
// Note: mockTechnicians is imported directly from mock_data.dart now.

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Admin Dashboard'),
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Color(0x99FFFFFF),
            indicatorColor: secondaryGreen,
            tabs: [
              Tab(text: 'Technicians', icon: Icon(Icons.handyman_outlined)),
              Tab(text: 'Clients', icon: Icon(Icons.group_outlined)),
              Tab(text: 'Categories', icon: Icon(Icons.settings)),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Technician tab now uses the actual mockTechnicians list (List<Technician>)
            _AdminTechnicianListScreen(data: mockTechnicians),
            
            // Client tab uses the simple mockClients list (List<String>)
            _AdminClientListScreen(data: mockClients),
            
            // Category management screen
            const _CategoryManagementScreen(),
          ],
        ),
      ),
    );
  }
}


// -----------------------------------------------------------------------------
// 1. TECHNICIAN LIST SCREEN (Handles Technician Model)
// -----------------------------------------------------------------------------
class _AdminTechnicianListScreen extends StatelessWidget {
  final List<Technician> data;
  const _AdminTechnicianListScreen({required this.data});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: data.length,
      itemBuilder: (context, index) {
        final technician = data[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: primaryBlue.withOpacity(0.1),
              child: Text(technician.name[0].toUpperCase(), style: const TextStyle(color: primaryBlue, fontWeight: FontWeight.bold)),
            ),
            title: Text(technician.name, style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text(technician.category), // Displaying the category
            trailing: IconButton(
              icon: const Icon(Icons.visibility),
              onPressed: () {
                // Mock navigation to profile or verification screen
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Viewing details for ${technician.name}')));
              },
            ),
          ),
        );
      },
    );
  }
}

// -----------------------------------------------------------------------------
// 2. CLIENT LIST SCREEN (Handles simple String List)
// -----------------------------------------------------------------------------
class _AdminClientListScreen extends StatelessWidget {
  final List<String> data;
  const _AdminClientListScreen({required this.data});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: data.length,
      itemBuilder: (context, index) {
        final clientName = data[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: ListTile(
            leading: const CircleAvatar(child: Icon(Icons.person)),
            title: Text(clientName, style: const TextStyle(fontWeight: FontWeight.w600)),
            trailing: IconButton(
              icon: const Icon(Icons.visibility),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Viewing details for $clientName')));
              },
            ),
          ),
        );
      },
    );
  }
}

// -----------------------------------------------------------------------------
// 3. CATEGORY MANAGEMENT SCREEN (Fixed Type Error)
// -----------------------------------------------------------------------------
class _CategoryManagementScreen extends StatelessWidget {
  const _CategoryManagementScreen();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Manage Categories (UI Only)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: primaryBlue)),
          const Divider(),
          ElevatedButton.icon(
            icon: const Icon(Icons.add),
            label: const Text('Add New Category'),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Add Category Form Opens (UI Only)')));
            },
            style: ElevatedButton.styleFrom(backgroundColor: secondaryGreen),
          ),
          const SizedBox(height: 20),
          
          // FIX APPLIED: Accessing category.title property
          ...mockCategories.map((category) => Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  // FIX: Changed Text(category) to Text(category.title)
                  title: Text(category.title, style: const TextStyle(fontWeight: FontWeight.w500)), 
                  // ignore: unnecessary_type_check
                  leading: Icon(category.icon is IconData ? category.icon : Icons.category), // Use icon if available
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: primaryBlue),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Editing ${category.title}')));
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Deleting ${category.title} (UI Only)')));
                        },
                      ),
                    ],
                  ),
                ),
              )).toList(), // Added .toList() to ensure the list is built correctly
        ],
      ),
    );
  }
}