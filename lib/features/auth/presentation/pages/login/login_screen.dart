// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:foodlify/features/auth/presentation/pages/getstarted/get_started_page.dart';
// import 'package:intl_phone_field/intl_phone_field.dart';
// import 'package:foodlify/core/constants/colors.dart';
// import 'package:foodlify/core/constants/foodlify_style.dart';
// import '../../../../../core/helpers/animations/foodlify_animation.dart';
// import 'forogt_password.dart';
//
// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});
//
//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }
//
// class _LoginScreenState extends State<LoginScreen>
//     with SingleTickerProviderStateMixin {
//   bool usePhone = false;
//   bool isPasswordVisible = false;
//
//   final _emailController = TextEditingController();
//   final _phoneController = TextEditingController();
//   final _passwordController = TextEditingController();
//
//   late AnimationController _animController;
//   late Animation<Offset> _slideAnimation;
//   late Animation<double> _fadeAnimation;
//
//   @override
//   void initState() {
//     super.initState();
//     _animController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 500),
//     );
//     _slideAnimation =
//         Tween<Offset>(begin: const Offset(0, 0.1), end: Offset.zero).animate(
//             CurvedAnimation(parent: _animController, curve: Curves.easeOut));
//     _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
//         CurvedAnimation(parent: _animController, curve: Curves.easeOut));
//     _animController.forward();
//   }
//
//   @override
//   void dispose() {
//     _animController.dispose();
//     _emailController.dispose();
//     _phoneController.dispose();
//     _passwordController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // MediaQuery for tablet and phone-specific designs
//     final screenWidth = MediaQuery.of(context).size.width;
//     final isTablet = screenWidth > 600; // Basic check for tablets (width > 600)
//
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Stack(
//         children: [
//           // Background SVG stays fixed
//           Positioned.fill(
//             child: SvgPicture.asset(
//               'assets/svgs/background.svg',
//               fit: BoxFit
//                   .cover, // Ensure the background stays fixed and covers the entire screen
//             ),
//           ),
//           // Form content with animation
//           SafeArea(
//             child: FadeTransition(
//               opacity: _fadeAnimation,
//               child: SlideTransition(
//                 position: _slideAnimation,
//                 child: Column(
//                   children: [
//                     SizedBox(height: isTablet ? 30 : 20),
//                     Center(
//                       child: Column(
//                         children: [
//                           Image.asset('assets/images/foodlify.jpg',
//                               height: isTablet ? 70 : 50),
//                           Text(
//                             'Foodlify',
//                             style: TextStyle(
//                               fontSize: isTablet ? 30 : 24,
//                               fontWeight: FontWeight.w600,
//                               fontFamily: kFontFamily,
//                               color: primaryColor,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     const SizedBox(height: 25),
//                     Expanded(
//                       flex: 8,
//                       child: Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Card(
//                           color: Colors.white,
//                           elevation: 2.0,
//                           child: Container(
//                             width: double.infinity,
//                             padding: EdgeInsets.symmetric(
//                                 horizontal: isTablet ? 40 : 24, vertical: 10),
//                             decoration: const BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.vertical(
//                                   top: Radius.circular(32)),
//                             ),
//                             child: SingleChildScrollView(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                                 children: [
//                                   Text(
//                                     'Welcome back!',
//                                     style: TextStyle(
//                                       fontSize: isTablet ? 30 : 24,
//                                       fontWeight: FontWeight.w600,
//                                       fontFamily: kFontFamily,
//                                       color: Colors.black,
//                                     ),
//                                   ),
//                                   const SizedBox(height: 8),
//                                   const Text(
//                                     'Sign in to continue using Foodlify and enjoy personalized services.',
//                                     style: TextStyle(
//                                       fontSize: 14,
//                                       height: 1.5,
//                                       fontFamily: kFontFamily,
//                                       color: Colors.black87,
//                                     ),
//                                   ),
//                                   const SizedBox(height: 16),
//                                   usePhone
//                                       ? _PhoneInput(
//                                           controller: _phoneController)
//                                       : _EmailInput(
//                                           controller: _emailController),
//                                   const SizedBox(height: 14),
//                                   const Text(
//                                     'Password',
//                                     style: TextStyle(
//                                       fontSize: 14,
//                                       fontWeight: FontWeight.w500,
//                                       fontFamily: kFontFamily,
//                                       color: Colors.black,
//                                     ),
//                                   ),
//                                   const SizedBox(height: 6),
//                                   TextField(
//                                     controller: _passwordController,
//                                     obscureText: !isPasswordVisible,
//                                     decoration: InputDecoration(
//                                       hintText: 'Password',
//                                       hintStyle: const TextStyle(
//                                           fontSize: 13, color: Colors.grey),
//                                       prefixIcon: SvgPicture.asset(
//                                         'assets/svgs/Padlock.svg',
//                                         fit: BoxFit.scaleDown,
//                                       ),
//                                       suffixIcon: IconButton(
//                                         icon: Icon(
//                                           isPasswordVisible
//                                               ? Icons.visibility
//                                               : Icons.visibility_off,
//                                           size: 20,
//                                         ),
//                                         onPressed: () {
//                                           setState(() => isPasswordVisible =
//                                               !isPasswordVisible);
//                                         },
//                                       ),
//                                       filled: true,
//                                       fillColor: Colors.white,
//                                       border: OutlineInputBorder(
//                                         borderRadius: BorderRadius.circular(10),
//                                       ),
//                                       focusedBorder: OutlineInputBorder(
//                                         borderRadius: BorderRadius.circular(10),
//                                         borderSide: const BorderSide(
//                                             color: Colors.black),
//                                       ),
//                                       contentPadding:
//                                           const EdgeInsets.symmetric(
//                                               horizontal: 10, vertical: 10),
//                                     ),
//                                     style: const TextStyle(
//                                         fontSize: 14, fontFamily: kFontFamily),
//                                   ),
//                                   Align(
//                                     alignment: Alignment.centerLeft,
//                                     child: TextButton(
//                                       onPressed: () {
//                                         Navigator.push(
//                                           context,
//                                           MaterialPageRoute(
//                                             builder: (_) =>
//                                                 ForgotPasswordScreen(
//                                                     usePhone: usePhone),
//                                           ),
//                                         );
//                                       },
//                                       child: const Text(
//                                         'Forgot password?',
//                                         style: TextStyle(
//                                           color: primaryColor,
//                                           fontSize: 14,
//                                           fontFamily: kFontFamily,
//                                           fontWeight: FontWeight.bold,
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                   ElevatedButton(
//                                     onPressed: () {},
//                                     style: ElevatedButton.styleFrom(
//                                       backgroundColor: primaryColor,
//                                       padding: const EdgeInsets.symmetric(
//                                           vertical: 14),
//                                       shape: RoundedRectangleBorder(
//                                         borderRadius: BorderRadius.circular(12),
//                                       ),
//                                     ),
//                                     child: Text(
//                                       usePhone
//                                           ? 'Continue with phone number'
//                                           : 'Continue with email',
//                                       style: const TextStyle(
//                                         fontSize: 14,
//                                         fontFamily: kFontFamily,
//                                         color: Colors.white,
//                                       ),
//                                     ),
//                                   ),
//                                   const SizedBox(height: 10),
//                                   const Row(
//                                     children: [
//                                       Expanded(
//                                           child:
//                                               Divider(color: Colors.black12)),
//                                       Padding(
//                                         padding: EdgeInsets.symmetric(
//                                             horizontal: 8.0),
//                                         child: Text('Or',
//                                             style: TextStyle(
//                                                 fontSize: 13,
//                                                 color: Colors.black87,
//                                                 fontFamily: kFontFamily)),
//                                       ),
//                                       Expanded(
//                                           child:
//                                               Divider(color: Colors.black12)),
//                                     ],
//                                   ),
//                                   const SizedBox(height: 5),
//                                   OutlinedButton(
//                                     onPressed: () =>
//                                         setState(() => usePhone = !usePhone),
//                                     style: OutlinedButton.styleFrom(
//                                       padding: const EdgeInsets.symmetric(
//                                           vertical: 14),
//                                       shape: RoundedRectangleBorder(
//                                           borderRadius:
//                                               BorderRadius.circular(12)),
//                                     ),
//                                     child: Text(
//                                       usePhone
//                                           ? 'Log in with email'
//                                           : 'Log in with phone number',
//                                       style: const TextStyle(
//                                           fontSize: 13,
//                                           fontFamily: kFontFamily,
//                                           color: blackColor),
//                                     ),
//                                   ),
//                                   const SizedBox(height: 10),
//                                   const _SocialButtons(),
//                                   Row(
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     children: [
//                                       const Text(
//                                         'Don’t have an account?',
//                                         style: TextStyle(
//                                             fontSize: 14,
//                                             fontFamily: kFontFamily,
//                                             color: blackColor),
//                                       ),
//                                       TextButton(
//                                         onPressed: () {
//                                           Navigator.pushReplacement(
//                                             context,
//                                             MaterialPageRoute(
//                                                 builder: (context) =>
//                                                     const GetStarted()),
//                                           );
//                                         },
//                                         child: const Text(
//                                           'Signup',
//                                           style: TextStyle(
//                                               color: primaryColor,
//                                               fontSize: 14),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                   TextButton(
//                                     onPressed: () {},
//                                     child: const Text(
//                                       'Continue as a Guest',
//                                       style: TextStyle(
//                                         fontSize: 14,
//                                         color: blackColor,
//                                         fontFamily: kFontFamily,
//                                       ),
//                                     ),
//                                   ),
//                                   const SizedBox(height: 6),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class _PhoneInput extends StatelessWidget {
//   final TextEditingController controller;
//   const _PhoneInput({required this.controller});
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           'Phone number',
//           style: TextStyle(
//             fontSize: 13,
//             fontWeight: FontWeight.w500,
//             fontFamily: kFontFamily,
//             color: Colors.black,
//           ),
//         ),
//         const SizedBox(height: 4),
//         IntlPhoneField(
//           controller: controller,
//           initialCountryCode: 'NG',
//           disableLengthCheck: true,
//           dropdownTextStyle: const TextStyle(
//             fontSize: 13,
//             fontFamily: kFontFamily,
//             color: blackColor,
//             fontWeight: FontWeight.w500,
//           ),
//           decoration: InputDecoration(
//             hintText: '9076123455',
//             hintStyle: const TextStyle(fontSize: 13, color: Colors.grey),
//             counterText: '',
//             filled: true,
//             fillColor: Colors.white,
//             contentPadding:
//                 const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//             border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
//             focusedBorder: OutlineInputBorder(
//               borderSide: const BorderSide(color: Colors.black),
//               borderRadius: BorderRadius.circular(10),
//             ),
//           ),
//           onChanged: (phone) =>
//               debugPrint('Complete Number: ${phone.completeNumber}'),
//         ),
//       ],
//     );
//   }
// }
//
// class _EmailInput extends StatelessWidget {
//   final TextEditingController controller;
//   const _EmailInput({required this.controller});
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           'Email address',
//           style: TextStyle(
//             fontSize: 13,
//             fontWeight: FontWeight.w500,
//             fontFamily: kFontFamily,
//             color: Colors.black,
//           ),
//         ),
//         const SizedBox(height: 4),
//         TextField(
//           controller: controller,
//           keyboardType: TextInputType.emailAddress,
//           decoration: InputDecoration(
//             hintText: 'label@email.com',
//             hintStyle: const TextStyle(fontSize: 13, color: Colors.grey),
//             prefixIcon: const Icon(Icons.email_outlined, size: 20),
//             filled: true,
//             fillColor: Colors.white,
//             border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
//             focusedBorder: OutlineInputBorder(
//               borderSide: const BorderSide(color: Colors.black),
//               borderRadius: BorderRadius.circular(10),
//             ),
//             contentPadding:
//                 const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//           ),
//           style: const TextStyle(fontSize: 14, fontFamily: kFontFamily),
//         ),
//       ],
//     );
//   }
// }
//
// class _SocialButtons extends StatelessWidget {
//   const _SocialButtons();
//
//   @override
//   Widget build(BuildContext context) {
//     return const Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         _SvgSocialButton(
//           asset: 'assets/svgs/google_icon.svg',
//           width: 145, // Control width of the Google button
//         ),
//         SizedBox(width: 15),
//         _SvgSocialButton(
//           asset: 'assets/svgs/apple_icon.svg',
//           width: 145, // Control width of the Apple button
//         ),
//       ],
//     );
//   }
// }
//
// class _SvgSocialButton extends StatelessWidget {
//   final String asset;
//   final VoidCallback? onPressed;
//   final double width; // Added width parameter
//
//   const _SvgSocialButton(
//       {required this.asset, this.onPressed, required this.width});
//
//   @override
//   Widget build(BuildContext context) {
//     return ElevatedButton(
//       onPressed: onPressed ?? () {},
//       style: ElevatedButton.styleFrom(
//         backgroundColor: Colors.white,
//         padding: const EdgeInsets.symmetric(vertical: 12), // Adjust padding
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(12),
//         ),
//         side: const BorderSide(color: Colors.black12),
//         elevation: 2, // Light elevation for shadow effect
//       ),
//       child: SizedBox(
//         width: width, // Control button width
//         child: SvgPicture.asset(
//           asset,
//           height: 24,
//           width: 24,
//           fit: BoxFit.contain, // Ensures the SVG fits within the button
//         ),
//       ),
//     );
//   }
// }
