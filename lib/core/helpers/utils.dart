import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

var nairaFormat = NumberFormat.simpleCurrency(name: 'NGN');
// var amount = NumberFormat.am
NumberFormat currency(context) {
  Locale locale = Localizations.localeOf(context);
  var format = NumberFormat.simpleCurrency(
    locale: Platform.localeName,
    name: 'NGN',
    decimalDigits: 2,
  );
  return format;
}

class DNumberInputFormatter extends TextInputFormatter {
  final NumberFormat _formatter = NumberFormat("#,###", "en_US");

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // Remove any non-digit characters (including commas)
    String newText = newValue.text.replaceAll(RegExp(r'[^\d]'), '');

    // If empty, return empty value
    if (newText.isEmpty) {
      return TextEditingValue.empty;
    }

    // Convert to number and format
    try {
      int number = int.parse(newText);
      String formattedText = _formatter.format(number);

      // Maintain cursor position
      int selectionIndex = formattedText.length;

      return TextEditingValue(
        text: formattedText,
        selection: TextSelection.collapsed(offset: selectionIndex),
      );
    } catch (e) {
      return oldValue;
    }
  }

  // Helper method to parse the formatted string back to number
  static int parse(String formattedString) {
    return int.parse(formattedString.replaceAll(RegExp(r'[^\d]'), ''));
  }
}
