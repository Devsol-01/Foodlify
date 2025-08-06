// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:foodlify/features/widgets/widgets.dart';
// import 'package:gallery_saver_plus/gallery_saver.dart';
// // import 'package:gallery_saver_updated/gallery_saver.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:screenshot/screenshot.dart';
// import 'package:share_plus/share_plus.dart';
//
// class ReceiptDownloadService {
//   final ScreenshotController screenshotController = ScreenshotController();
//
//   Future<void> downloadReceipt({
//     required Widget receiptWidget,
//     required String fileName,
//   }) async {
//     try {
//       // Request storage permission
//       final permission = await _requestStoragePermission();
//       if (!permission) {
//         throw Exception('Storage permission denied');
//       }
//
//       // Capture the receipt widget as image
//       final Uint8List imageBytes =
//           await screenshotController.captureFromWidget(
//         receiptWidget,
//         delay: const Duration(milliseconds: 10),
//       );
//
//       // Get the download directory
//       final directory = await _getDownloadDirectory();
//       final filePath = '${directory.path}/$fileName.png';
//
//       // Save the file
//       final file = File(filePath);
//       await file.writeAsBytes(imageBytes);
//
//       // Save to gallery
//       // await GallerySaver.saveImage(filePath);
//       GallerySaver.saveImage(filePath);
//
//       // .then((String path) {
//       //     // setState(() {
//       //     //   firstButtonText = 'image saved!';
//       //     // });
//       //   });
//
//       // Show success message
//       showSuccessSnackbar(
//           message: 'Receipt downloaded successfully', color: Colors.green);
//     } catch (e) {
//       showErrorSnackbar(message: 'Failed to download receipt: ${e.toString()}');
//       rethrow;
//     }
//   }
//
//   Future<void> shareReceipt() async {
//   final bytes = await screenshotController.capture();
//   final temp = await getTemporaryDirectory();
//   final path = '${temp.path}/receipt.png';
//   File(path).writeAsBytesSync(bytes!);
//
//   await Share.shareXFiles([XFile(path)], text: 'My Receipt');
// }
//
//   Future<bool> _requestStoragePermission() async {
//     if (Platform.isIOS) return true;
//
//     final status = await Permission.storage.status;
//     if (status.isGranted) return true;
//
//     final result = await Permission.storage.request();
//     return result.isGranted;
//   }
//
//   Future<Directory> _getDownloadDirectory() async {
//     if (Platform.isAndroid) {
//       return Directory('/storage/emulated/0/Download');
//     }
//     // For iOS, we'll use the documents directory
//     return await getApplicationDocumentsDirectory();
//   }
//
//
// }
