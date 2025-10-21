// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:foodlify/features/auth/presentation/pages/getstarted/otp_screen.dart';
// import 'package:intl_phone_field/intl_phone_field.dart';
// import 'package:foodlify/core/constants/colors.dart';
// import 'package:foodlify/core/constants/foodlify_style.dart';
//
// import '../../../../../core/helpers/animations/foodlify_animation.dart';
// import '../../../../../core/helpers/country_code_widget.dart';
// import '../../../../../core/widgets/header_title.dart';
//
// class CreateAccount extends StatefulWidget {
//   const CreateAccount({super.key});
//
//   @override
//   State<CreateAccount> createState() => _CreateAccountState();
// }
//
// class _CreateAccountState extends State<CreateAccount> {
//   final TextEditingController _firstName = TextEditingController();
//   final TextEditingController _lastName = TextEditingController();
//   final TextEditingController _dob = TextEditingController();
//   final TextEditingController _email = TextEditingController();
//   final TextEditingController _password = TextEditingController();
//   final TextEditingController _referralCode = TextEditingController();
//   final TextEditingController _phoneController = TextEditingController();
//   // final _phoneController = TextEditingController();
//   String selectedGender = 'Male';
//
//   void _showDOBPicker() {
//     final months = [
//       'January', 'February', 'March', 'April', 'May', 'June',
//       'July', 'August', 'September', 'October', 'November', 'December'
//     ];
//     int selectedMonth = 0;
//     int selectedDay = 0;
//
//     showModalBottomSheet(
//       context: context,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
//       ),
//       isScrollControlled: true,
//       builder: (_) {
//         return Padding(
//           padding: const EdgeInsets.only(top: 16, left: 16, right: 16, bottom: 30),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               const Text('Select your Birthday',
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//               ),
//               const SizedBox(height: 16),
//               SizedBox(
//                 height: 150,
//                 child: Row(
//                   children: [
//                     Expanded(
//                       child: CupertinoPicker(
//                         itemExtent: 32,
//                         onSelectedItemChanged: (val) => selectedMonth = val,
//                         children: months.map((e) => Text(e)).toList(),
//                       ),
//                     ),
//                     Expanded(
//                       child: CupertinoPicker(
//                         itemExtent: 32,
//                         onSelectedItemChanged: (val) => selectedDay = val + 1,
//                         children: List.generate(31, (index) => Text('${index + 1}')),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 20),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   TextButton(
//                     onPressed: () {
//                       Navigator.pop(context);
//                       _dob.clear();
//                     },
//                     style: TextButton.styleFrom(
//                       foregroundColor: Colors.black,
//                       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
//                       textStyle: const TextStyle(fontFamily: kFontFamily, fontSize: 14),
//                     ),
//                     child: const Text('Clear'),
//                   ),
//                   ElevatedButton(
//                     onPressed: () {
//                       if (selectedMonth >= 0 && selectedDay > 0) {
//                         _dob.text = '${selectedDay.toString().padLeft(2, '0')}/${(selectedMonth + 1).toString().padLeft(2, '0')}';
//                       }
//                       Navigator.pop(context);
//                     },
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: blackColor,
//                       padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//                       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                     ),
//                     child: const Text('Set', style: TextStyle(color: Colors.white)),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//   Widget _buildTextField(
//       String label,
//       TextEditingController controller, {
//         String? hint,
//         bool isPassword = false,
//         Widget? prefixIcon,
//         VoidCallback? onTap,
//         bool readOnly = false,
//         bool isRequired = false,
//       }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         RichText(
//           text: TextSpan(
//             text: label,
//             style: const TextStyle(
//               fontFamily: kFontFamily,
//               fontSize: 14,
//               fontWeight: FontWeight.w500,
//               color: blackColor,
//             ),
//             children: isRequired
//                 ? const [
//               TextSpan(
//                 text: ' *',
//                 style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
//               )
//             ]
//                 : [],
//           ),
//         ),
//         const SizedBox(height: 6),
//         TextField(
//           controller: controller,
//           obscureText: isPassword,
//           readOnly: readOnly,
//           onTap: onTap,
//           decoration: InputDecoration(
//             hintText: hint,
//             hintStyle: TextStyle(fontSize: 13),
//             prefixIcon: prefixIcon,
//             suffixIcon: isPassword
//                 ? const Icon(Icons.visibility_off_outlined, color: blackColor)
//                 : null,
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(10),
//             ),
//             enabledBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(10),
//               borderSide: BorderSide(color: Colors.grey.shade300),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(10),
//               borderSide: const BorderSide(color: primaryColor),
//             ),
//             filled: true,
//             fillColor: Colors.white,
//           ),
//         ),
//       ],
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const HeaderTitle( title: 'Get Started',),
//         leading: const BackButton(color: Colors.black),
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//         child: AnimatedScreenWrapper(
//           child: Column(
//             children: [
//               const Align(
//                 alignment: Alignment.center,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     // Text(
//                     //   'Setup profile',
//                     //   style: TextStyle(
//                     //     fontSize: 18,
//                     //     fontWeight: FontWeight.bold,
//                     //     fontFamily: kFontFamily,
//                     //     color: blackColor,
//                     //   ),
//                     // ),
//                     SizedBox(height: 4),
//                     Text(
//                       'Help us personalize your Foodlify experience with your basic information.',
//                       style: TextStyle(
//                         fontSize: 14,
//                         fontFamily: kFontFamily,
//                         color: Colors.black87,
//                       ),
//                     ),
//                     SizedBox(height: 16),
//                   ],
//                 ),
//               ),
//               Row(
//                 children: [
//
//                   Expanded(
//                     child: _buildTextField(
//                       'First name',
//                       _firstName,
//                       hint: 'e.g Daniel',
//                       prefixIcon: SvgPicture.asset('assets/svgs/user.svg', fit: BoxFit.scaleDown),
//                       isRequired: true,
//                     ),
//                   ),
//                   const SizedBox(width: 10),
//                   Expanded(
//                     child: _buildTextField(
//                       'Last name',
//                       _lastName,
//                       hint: 'e.g Ade',
//                       prefixIcon: SvgPicture.asset('assets/svgs/user.svg', fit: BoxFit.scaleDown),
//                       isRequired: true
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 10),
//               Row(
//                 children: [
//                   Expanded(
//                     child: _buildTextField(
//                       'Birthday',
//                       _dob,
//                       hint: 'DD/MM',
//                       readOnly: true,
//                       onTap: _showDOBPicker,
//                       prefixIcon: SvgPicture.asset('assets/svgs/calendar.svg', fit: BoxFit.scaleDown),
//                     ),
//                   ),
//                   const SizedBox(width: 10),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         const Text(
//                           'Gender',
//                           style: TextStyle(
//                             fontFamily: kFontFamily,
//                             fontSize: 14,
//                             fontWeight: FontWeight.w500,
//                             color: blackColor,
//                           ),
//                         ),
//                         const SizedBox(height: 6),
//                         DropdownButtonFormField<String>(
//                           value: selectedGender,
//                           decoration: InputDecoration(
//                             contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
//                             border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
//                             enabledBorder: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(15),
//                               borderSide: const BorderSide(color: Colors.black12),
//                             ),
//                             filled: true,
//                             fillColor: Colors.white,
//                           ),
//                           dropdownColor: Colors.white,
//                           icon: const Icon(Icons.keyboard_arrow_down_rounded, color: blackColor),
//                           style: const TextStyle(
//                             fontFamily: kFontFamily,
//                             fontSize: 14,
//                             fontWeight: FontWeight.w500,
//                             color: blackColor,
//                           ),
//                           items: ['Male', 'Female', 'Other']
//                               .map(
//                                 (e) => DropdownMenuItem<String>(
//                               value: e,
//                               child: Text(
//                                 e,
//                                 style: const TextStyle(
//                                   fontFamily: kFontFamily,
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.w500,
//                                   color: blackColor,
//                                 ),
//                               ),
//                             ),
//                           )
//                               .toList(),
//                           onChanged: (val) => setState(() => selectedGender = val!),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 10),
//               _buildTextField(
//                 'Email address',
//                 _email,
//                 hint: 'Daniel@email.com',
//                 prefixIcon:  SvgPicture.asset('assets/svgs/email.svg', fit: BoxFit.scaleDown,),
//                 isRequired: true
//               ),
//               const SizedBox(height: 10),
//               CustomPhoneInput(controller: _phoneController),
//               const SizedBox(height: 10),
//               _buildTextField(
//                 'Password',
//                 _password,
//                 hint: 'At least 8 characters',
//                 isPassword: true,
//                 prefixIcon: SvgPicture.asset('assets/svgs/Padlock.svg', fit: BoxFit.scaleDown),
//                 isRequired: true
//               ),
//               const SizedBox(height: 10),
//               _buildTextField('Referral code (optional)', _referralCode),
//               const SizedBox(height: 20),
//               ElevatedButton(
//                 onPressed: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => const VerifyOtpScreen()),
//                   );
//                 },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: primaryColor,
//                   minimumSize: const Size.fromHeight(48),
//                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
//                 ),
//                 child: const Text(
//                   'Continue',
//                   style: TextStyle(color: Colors.white, fontFamily: kFontFamily),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// class _DatePickerModal extends StatefulWidget {
//   @override
//   State<_DatePickerModal> createState() => _DatePickerModalState();
// }
//
// class _DatePickerModalState extends State<_DatePickerModal> {
//   int _selectedMonth = 1;
//   int _selectedDay = 1;
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
//       height: 250,
//       child: Column(
//         children: [
//           const Text('Select your date of birth', style: TextStyle(fontSize: 16, fontFamily: kFontFamily)),
//           const SizedBox(height: 16),
//           Expanded(
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Expanded(
//                   child: ListWheelScrollView.useDelegate(
//                     itemExtent: 40,
//                     onSelectedItemChanged: (i) => setState(() => _selectedMonth = i + 1),
//                     physics: const FixedExtentScrollPhysics(),
//                     childDelegate: ListWheelChildBuilderDelegate(
//                       builder: (ctx, i) => Center(child: Text('${i + 1}')), childCount: 12,
//                     ),
//                   ),
//                 ),
//                 Expanded(
//                   child: ListWheelScrollView.useDelegate(
//                     itemExtent: 40,
//                     onSelectedItemChanged: (i) => setState(() => _selectedDay = i + 1),
//                     physics: const FixedExtentScrollPhysics(),
//                     childDelegate: ListWheelChildBuilderDelegate(
//                       builder: (ctx, i) => Center(child: Text('${i + 1}')), childCount: 31,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           ElevatedButton(
//             onPressed: () => Navigator.pop(context, [_selectedMonth.toString().padLeft(2, '0'), _selectedDay.toString().padLeft(2, '0')]),
//             child: const Text('Done'),
//           ),
//         ],
//       ),
//     );
//   }
// }
