// lib/widgets/top_mega_menu.dart
import 'package:flutter/material.dart';

// Assuming primaryGreen is defined in theme.dart
// Fallback if theme.dart colors are not imported/defined:
const Color primaryGreen = Color(0xFF2E7D32); 

class TopMegaMenu extends StatelessWidget {
  const TopMegaMenu({super.key});

  @override
  Widget build(BuildContext context) {
    // List of menu items to display
    const List<String> menuItems = [
      'About Us',
      'How It Works',
      'Become a Technician',
      'Careers',
      'Contact Us',
    ];

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // -----------------------------------------------------------
        // 1. MEGA MENU LINKS
        // -----------------------------------------------------------
        ...menuItems.map((item) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: InkWell(
              onTap: () {
                // Placeholder: In a real app, this navigates using Navigator.of(context).pushNamed(...)
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Navigating to $item')));
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Text(
                  item,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        color: Colors.black87,
                        fontWeight: FontWeight.w500,
                      ),
                ),
              ),
            ),
          );
        }).toList(),
        
        const SizedBox(width: 20),

        // -----------------------------------------------------------
        // 2. LANGUAGE SWITCHER (Dropdown)
        // -----------------------------------------------------------
        Container(
          height: 35, // Match the height of the navigation links
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(5.0),
          ),
          child: DropdownButton<String>(
            value: 'EN', // Current selected language (English)
            icon: const Icon(Icons.arrow_drop_down, color: primaryGreen),
            underline: Container(), // Hides the default underline
            style: const TextStyle(color: Colors.black87),
            onChanged: (String? newValue) {
              if (newValue != null) {
                // In a real application, you would call your localization manager here:
                // LocalizationService.changeLanguage(newValue);
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Switching language to: $newValue')));
              }
            },
            items: <String>['EN', 'SW'] // English (EN) and Swahili (SW)
                .map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(
                  value,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}