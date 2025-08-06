import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:foodlify/core/constants/colors.dart';
import 'package:foodlify/core/constants/foodlify_style.dart';
import 'package:foodlify/features/auth/presentation/pages/getstarted/register_account.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

import '../../../../../core/helpers/animations/foodlify_animation.dart';
import '../../../../../core/helpers/country_code_widget.dart';
import '../../../../../core/models/country_code.dart';
import '../login/login_screen.dart';



class GetStarted extends StatefulWidget {
  const GetStarted({super.key});

  @override
  State<GetStarted> createState() => _GetStartedState();
}

class _GetStartedState extends State<GetStarted> with SingleTickerProviderStateMixin {
  bool usePhone = true;

  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();

  late AnimationController _animController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _slideAnimation = Tween<Offset>(begin: const Offset(0, 0.1), end: Offset.zero)
        .animate(CurvedAnimation(parent: _animController, curve: Curves.easeOut));
    _fadeAnimation = Tween<double>(begin: 0, end: 1)
        .animate(CurvedAnimation(parent: _animController, curve: Curves.easeOut));
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      body: AnimatedScreenWrapper(
        child: Stack(
          children: [
            Positioned.fill(
              child: SvgPicture.asset(
                'assets/svgs/background.svg',
                fit: BoxFit.cover, // Ensure the background covers the entire screen without distortion
              ),
            ),
            SafeArea(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: SlideTransition(
                  position: _slideAnimation,
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [

                          ],
                        ),
                      ),
                      Center(
                        child: Column(
                          children: [
                            Image.asset('assets/images/foodlify.jpg', height: 60),
                            Text('Foodlify', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, fontFamily: kFontFamily, color: primaryColor,),),
                          ],
                        ),
                      ),
                      const Spacer(),
                      Expanded(
                        flex: 15,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                            ),
                            child: SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  const Text(
                                    'Welcome to Foodlify!',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                      fontFamily: kFontFamily,
                                      color: Colors.black,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  const Text(
                                    'Simplify your household shopping with Foodlify. Just a few details to get started!',
                                    style: TextStyle(
                                      fontSize: 14,
                                      height: 1.5,
                                      fontFamily: kFontFamily,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  usePhone
                                      ? CustomPhoneInput(controller: _phoneController)
                                      : _EmailInput(controller: _emailController),
                                  const SizedBox(height: 10),
                                  ElevatedButton(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(builder: (context) => const CreateAccount()),
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: primaryColor,
                                      padding: const EdgeInsets.symmetric(vertical: 13),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    child: Text(
                                      usePhone ? 'Sign up with Phone number' : 'Sign up with Email address',
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontFamily: kFontFamily,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Text(
                                        'Already have an account?',
                                        style: TextStyle(fontSize: 13, fontFamily: kFontFamily),
                                      ),
                                      TextButton(
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(builder: (context) => const LoginScreen()),
                                          );
                                        },
                                        child: const Text(
                                          'Login',
                                          style: TextStyle(color: primaryColor, fontSize: 13),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  const Row(
                                    children: [
                                      Expanded(child: Divider(color: Colors.black12)),
                                      Padding(
                                        padding: EdgeInsets.symmetric(horizontal: 8.0),
                                        child: Text(
                                          'Or',
                                          style: TextStyle(
                                            fontSize: 13,
                                            color: Colors.black87,
                                            fontFamily: kFontFamily,
                                          ),
                                        ),
                                      ),
                                      Expanded(child: Divider(color: Colors.black12)),
                                    ],
                                  ),
                                  const SizedBox(height: 10),
                                  OutlinedButton(
                                    onPressed: () => setState(() => usePhone = !usePhone),
                                    style: OutlinedButton.styleFrom(
                                      backgroundColor: Colors.white,
                                      padding: const EdgeInsets.symmetric(vertical: 14),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    child: Text(
                                      usePhone ? 'Sign up with Email address' : 'Sign up with Phone number',
                                      style: const TextStyle(
                                        fontSize: 13,
                                        color: Colors.black87,
                                        fontFamily: kFontFamily,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  const _SocialButtons(),
                                  TextButton(
                                    onPressed: () {},
                                    child: const Text(
                                      'Continue as a Guest',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: blackColor,
                                        fontFamily: kFontFamily,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 10),

                                  Center(
                                    child: Text.rich(
                                      TextSpan(
                                        text: 'By signing up, you agree you have read ',
                                        style: const TextStyle(fontSize: 12, fontFamily: kFontFamily, color: Colors.black),
                                        children: [
                                          TextSpan(
                                            text: 'Terms & Condition ',
                                            style: const TextStyle(color: primaryColor, fontWeight: FontWeight.w600),
                                            recognizer: TapGestureRecognizer()
                                              ..onTap = () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(builder: (_) => const TermsScreen()),
                                                );
                                              },
                                          ),
                                          const TextSpan(text: 'and '),
                                          TextSpan(
                                            text: 'Privacy Policy',
                                            style: const TextStyle(color: primaryColor, fontWeight: FontWeight.w600),
                                            recognizer: TapGestureRecognizer()
                                              ..onTap = () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(builder: (_) => const PrivacyScreen()),
                                                );
                                              },
                                          ),
                                        ],
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PhoneInput extends StatelessWidget {
  final TextEditingController controller;
  const _PhoneInput({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Phone number',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            fontFamily: kFontFamily,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 6),
        IntlPhoneField(
          controller: controller,
          initialCountryCode: 'NG',
          dropdownTextStyle: const TextStyle(
            fontSize: 14,
            fontFamily: kFontFamily,
            color: blackColor,
            fontWeight: FontWeight.w500,
          ),
          disableLengthCheck: true,
          decoration: InputDecoration(
            hintText: '9076123455',
            hintStyle: TextStyle(color: Colors.grey),
            counterText: '',
            fillColor: Colors.white,
            filled: true,
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.black),
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onChanged: (phone) {
            print('Complete Number: ${phone.completeNumber}');
          },
        ),
      ],
    );
  }
}


class _EmailInput extends StatelessWidget {
  final TextEditingController controller;
  const _EmailInput({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Email address',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            fontFamily: kFontFamily,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(
            hintText: 'email@domain.com',
            filled: true,
            fillColor: Colors.white,
            prefixIcon: const Icon(Icons.email_outlined),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.black),
              borderRadius: BorderRadius.circular(12),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          ),
          style: const TextStyle(
            fontSize: 16,
            fontFamily: kFontFamily,
          ),
        ),
      ],
    );
  }
}


class _SocialButtons extends StatelessWidget {
  const _SocialButtons();

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _SvgSocialButton(
          asset: 'assets/svgs/google_icon.svg',
          width: 145, // Control width of the Google button
        ),
        SizedBox(width: 25),
        _SvgSocialButton(
          asset: 'assets/svgs/apple_icon.svg',
          width: 145, // Control width of the Apple button
        ),
      ],
    );
  }
}

class _SvgSocialButton extends StatelessWidget {
  final String asset;
  final VoidCallback? onPressed;
  final double width; // Added width parameter

  const _SvgSocialButton(
      {required this.asset, this.onPressed, required this.width});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed ?? () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 12), // Adjust padding
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        side: const BorderSide(color: Colors.black12),
        // elevation: 2, // Light elevation for shadow effect
      ),
      child: SizedBox(
        width: width, // Control button width
        child: SvgPicture.asset(
          asset,
          height: 24,
          width: 24,
          fit: BoxFit.contain, // Ensures the SVG fits within the button
        ),
      ),
    );
  }
}


class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Terms & Conditions')),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Text('Terms and conditions content goes here.'),
      ),
    );
  }
}

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Privacy Policy')),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Text('Privacy policy content goes here.'),
      ),
    );
  }
}