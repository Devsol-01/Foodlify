import 'package:flutter/material.dart';
import 'package:foodlify/core/constants/colors.dart';
import 'package:foodlify/core/constants/foodlify_style.dart';

class HeaderTitle extends StatelessWidget {
  final String title;
  final bool center;

  const HeaderTitle({
    super.key,
    required this.title,
    this.center = false,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      textAlign: center ? TextAlign.center : TextAlign.left,
      style: const TextStyle(
        fontFamily: kFontFamily,
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: blackColor,
      ),
    );
  }
}