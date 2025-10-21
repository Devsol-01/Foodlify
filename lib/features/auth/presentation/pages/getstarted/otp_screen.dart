import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:foodlify/core/constants/colors.dart';
import 'package:foodlify/core/constants/foodlify_style.dart';
import 'package:foodlify/features/auth/presentation/pages/getstarted/personalie_Screen.dart';

class VerifyOtpScreen extends StatefulWidget {
  const VerifyOtpScreen({super.key});

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  final List<TextEditingController> _controllers = List.generate(
    6,
    (_) => TextEditingController(),
  );

  late final ValueNotifier<int> timerNotifier;

  @override
  void initState() {
    super.initState();
    timerNotifier = ValueNotifier(10);
    _startCountdown();
  }

  void _startCountdown() {
    Future.delayed(const Duration(seconds: 1), () {
      if (timerNotifier.value > 0) {
        timerNotifier.value--;
        _startCountdown();
      }
    });
  }

  Widget _buildOtpField(int index) {
    return SizedBox(
      width: 50,
      height: 60,
      child: TextField(
        controller: _controllers[index],
        maxLength: 1,
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 20,
          fontFamily: kFontFamily,
          fontWeight: FontWeight.w600,
        ),
        decoration: InputDecoration(
          counterText: '',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: primaryColor),
          ),
        ),
        onChanged: (val) {
          if (val.isNotEmpty && index < 5) {
            FocusScope.of(context).nextFocus();
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    String userEmail = 'daniel@email.com';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
        title: const Text(
          'Verify email',
          style: TextStyle(
            fontFamily: kFontFamily,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 24),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  text: 'We sent a 6-digit code to\n',
                  style: const TextStyle(
                    fontSize: 15,
                    fontFamily: kFontFamily,
                    color: blackColor,
                  ),
                  children: [
                    TextSpan(
                      text: userEmail,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const TextSpan(text: '  '),
                    TextSpan(
                      text: 'Change',
                      style: const TextStyle(
                        color: primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Navigator.pop(context);
                        },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(6, _buildOtpField),
              ),
              const SizedBox(height: 20),
              ValueListenableBuilder(
                valueListenable: timerNotifier,
                builder: (_, value, __) => Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Didn't receive code? ",
                      style: TextStyle(fontFamily: kFontFamily),
                    ),
                    GestureDetector(
                      onTap: value == 0 ? _startCountdown : null,
                      child: Text(
                        'Resend code',
                        style: TextStyle(
                          color: value == 0 ? primaryColor : Colors.grey,
                          fontFamily: kFontFamily,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      '00:${value.toString().padLeft(2, '0')}',
                      style: const TextStyle(
                        fontFamily: kFontFamily,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              GestureDetector(
                onTap: () {
                  // Open support chat or modal
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset('assets/svgs/support_icon.svg'),
                    const SizedBox(width: 6),
                    const Text(
                      'Contact support',
                      style: TextStyle(
                        color: primaryColor,
                        fontFamily: kFontFamily,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),

      /// ✅ Bottom button fixed with spacing
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.only(
          left: 20,
          right: 20,
          bottom: 40, // adds nice breathing space above iOS home bar
        ),
        child: SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PersonalizedScreen(),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: const Text(
              'Continue',
              style: TextStyle(
                fontFamily: kFontFamily,
                fontSize: 16,
                color: whiteColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
