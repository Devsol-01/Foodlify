import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:foodlify/core/constants/colors.dart';
import 'package:foodlify/core/constants/foodlify_style.dart';

class ForgotPasswordScreen extends StatefulWidget {
  final bool usePhone;
  const ForgotPasswordScreen({super.key, required this.usePhone});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController _inputController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final isPhone = widget.usePhone;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Forgot password',
          style: TextStyle(
            fontFamily: kFontFamily,
            // fontWeight: FontWeight.w600,
            color: blackColor,
            fontSize: 16
          ),
        ),
        leading: const BackButton(color: blackColor),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isPhone
                  ? 'Enter your registered phone number and we’ll send you a link to reset your password.'
                  : 'Enter your registered email address and we’ll send you a link to reset your password.',
              style: const TextStyle(
                fontSize: 14,
                fontFamily: kFontFamily,
                fontWeight: FontWeight.w400,
                color: blackColor,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              isPhone ? 'Phone number' : 'Email address',
              style: const TextStyle(
                fontSize: 14,
                fontFamily: kFontFamily,
                fontWeight: FontWeight.w500,
                color: blackColor,
              ),
            ),
            const SizedBox(height: 6),
            TextField(
              controller: _inputController,
              keyboardType: isPhone ? TextInputType.phone : TextInputType.emailAddress,
              decoration: InputDecoration(
                hintText: isPhone ? '+234 901 234 5678' : 'daniel@email.com',
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(12),
                  child: SvgPicture.asset(
                    isPhone ? 'assets/svgs/phone.svg' : 'assets/svgs/email.svg',
                    height: 20,
                  ),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 12),
            Text(
              isPhone ? 'Didn’t receive SMS?' : 'Didn’t receive email?',
              style: const TextStyle(
                fontFamily: kFontFamily,
                fontSize: 13,
                color: blackColor,
              ),
            ),
            const SizedBox(height: 6),
            TextButton.icon(
              onPressed: () {
                // TODO: Support logic
              },
              icon: SvgPicture.asset('assets/svgs/support_icon.svg', height: 18),
              label: const Text(
                'Contact support',
                style: TextStyle(
                  color: primaryColor,
                  fontWeight: FontWeight.w500,
                  fontFamily: kFontFamily,
                ),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // TODO: Reset logic
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text(
                  'Continue',
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: kFontFamily,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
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