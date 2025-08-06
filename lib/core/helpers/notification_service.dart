// import 'package:foodlify/features/order_or_cart/presentation/order_summary.dart';
// import 'package:foodlify/features/payment_checkout/presentation/payment_checkout_page.dart';
// import 'package:foodlify/features/products_or_category/presentation/promotion_page.dart';
// import 'package:foodlify/features/vendor/presentation/vendor_page.dart';
// import 'package:get/get.dart';
//
// import '../../features/notification/presentation/notification_page.dart';
// import 'logger.dart';
// import 'package:onesignal_flutter/onesignal_flutter.dart';
//
//
// class NotificationService {
//   Logger logger = Logger('NotificationService');
//
//   // var walletController = Get.put(WalletController());
//   // var cartController = Get.put(CartController());
//   // var orderController = Get.put(OrderController());
//
//   Future<void> init() async {
//     // Initialize OneSignal first
//
//     OneSignal.initialize("71d5223d-6150-41c0-ba0c-3252b5e15089");
//
//     OneSignal.Notifications.removeForegroundWillDisplayListener((event) {});
//     OneSignal.Notifications.addForegroundWillDisplayListener((event) async {
//       var data = event.notification.additionalData;
//       logger.log(
//           "One signal forgrround notification:: ${event.notification.additionalData}");
//
//       // if (data?.containsKey("orderId") ?? false) {
//         // await orderController.getActiveOrder();
//       // }
//     });
//     OneSignal.Notifications.addClickListener((event) {
//       var data = event.notification.additionalData;
//       logger.log('print ${data!} ');
//       if (data.containsKey("orderId")) {
//         Get.to(() => OrderSummary(orderId: data['orderId']));
//       } else if (data.containsKey("advert")) {
//         var adKey = data['advert'];
//         if (adKey["type"] == "EXTERNAL") {
//           Get.to(
//             () => PaymentCheckoutPage(
//               isFromNotification: true,
//               url: adKey["url"] ?? "www.foodlify.com",
//             ),
//           );
//         } else if (adKey["type"] == "PRODUCT") {
//           Get.to(
//             () => PromotionPage(
//               productId: adKey["id"] ?? "",
//             ),
//           );
//         } else {
//           Get.to(
//             () => VendorPage(
//               vendorId: adKey["id"] ?? "",
//             ),
//           );
//         }
//         // else route to notification Page
//       } else if (data.containsKey("notification")) {
//         Get.to(() => const NotificationsPage(
//             // id: event.notification.additionalData!['orderId']
//             ));
//       }
//
//       // .toString()
//       // .contains('order')
//       // ? Get.to(OrderSummary(
//       //     orderId: event.notification.additionalData!['orderId']))
//       // : Get.to(NotificationsPage(
//       //     // id: event.notification.additionalData!['orderId']
//       //     ));
//
//       // Extract the additional data from the notification
//       // Extract the additional data from the notification
//       // Map<Object?, Object?> additionalData =
//       //     event.notification.additionalData ?? {};
//
//       // // Convert additionalData to Map<String, dynamic>
//       // Map<String, dynamic> convertedMap =
//       //     Map<String, dynamic>.from(additionalData);
//
//       // print(convertedMap); // For debugging
//
//       // Now you can pass the convertedMap to your TrackOrder widget
//       //Get.to(TrackOrder(body: convertedMap));
//     });
//
//     // Set debug level if needed (optional)
//     OneSignal.Debug.setLogLevel(OSLogLevel.verbose);
//
//     // Instead of immediately requesting permission, show an in-app prompt first
//     // await handleNotificationPermission();
//   }
//
//   Future<bool> handleNotificationPermission() async {
//     try {
//       // Check current permission status
//       final deviceState = OneSignal.User.pushSubscription.optedIn!;
//
//       if (deviceState == false) {
//         // Show custom in-app dialog first
//         // final bool userAccepted = await showCustomPermissionDialog();
//
//         // if (userAccepted) {
//         // Only request system permission if user accepts in-app prompt
//         final permission =
//             await OneSignal.Notifications.requestPermission(true);
//         logger.log("User permission status:: $permission");
//         if (permission == true) {
//           return true;
//         } else {
//           return false;
//         }
//         // }
//       } else {
//         return true;
//       }
//     } catch (e) {
//       logger.log("Error handling notification permission: $e");
//       return false;
//     }
//   }
//
//   // Future<bool> showCustomPermissionDialog() async {
//   //   // Implement your custom dialog here
//   //   return await showDialog(
//   //     context: navigatorKey.currentContext!, // You'll need a GlobalKey<NavigatorState>
//   //     barrierDismissible: false,
//   //     builder: (BuildContext context) {
//   //       return AlertDialog(
//   //         title: Text('Enable Notifications'),
//   //         content: Text(
//   //           'Would you like to receive notifications to stay updated with the latest information?'
//   //         ),
//   //         actions: [
//   //           TextButton(
//   //             child: Text('Not Now'),
//   //             onPressed: () => Navigator.of(context).pop(false),
//   //           ),
//   //           TextButton(
//   //             child: Text('Enable'),
//   //             onPressed: () => Navigator.of(context).pop(true),
//   //           ),
//   //         ],
//   //       );
//   //     }
//   //   ) ?? false;
//   // }
// }
