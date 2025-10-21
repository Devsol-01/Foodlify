import 'package:flutter/material.dart';

const String kFontFamily = 'Satoshi';

class SFTokens {
  static const double tabletBreakpoint = 720;

  // Heights (a bit smaller)
  static double inputHeight(BuildContext c) =>
      MediaQuery.of(c).size.width >= tabletBreakpoint ? 52 : 46;
  static double chipHeight(BuildContext c) =>
      MediaQuery.of(c).size.width >= tabletBreakpoint ? 40 : 36;

  // Spacing (slightly tighter)
  static const double hGap = 10;
  static const double vGap = 10;

  static EdgeInsets horizontalPad(BuildContext c) => EdgeInsets.symmetric(
    horizontal: MediaQuery.of(c).size.width >= tabletBreakpoint ? 24 : 16,
  );

  // Colors
  static const Color bg = Colors.white;
  static const Color greyBg = Color(0xFFF5F5F6);
  static const Color text = Color(0xFF1D1D1F);
  static const Color textSubtle = Color(0xFF4C4C4C);
  static const Color line = Color(0xFFE5E5E7);
  static const Color dark = Color(0xFF1D1D1F);

  // Type
  static TextStyle chipText(BuildContext c, {bool selected = false}) {
    final isTab = MediaQuery.of(c).size.width >= tabletBreakpoint;
    return TextStyle(
      fontFamily: kFontFamily,
      fontSize: isTab ? 12 : 14, // smaller labels
      fontWeight: FontWeight.w600,
      color: selected ? Colors.white : text,
    );
  }

  static TextStyle inputHint(BuildContext c) {
    final isTab = MediaQuery.of(c).size.width >= tabletBreakpoint;
    return TextStyle(
      fontFamily: kFontFamily,
      fontSize: isTab ? 14 : 12,
      fontWeight: FontWeight.w500,
      color: textSubtle,
    );
  }

  static TextStyle filterButtonText(BuildContext c, {bool inverse = false}) {
    final isTab = MediaQuery.of(c).size.width >= tabletBreakpoint;
    return TextStyle(
      fontFamily: kFontFamily,
      fontSize: isTab ? 12 : 10,
      fontWeight: FontWeight.w700,
      color: inverse ? Colors.white : text,
    );
  }
}
