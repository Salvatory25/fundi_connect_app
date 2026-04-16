import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../data/mock_data.dart';
import '../../theme.dart';
import '../../widgets/custom_footer.dart';
import '../../widgets/top_mega_menu.dart';

// Ensure these match your theme.dart or stay as fallbacks
const Color primaryGreen = Color(0xFF2E7D32);
const Color primaryOrange = Color(0xFFFFA726);
const Color primaryBlue = Color(0xFF0D47A1);
const Color backgroundLight = Color(0xFFF5F5F5);
const Color secondaryGreen = Color(0xFF66BB6A);

class ClientDashboardScreen extends StatelessWidget {
  const ClientDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.handyman_outlined, color: primaryGreen, size: 28),
            const SizedBox(width: 8),
            Text(
              'FundiConnect',
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    fontWeight: FontWeight.bold,
                    color: primaryBlue,
                  ),
            ),
          ],
        ),
        actions: [
          if (!isMobile) const TopMegaMenu() else IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Mobile Menu Opened')),
              );
            },
          ),
          const SizedBox(width: 10),
        ],
        backgroundColor: Colors.white,
        elevation: 1,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: const [
            _TopSearchHeader(), // Now includes Autocomplete logic
            _ServicesSection(),
            _TechnicianBanner(),
            CustomFooter(),
          ],
        ),
      ),
    );
  }
}

// ----------------------------------------------------------------------
// 1. TOP SEARCH HEADER WITH REGION & SERVICE RECOMMENDATIONS
// ----------------------------------------------------------------------
class _TopSearchHeader extends StatefulWidget {
  const _TopSearchHeader();

  @override
  State<_TopSearchHeader> createState() => _TopSearchHeaderState();
}

class _TopSearchHeaderState extends State<_TopSearchHeader> {
  // Recommendation Data
  final List<String> tanzaniaRegions = [
    'Arusha', 'Dar es Salaam', 'Dodoma', 'Geita', 'Iringa', 'Kagera', 'Katavi',
    'Kigoma', 'Kilimanjaro', 'Lindi', 'Manyara', 'Mara', 'Mbeya', 'Morogoro',
    'Mtwara', 'Mwanza', 'Njombe', 'Pwani', 'Rukwa', 'Ruvuma', 'Shinyanga',
    'Simiyu', 'Singida', 'Songwe', 'Tabora', 'Tanga', 'Zanzibar'
  ];

  final List<String> availableServices = [
    'Electrician', 'Plumber', 'ICT Support', 'Carpenter', 'Mason', 'Welder',
    'AC Repair', 'Painter', 'Mechanic', 'Satellite Installer'
  ];

  String selectedService = "";
  String selectedRegion = "";

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(color: backgroundLight),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTrustBanner(),
          const SizedBox(height: 15),
          const Text(
            'Find Skilled Technicians Near You, Instantly',
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: primaryBlue, height: 1.2),
          ),
          const SizedBox(height: 10),
          const Text(
            'Connect with verified experts across Tanzania.',
            style: TextStyle(fontSize: 16, color: Colors.black54),
          ),
          const SizedBox(height: 20),

          // --- SEARCH FORM ---
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 5))],
            ),
            child: Column(
              children: [
                _buildAutocompleteField(
                  hint: "What service do you need?",
                  icon: Icons.search,
                  options: availableServices,
                  onSelected: (val) => selectedService = val,
                ),
                const Divider(height: 1, color: backgroundLight),
                _buildAutocompleteField(
                  hint: "Location (Region)",
                  icon: Icons.location_on_outlined,
                  options: tanzaniaRegions,
                  onSelected: (val) => selectedRegion = val,
                ),
                const SizedBox(height: 10),
                _buildSearchButton(),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _buildPopularChips(),
        ],
      ),
    );
  }

  Widget _buildTrustBanner() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.amber, width: 0.5),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.star, color: Colors.amber, size: 16),
          SizedBox(width: 5),
          Text('Trusted by 10,000+ Tanzanians', style: TextStyle(fontSize: 12, color: Colors.black54)),
        ],
      ),
    );
  }

  Widget _buildAutocompleteField({
    required String hint,
    required IconData icon,
    required List<String> options,
    required Function(String) onSelected,
  }) {
    return Autocomplete<String>(
      optionsBuilder: (TextEditingValue textEditingValue) {
        if (textEditingValue.text.isEmpty) return const Iterable<String>.empty();
        return options.where((option) => option.toLowerCase().contains(textEditingValue.text.toLowerCase()));
      },
      onSelected: onSelected,
      fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
        return TextField(
          controller: controller,
          focusNode: focusNode,
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: primaryGreen),
            hintText: hint,
            border: InputBorder.none,
          ),
        );
      },
    );
  }

  Widget _buildSearchButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          if (selectedService.isEmpty || selectedRegion.isEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Please select both service and region')),
            );
          } else {
            Navigator.pushNamed(context, '/service/${selectedService.toLowerCase()}');
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryGreen,
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: const Text('Search', style: TextStyle(fontSize: 18, color: Colors.white)),
      ),
    );
  }

  Widget _buildPopularChips() {
    return Wrap(
      spacing: 8.0,
      runSpacing: 4.0,
      children: [
        const Text('Popular:', style: TextStyle(fontWeight: FontWeight.w500)),
        ...['Electrician', 'Plumber', 'ICT Support'].map((chip) => ActionChip(
          label: Text(chip, style: const TextStyle(fontSize: 12)),
          onPressed: () => setState(() => selectedService = chip),
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
        )),
      ],
    );
  }
}

// ----------------------------------------------------------------------
// 2. SERVICES SECTION
// ----------------------------------------------------------------------
class _ServicesSection extends StatelessWidget {
  const _ServicesSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: secondaryGreen.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text('Our Services', style: TextStyle(fontSize: 12, color: secondaryGreen)),
          ),
          const SizedBox(height: 10),
          const Text(
            'All Technical Services, One Platform',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: primaryBlue),
          ),
          const SizedBox(height: 20),
          ...mockCategories.map((category) => Card(
            margin: const EdgeInsets.only(bottom: 15),
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            child: ListTile(
              leading: FaIcon(category.icon, color: primaryGreen),
              title: Text(category.title, style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text('Verified ${category.title} specialists.'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () => Navigator.pushNamed(context, '/service/${category.title.toLowerCase()}'),
            ),
          )).toList(),
        ],
      ),
    );
  }
}

// ----------------------------------------------------------------------
// 3. TECHNICIAN BANNER
// ----------------------------------------------------------------------
class _TechnicianBanner extends StatelessWidget {
  const _TechnicianBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: primaryBlue,
      padding: const EdgeInsets.all(25.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Are You a Technician?',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 10),
          const Text(
            'Join Tanzania\'s fastest-growing platform for professionals.',
            style: TextStyle(fontSize: 16, color: Colors.white70),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pushNamed('/register'),
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryOrange,
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: const Text('Register as Technician', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}