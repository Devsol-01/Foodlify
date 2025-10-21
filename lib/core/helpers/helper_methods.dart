import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foodlify/core/helpers/helpers.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:cached_network_image/cached_network_image.dart';

Color hexToColor(String hexString) {
  final buffer = StringBuffer();
  if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
  buffer.write(hexString.replaceFirst('#', ''));
  return Color(int.parse(buffer.toString(), radix: 16));
}

double sumGrandTotal2({
  required double amount,
  required double deliveryFee,
  required double vat,
}) {
  double total = amount + deliveryFee + vat;

  return total;
}

double applyDiscount({required int amount, required int discount}) {
  double total = 0;
  if (amount > 0) {
    total = double.parse(amount.toString()) - double.parse(discount.toString());
  }
  return total;
}

double sumGrandTotal(List<num> amounts) {
  double total = 0.0;
  for (var amount in amounts) {
    total += amount.toDouble();
  }
  return double.parse(total.toStringAsFixed(2));
}

extension TimeFormatter on String {
  String removeTimePrefix() {
    if (startsWith('T_')) {
      return substring(2);
    }
    return this;
  }
}

String getVendorStatus(String openTime, String closeTime) {
  // Remove the 'T_' prefix if present
  openTime = openTime.removeTimePrefix();
  closeTime = closeTime.removeTimePrefix();

  // Parse the open and close times
  DateTime now = DateTime.now();
  DateTime open = _parseTime(openTime, now);
  DateTime close = _parseTime(closeTime, now);

  // Adjust for overnight hours
  if (close.isBefore(open)) {
    close = close.add(const Duration(days: 1));
  }

  // Check if current time is within open hours
  if (now.isAfter(open) && now.isBefore(close)) {
    return 'Open';
  } else {
    return 'Closed';
  }
}

DateTime _parseTime(String time, DateTime now) {
  try {
    // Ensure time is not empty or null
    if (time.isEmpty) {
      throw const FormatException('Time string is empty');
    }

    // Parse time in 12-hour format
    final format = DateFormat('hha'); // Example: "02PM"
    final dateTime = format.parse(time);

    // Combine the parsed time with today's date
    return DateTime(
      now.year,
      now.month,
      now.day,
      dateTime.hour,
      dateTime.minute,
    );
  } catch (e) {
    // Log the error or handle it appropriately
    print('Error parsing time: $e');

    // Return a fallback time, e.g., midnight
    return DateTime(now.year, now.month, now.day, 0, 0);
  }
}

String abbreviatefirstAndLastName({
  required String firstName,
  required String lastName,
}) {
  if (firstName.isEmpty || lastName.isEmpty) {
    return '';
  }

  String firstInitial = firstName[0].toUpperCase();
  String lastInitial = lastName[0].toUpperCase();

  return firstInitial + lastInitial;
}

String capitalizeFirstLetter({required String value}) {
  if (value.isEmpty) {
    return '';
  }

  return value[0].toUpperCase() + value.substring(1).toLowerCase();
}

void openUrl(String url) async {
  if (!await launchUrl(Uri.parse(url))) {
    Logger('Utils').debug('msg: Failed to launch $url');
  }
}

class SafeCachedNetworkImageProvider extends CachedNetworkImageProvider {
  final ImageProvider? fallbackImage;
  final int? decode;

  const SafeCachedNetworkImageProvider(
    super.url, {
    this.fallbackImage,
    this.decode,
  });

  ImageStreamCompleter load(
    CachedNetworkImageProvider key,
    ImageDecoderCallback decode,
  ) {
    try {
      return super.loadImage(key, decode);
    } catch (e) {
      if (fallbackImage != null) {
        return fallbackImage!.loadImage(fallbackImage!, decode);
      }
      // Emit an error through the ImageStream
      final errorCompleter = ErrorImageStreamCompleter();
      errorCompleter.setError(e, StackTrace.current);
      return errorCompleter;
    }
  }
}

class ErrorImageStreamCompleter extends ImageStreamCompleter {
  void setError(Object error, StackTrace stackTrace) {
    reportError(
      context: ErrorDescription('Error in ImageStreamCompleter'),
      exception: error,
      stack: stackTrace,
    );
  }
}

double calculateDistance({
  required double startLatitude,
  required double startLongitude,
  required double endLatitude,
  required double endLongitude,
}) {
  const double earthRadius = 6371; // Radius of the Earth in kilometers

  // Convert latitude and longitude to radians
  double lat1Rad = _degreesToRadians(startLatitude);
  double lon1Rad = _degreesToRadians(startLongitude);
  double lat2Rad = _degreesToRadians(endLatitude);
  double lon2Rad = _degreesToRadians(endLongitude);

  // Calculate differences
  double dLat = lat2Rad - lat1Rad;
  double dLon = lon2Rad - lon1Rad;

  // Haversine formula
  double a =
      sin(dLat / 2) * sin(dLat / 2) +
      cos(lat1Rad) * cos(lat2Rad) * sin(dLon / 2) * sin(dLon / 2);
  double c = 2 * atan2(sqrt(a), sqrt(1 - a));

  // Calculate the distance
  double distance = earthRadius * c;

  return distance;
}

// Helper function to convert degrees to radians
double _degreesToRadians(double degrees) {
  return degrees * (pi / 180);
}

String formatDate({required String isoString}) {
  // Parse the ISO string to DateTime
  DateTime dateTime = DateTime.parse(isoString);

  // Create a formatter
  final formatter = DateFormat('dd MMM, yyyy');

  // Format the date
  return formatter.format(dateTime);
}

String formatDateWithTime({required String isoString}) {
  // Parse the ISO string to DateTime
  DateTime dateTime = DateTime.parse(isoString);

  // Create a formatter
  final formatter = DateFormat('dd MMM, yyyy hh:mm a');

  // Format the date
  return formatter.format(dateTime);
}

String formatTimeRemaining(DateTime endDateTime) {
  Duration timeRemaining = endDateTime.difference(DateTime.now());

  if (timeRemaining.isNegative) {
    return '0d 0h 0m 0s';
  }

  int days = timeRemaining.inDays;
  int hours = timeRemaining.inHours.remainder(24);
  int minutes = timeRemaining.inMinutes.remainder(60);
  int seconds = timeRemaining.inSeconds.remainder(60);

  return '${days}s, ${hours}h, ${minutes}m, ${seconds}s';
}

bool hasTimeElapsed(DateTime endDateTime) {
  return DateTime.now().isAfter(endDateTime);
}

String formatTimeOnly({required String isoString}) {
  // Parse the ISO string to DateTime
  DateTime dateTime = DateTime.parse(isoString);

  // Create a formatter
  final formatter = DateFormat('hh:mm a');

  // Format the date
  return formatter.format(dateTime);
}

String formatDateAsDigit({required String isoString}) {
  // Parse the ISO string to DateTime
  DateTime dateTime = DateTime.parse(isoString);

  // Create a formatter
  final formatter = DateFormat('dd:MM:yyyy');

  // Format the date
  return formatter.format(dateTime);
}

Future<dynamic> routeTo(BuildContext context, Route<dynamic> route) {
  return Future.delayed(const Duration(milliseconds: 300), () {
    Navigator.push(context, route);
  });
}

Future<void> copyToClipboard(BuildContext context, String text) async {
  await Clipboard.setData(ClipboardData(text: text));

  // showSuccessSnackbar(
  //   color: ThemeColors.of(context).success,
  //   message: "Copied to clipboard",
  // );

  // Show a snackbar to confirm the copy action
  // ScaffoldMessenger.of(context).showSnackBar(
  //   SnackBar(
  //     content: Text('Copied to clipboard'),
  //     duration: Duration(seconds: 2),
  //   ),
  // );
}
