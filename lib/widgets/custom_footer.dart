// lib/widgets/custom_footer.dart
import 'package:flutter/material.dart';
import '../screens/client/client_dashboard_screen.dart';

class CustomFooter extends StatelessWidget {
  const CustomFooter({super.key});

  @override
  Widget build(BuildContext context) {
    // Detect screen width
    double screenWidth = MediaQuery.of(context).size.width;
    bool isMobile = screenWidth < 700;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 40, 
        vertical: 40
      ),
      color: const Color(0xFF1A1A1A), // Deep dark background
      child: Column(
        children: [
          // Using Wrap instead of Row allows stacking on mobile
          Wrap(
            spacing: 40, // Horizontal gap
            runSpacing: 40, // Vertical gap when wrapping
            alignment: WrapAlignment.start,
            children: [
              // 1. BRAND SECTION
              SizedBox(
                width: isMobile ? screenWidth : 300,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.handyman_outlined, color: primaryGreen, size: 30),
                        const SizedBox(width: 10),
                        Text(
                          'FundiConnect',
                          style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Connecting Tanzania\'s best technical talent with the people who need them most.',
                      style: TextStyle(color: Colors.white60, fontSize: 14),
                    ),
                  ],
                ),
              ),

              // 2. LINKS SECTIONS
              _FooterColumn(
                title: 'SERVICES',
                links: const ['Electrical', 'Plumbing', 'ICT Support', 'Carpentry'],
                width: isMobile ? screenWidth * 0.4 : 150,
              ),
              _FooterColumn(
                title: 'SUPPORT',
                links: const ['Help Center', 'Safety', 'Terms', 'Privacy'],
                width: isMobile ? screenWidth * 0.4 : 150,
              ),
              _FooterColumn(
                title: 'COMPANY',
                links: const ['About Us', 'Careers', 'Contact Us', 'Stories'],
                width: isMobile ? screenWidth * 0.4 : 150,
              ),

              // 3. CONTACT SECTION
              SizedBox(
                width: isMobile ? screenWidth : 250,
                // ignore: prefer_const_constructors
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'GET IN TOUCH',
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 1.2),
                    ),
                    SizedBox(height: 20),
                    _ContactItem(icon: Icons.email_outlined, text: 'salvatoryfilbert2@gmail.com'),
                    _ContactItem(icon: Icons.phone_android, text: '+255 627 274 168'),
                    _ContactItem(icon: Icons.location_on_outlined, text: 'ARUSHA, TANZANIA'),
                  ],
                ),
              ),
            ],
          ),
          const Divider(color: Colors.white10, height: 60),
          const Text(
            '© 2025 FundiConnect. All rights reserved.',
            style: TextStyle(color: Colors.white38, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _FooterColumn extends StatelessWidget {
  final String title;
  final List<String> links;
  final double width;
  const _FooterColumn({required this.title, required this.links, required this.width});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
          const SizedBox(height: 20),
          ...links.map((link) => _FooterLink(text: link)).toList(),
        ],
      ),
    );
  }
}

class _FooterLink extends StatefulWidget {
  final String text;
  const _FooterLink({required this.text});
  @override
  State<_FooterLink> createState() => _FooterLinkState();
}

class _FooterLinkState extends State<_FooterLink> {
  bool isHovered = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: InkWell(
        onTap: () {
          String route = '/${widget.text.toLowerCase().replaceAll(' ', '_')}';
          Navigator.pushNamed(context, route);
        },
        child: Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Text(
            widget.text,
            style: TextStyle(
              color: isHovered ? Colors.orange : Colors.white60,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }
}

class _ContactItem extends StatelessWidget {
  final IconData icon;
  final String text;
  const _ContactItem({required this.icon, required this.text});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: primaryGreen, size: 18),
          const SizedBox(width: 10),
          Flexible(
            child: Text(
              text,
              style: const TextStyle(color: Colors.white70, fontSize: 14),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}