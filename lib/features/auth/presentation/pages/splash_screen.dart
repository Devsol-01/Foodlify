import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/constants/foodlify_style.dart';
import 'getstarted/get_started_page.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;
  Timer? _autoScrollTimer;

  final List<Map<String, String>> splashData = [
    {
      'image': 'assets/images/splash_a.png',
      'title': 'Find what you crave',
      'subtitle': 'Browse a variety of food categories from street eats to healthy bites all in one place.',
      'button': 'Skip',
    },
    {
      'image': 'assets/images/splash_b.png',
      'title': 'Let Foodlify AI guide your taste',
      'subtitle': 'Get personalized meal suggestions with our AI-powered analysis. Smarter choices, tastier results.',
      'button': 'Skip',
    },
    {
      'image': 'assets/images/splash_c.png',
      'title': 'Track every bite',
      'subtitle': 'Stay in the loop from kitchen to doorstep. Follow your order live and know exactly when it arrives.',
      'button': 'Get started',
    },
  ];

  @override
  void initState() {
    super.initState();
    _startAutoScroll();
  }

  void _startAutoScroll() {
    _autoScrollTimer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (_currentPage < splashData.length - 1) {
        _controller.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
      } else {
        _autoScrollTimer?.cancel(); // Stop scrolling on last page
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _autoScrollTimer?.cancel();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage == splashData.length - 1) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const GetStarted()),
      );
    } else {
      _controller.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    }
  }

  @override
  Widget build(BuildContext context) {
    final data = splashData[_currentPage];

    return Scaffold(
      backgroundColor: const Color(0xFFFDF5F1),
      body: Stack(
        children: [
          // Background
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SvgPicture.asset(
              'assets/svgs/background.svg',
              fit: BoxFit.cover, // don't scale or stretch
              alignment: Alignment.topCenter,
              height: 450,
              width: 600,// control how much of the top is covered
            ),
          ),

          // Image stacked at bottom
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: IgnorePointer(
              child: Center(
                child: Image.asset(
                  splashData[_currentPage]['image']!,
                  width: 350,
                  fit: BoxFit.fill,
                ),
              ),
            ),
          ),

          // PageView for content switching
          PageView.builder(
            controller: _controller,
            itemCount: splashData.length,
            onPageChanged: (index) => setState(() => _currentPage = index),
            itemBuilder: (_, __) => const SizedBox.shrink(),
          ),

          // Bottom Sheet UI
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: const EdgeInsets.fromLTRB(24, 32, 24, 40),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: Text(
                      key: ValueKey('title_$_currentPage'),
                      data['title']!,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        fontFamily: kFontFamily,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Subtitle
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: Text(
                      key: ValueKey('subtitle_$_currentPage'),
                      data['subtitle']!,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        fontFamily: kFontFamily,
                        color: Colors.black87,
                        height: 1.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Page indicators
                  Row(
                    children: List.generate(
                      splashData.length,
                          (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.only(right: 8),
                        width: _currentPage == index ? 16 : 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: _currentPage == index
                              ? Colors.black
                              : primaryColorLight,
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Button
                  SizedBox(
                    width: double.infinity,
                    child: _currentPage == splashData.length - 1
                        ? ElevatedButton(
                      onPressed: _nextPage,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Get started',
                        style: TextStyle(
                          fontSize: 14,
                          fontFamily: kFontFamily,
                          color: Colors.white,
                        ),
                      ),
                    )
                        : OutlinedButton(
                      onPressed: _nextPage,
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        side: const BorderSide(color: primaryColor),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Skip',
                        style: TextStyle(
                          fontSize: 14,
                          fontFamily: kFontFamily,
                          color: primaryColor,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}