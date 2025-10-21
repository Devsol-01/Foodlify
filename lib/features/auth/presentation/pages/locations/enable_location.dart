import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:foodlify/core/constants/colors.dart';
import 'package:foodlify/core/constants/foodlify_style.dart';

import '../../../../dashboard/presentation/pages/nav/home_bottom_nav_screen.dart';

class SetLocationScreen extends StatelessWidget {
  const SetLocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Location',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            fontFamily: kFontFamily,
          ),
        ),
        leading: const BackButton(color: Colors.black),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            const SizedBox(height: 40),
            const Text(
              'Input your delivery address. This can be changed anytime.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: kFontFamily,
                fontSize: 15,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 40),
            SvgPicture.asset(
              'assets/svgs/map.svg',
              height: 180,
            ), // Replace with your actual asset
            const SizedBox(height: 40),
            OutlinedButton(
              onPressed: () {
                // Enable location logic
              },
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: primaryColor),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 14,
                ),
              ),
              child: const Text(
                'Enable location',
                style: TextStyle(
                  fontFamily: kFontFamily,
                  color: primaryColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () {
                // Navigate to manual search screen

                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const HomeShell()),
                );
              },
              child: const Text(
                'Search location manually',
                style: TextStyle(
                  fontFamily: kFontFamily,
                  color: primaryColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
