import 'package:flutter/material.dart';
import 'package:foodlify/core/constants/colors.dart';
import 'package:foodlify/core/constants/foodlify_style.dart';
import 'package:foodlify/features/auth/presentation/pages/locations/enable_location.dart';

class PersonalizedScreen extends StatefulWidget {
  const PersonalizedScreen({super.key});

  @override
  State<PersonalizedScreen> createState() => _PersonalizedScreenState();
}

class _PersonalizedScreenState extends State<PersonalizedScreen> {
  final List<String> _descriptions = const [
    'Family',
    'Individual',
    'Student',
    'Gen-Z',
    'Working Professional',
    'Health Conscious',
  ];

  final List<String> _goals = const [
    'Order food',
    'Foodlify AI',
    'Grocery Shopping',
    'Get medicine',
    'Look up new vendors',
    'Order food for a friend',
    'Bulk',
  ];

  final Set<String> _selectedDescriptions = {};
  final Set<String> _selectedGoals = {};

  Widget _chip(String label, bool selected, VoidCallback onTap) {
    return InkWell(
      borderRadius: BorderRadius.circular(32),
      onTap: onTap,
      child: Chip(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        label: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                fontFamily: kFontFamily,
                color: selected ? Colors.white : blackColor,
                fontWeight: FontWeight.w500,
              ),
            ),
            if (selected) ...[
              const SizedBox(width: 6),
              const Icon(Icons.close, size: 16, color: Colors.white),
            ],
          ],
        ),
        backgroundColor: selected ? blackColor : Colors.white,
        shape: StadiumBorder(
          side: BorderSide(
            color: selected ? blackColor : Colors.grey.shade300,
            width: 1,
          ),
        ),
      ),
    );
  }

  Widget _chipSection(String title, List<String> items, Set<String> selected) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontFamily: kFontFamily,
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: blackColor,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: items.map((item) {
            final isSelected = selected.contains(item);
            return _chip(item, isSelected, () {
              setState(() {
                if (isSelected) {
                  selected.remove(item);
                } else {
                  selected.add(item);
                }
              });
            });
          }).toList(),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Personalize your experience',
          style: TextStyle(
            fontFamily: kFontFamily,
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: blackColor,
          ),
        ),
        // leading: const BackButton(color: blackColor),
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        elevation: 0,
        // centerTitle: false,
      ),

      // Main scrollable content with safe insets
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _chipSection(
                'What best describes you?',
                _descriptions,
                _selectedDescriptions,
              ),
              const SizedBox(height: 28),
              _chipSection(
                'What will you be using Foodlify for?',
                _goals,
                _selectedGoals,
              ),

              // Extra space so the last chips don't hide behind bottom bar when scrolling
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),

      // Fixed bottom CTA with breathing room above the home indicator
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(16, 8, 16, 40),
        child: SizedBox(
          height: 56,
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SetLocationScreen()),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              elevation: 0,
              textStyle: const TextStyle(
                fontFamily: kFontFamily,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            child: const Text(
              'Continue',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}
