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
  final List<String> _descriptions = [
    'Family',
    'Individual',
    'Student',
    'Gen-Z',
    'Working Professional',
    'Health Conscious',
  ];

  final List<String> _goals = [
    'Order food',
    'Foodlify AI',
    'Grocery Shopping',
    'Get medicine',
    'Look up new vendors',
    'Order food for a friend',
    'Discounts'
  ];

  final Set<String> _selectedDescriptions = {};
  final Set<String> _selectedGoals = {};

  Widget _buildChip(String label, bool selected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Chip(
        label: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                color: selected ? Colors.white : blackColor,
                fontFamily: kFontFamily,
              ),
            ),
            if (selected)
              const Padding(
                padding: EdgeInsets.only(left: 4.0),
                child: Icon(Icons.close, size: 16, color: Colors.white),
              ),
          ],
        ),
        backgroundColor: selected ? blackColor : Colors.white,
        shape: StadiumBorder(
          side: BorderSide(color: selected ? blackColor : Colors.grey.shade300),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      ),
    );
  }

  Widget _buildChipSection(String title, List<String> items, Set<String> selectedSet) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: const TextStyle(
              fontFamily: kFontFamily,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            )),
        const SizedBox(height: 10),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: items.map((item) {
            final selected = selectedSet.contains(item);
            return _buildChip(item, selected, () {
              setState(() {
                if (selected) {
                  selectedSet.remove(item);
                } else {
                  selectedSet.add(item);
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
        title: const Text('Personalize your experience',
            style: TextStyle(
              fontFamily: kFontFamily,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            )),
        leading: const BackButton(color: Colors.black),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildChipSection('What best describes you?', _descriptions, _selectedDescriptions),
            const SizedBox(height: 30),
            _buildChipSection('What will you be using Foodlify for?', _goals, _selectedGoals),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                // Next step
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SetLocationScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                minimumSize: const Size.fromHeight(48),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              child: const Text(
                'Continue',
                style: TextStyle(color: Colors.white, fontFamily: kFontFamily),
              ),
            ),
          ],
        ),
      ),
    );
  }
}