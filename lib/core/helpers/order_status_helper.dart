import 'package:flutter/material.dart';
import 'package:foodlify/core/constants/colors.dart';

class OrderStatusHelper {
  static final _statusMap = {
    'PENDING': const OrderStatusInfo(
        text: 'Cancel Order',
        textColor: error,
        canCancel: true,
        buttonColor: primaryColor),
    'PROCESSING': const OrderStatusInfo(
        text: 'Order in Process',
        textColor: Colors.green,
        canCancel: false,
        buttonColor: successColor),
    'READY': const OrderStatusInfo(
        text: 'Order Ready',
        textColor: Colors.green,
        canCancel: false,
        buttonColor: successColor),
    'ON_DELIVERY': const OrderStatusInfo(
        text: 'Order On Delivery',
        textColor: Colors.green,
        canCancel: false,
        buttonColor: successColor),
    // Add more statuses as needed
  };

  static Type get context => BuildContext;

  static OrderStatusInfo getOrderStatusInfo(
    String status,
  ) {
    return _statusMap[status.toUpperCase()] ??
        OrderStatusInfo(
            text: status,
            textColor: Colors.grey,
            canCancel: false,
            buttonColor: Colors.grey
            // context: context
            );
  }
}

class OrderStatusInfo {
  final String text;
  final Color textColor;
  final Color buttonColor;
  final bool canCancel;
  // final BuildContext context;

  const OrderStatusInfo({
    required this.text,
    required this.textColor,
    required this.buttonColor,
    required this.canCancel,
    // required this.context
  });
}
