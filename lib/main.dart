// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Providers
import './providers/auth_provider.dart'; 

// Company Screen Imports (Relative paths are often more stable)
import './screens/company/about_us_screen.dart';
import './screens/company/contact_us_screen.dart';
import './screens/company/careers_screen.dart';
import './screens/company/stories_screen.dart';

// Main Screen Imports
import './screens/splash_screen.dart';
import './screens/auth/login_screen.dart';
import './screens/auth/registration_screen.dart';
import './screens/client/client_dashboard_screen.dart'; 
import './screens/admin/admin_dashboard.dart';
import './screens/technician/technician_dashboard_screen.dart';
import './screens/categories_screen.dart';
import './screens/services/service_detail_screen.dart';
import './theme.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()), 
      ],
      child: const FundiConnectApp(),
    ),
  );
}

class FundiConnectApp extends StatelessWidget {
  const FundiConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fundi Connect',
      theme: appTheme(),
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegistrationScreen(),
        '/home': (context) => const ClientDashboardScreen(),
        // Check if AdminDashboardScreen vs AdminDashboard in your file
        '/admin_dashboard': (context) => const AdminDashboard(), 
        '/technician_dashboard': (context) => const TechnicianDashboardScreen(), 
        '/categories': (context) => const CategoriesScreen(),
        
        // --- COMPANY ROUTES ---
        // ignore: prefer_const_constructors
        '/about_us': (context) => AboutUsScreen(),
        '/contact_us': (context) => const ContactUsScreen(),
        '/careers': (context) => CareersScreen(),
        '/stories': (context) => StoriesScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name != null && settings.name!.startsWith('/service/')) {
          final serviceName = settings.name!.replaceFirst('/service/', '');
          return MaterialPageRoute(
            builder: (context) => ServiceDetailScreen(serviceName: serviceName),
          );
        }
        return null; 
      },
    );
  }
}