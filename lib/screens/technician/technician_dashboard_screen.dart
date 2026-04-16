// lib/screens/technician/technician_dashboard_screen.dart
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../theme.dart';
import '../client/client_dashboard_screen.dart' hide primaryBlue, secondaryGreen;
// Adjust path if necessary

class TechnicianDashboardScreen extends StatelessWidget {
  const TechnicianDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Technician Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Notifications screen')));
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Welcome and Profile Summary
            const _WelcomeHeader(),
            const SizedBox(height: 20),

            // 2. Key Metrics (Earnings, Jobs)
            const _KeyMetricsSection(),
            const SizedBox(height: 30),

            // 3. New Job Requests Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Available Job Requests',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: primaryBlue),
                ),
                TextButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('View All Requests')));
                  },
                  child: Text('View All', style: TextStyle(color: secondaryGreen)),
                ),
              ],
            ),
            const Divider(),
            const SizedBox(height: 10),

            // 4. Job Requests List (Mock Data)
            const _JobRequestsList(),
          ],
        ),
      ),
      // Optional: Bottom Navigation Bar for quick access (Jobs, Profile, Settings)
      bottomNavigationBar: _TechnicianBottomNavBar(),
    );
  }
}

// ----------------------------------------------------------------------
// 1. WELCOME HEADER WIDGET
// ----------------------------------------------------------------------

class _WelcomeHeader extends StatelessWidget {
  const _WelcomeHeader();

  @override
  Widget build(BuildContext context) {
    // Mock Technician data
    const String technicianName = "John Doe";
    const String category = "Electrician";
    
    // ignore: prefer_const_constructors
    return Row(
      // ignore: prefer_const_literals_to_create_immutables
      children: [
        const CircleAvatar(
          radius: 30,
          backgroundColor: primaryGreen,
          child: Icon(Icons.person, color: Colors.white, size: 30),
        ),
        const SizedBox(width: 15),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          // ignore: prefer_const_literals_to_create_immutables
          children: [
            // ignore: prefer_const_constructors
            Text('Welcome back, $technicianName!', 
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            // ignore: prefer_const_constructors
            Text('Specialist: $category', 
              style: const TextStyle(fontSize: 16, color: Colors.grey)),
            // ignore: prefer_const_constructors
            Row(
              // ignore: prefer_const_literals_to_create_immutables
              children: [
                const Icon(Icons.star, color: Colors.amber, size: 18),
                const Text('4.8 (120 reviews)', style: TextStyle(color: Colors.black87)),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

// ----------------------------------------------------------------------
// 2. KEY METRICS WIDGET
// ----------------------------------------------------------------------

class _KeyMetricsSection extends StatelessWidget {
  const _KeyMetricsSection();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: const [
        _MetricCard(
          icon: FontAwesomeIcons.dollarSign,
          label: 'Total Earnings',
          value: 'Tsh 850,000',
          color: secondaryGreen,
        ),
        _MetricCard(
          icon: FontAwesomeIcons.toolbox,
          label: 'Jobs Completed',
          value: '45',
          color: primaryBlue,
        ),
        _MetricCard(
          icon: Icons.pending_actions,
          label: 'Active Jobs',
          value: '3',
          color: primaryOrange,
        ),
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _MetricCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        color: color.withOpacity(0.05),
        elevation: 1,
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FaIcon(icon, size: 24, color: color),
              const SizedBox(height: 8),
              Text(
                value,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: const TextStyle(fontSize: 12, color: Colors.black87),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ----------------------------------------------------------------------
// 3. JOB REQUESTS LIST WIDGET
// ----------------------------------------------------------------------

class _JobRequestsList extends StatelessWidget {
  const _JobRequestsList();

  // Mock list of job requests
  final List<Map<String, String>> mockRequests = const [
    {
      'title': 'Install New Light Fixture',
      'location': 'Kariakoo, Dar es Salaam',
      'time': '3 hours ago',
    },
    {
      'title': 'Faulty Water Heater Repair',
      'location': 'Arusha CBD',
      'time': 'Yesterday',
    },
    {
      'title': 'Data Cable Installation (Office)',
      'location': 'Mwanza Industrial Area',
      'time': '2 days ago',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: mockRequests.map((request) {
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: const Icon(Icons.build_circle_outlined, color: primaryGreen, size: 30),
            title: Text(request['title']!, style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 2),
                Row(
                  children: [
                    const Icon(Icons.location_on, size: 14, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(request['location']!, style: const TextStyle(fontSize: 13, color: Colors.black87)),
                  ],
                ),
                const SizedBox(height: 4),
                Text('Posted: ${request['time']!}', style: const TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
            trailing: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Viewing job: ${request['title']}')));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryOrange,
                padding: const EdgeInsets.symmetric(horizontal: 10),
              ),
              child: const Text('View', style: TextStyle(color: Colors.white)),
            ),
          ),
        );
      }).toList(),
    );
  }
}

// ----------------------------------------------------------------------
// 4. BOTTOM NAVIGATION BAR WIDGET
// ----------------------------------------------------------------------

class _TechnicianBottomNavBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Placeholder for current index. In a real app, this would use a StateFulWidget or Provider.
    const int currentIndex = 0; 

    return BottomNavigationBar(
      currentIndex: currentIndex,
      selectedItemColor: primaryGreen,
      unselectedItemColor: Colors.grey,
      showUnselectedLabels: true,
      onTap: (index) {
        // Placeholder for navigation logic
        String destination = '';
        if (index == 0) destination = 'Dashboard';
        if (index == 1) destination = 'Active Jobs';
        if (index == 2) destination = 'Profile/Reviews';
        
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Navigating to $destination')));
      },
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.dashboard),
          label: 'Dashboard',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.work),
          label: 'My Jobs',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.account_circle),
          label: 'Profile',
        ),
      ],
    );
  }
}