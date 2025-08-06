// import 'dart:async';
// import 'dart:io';
//
// import 'package:device_info_plus/device_info_plus.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter/widgets.dart';
// import 'package:foodlify/core/constants/constants.dart';
// import 'package:foodlify/core/helpers/helpers.dart';
// import 'package:foodlify/features/widgets/widgets.dart';
// import 'package:geocoding/geocoding.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:get/get.dart';
//
// DeviceService get deviceService => Get.find();
//
// class DeviceService with WidgetsBindingObserver {
//   Logger logger = Logger('DeviceService');
//
//   RxString? currentAddress = ''.obs;
//   Rx<Position?> currentPosition = Rx<Position?>(null);
//
//   static final DeviceService _cache = DeviceService._internal();
//   bool keyboardVisible = false;
//   RxString deviceType = 'Test device'.obs;
//   RxString deviceId = ''.obs;
//   RxString deviceModel = ''.obs;
//   bool inTestMode = Platform.environment['FLUTTER_TEST'] == 'true';
//
//   factory DeviceService() {
//     return _cache;
//   }
//
//   DeviceService._internal() {
//     init();
//   }
//
//   void init() {
//     logger.log('intialiazing device service...');
//     WidgetsFlutterBinding.ensureInitialized();
//     WidgetsBinding.instance.addObserver(this);
//     SystemChrome.setPreferredOrientations(
//         [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
//     getDeviceInfo();
//   }
//
//   @override
//   void didChangeAppLifecycleState(AppLifecycleState state) {
//     logger.log('AppLifecycleState: $state');
//     super.didChangeAppLifecycleState(state);
//   }
//
//   void dispose() {
//     logger.log('app disposed');
//     WidgetsBinding.instance.removeObserver(this);
//   }
//
//   @override
//   void didChangeMetrics() {
//     logger.log('metrics changed');
//     final bottomInset = WidgetsBinding.instance.window.viewInsets.bottom;
//     keyboardVisible = bottomInset > 0.0;
//     if (keyboardVisible) logger.log('keyboard is open');
//   }
//
//   Future<void> getAddressFromLatLng(Position position) async {
//     await placemarkFromCoordinates(
//             currentPosition.value!.latitude, currentPosition.value!.longitude)
//         .then((List<Placemark> placemarks) {
//       Placemark place = placemarks[0];
//       currentAddress!.value =
//           "${place.street}, ${place.subLocality} ${place.subAdministrativeArea}";
//       logger.log("Address:: ${currentAddress!.value}");
//     }).catchError((e) {
//       debugPrint(e);
//     });
//   }
//
//   Future<void> getCurrentPosition() async {
//     final hasPermission = await handleLocationPermission();
//     try {
//       if (!hasPermission) return;
//       await Geolocator.getCurrentPosition(
//               desiredAccuracy: LocationAccuracy.high)
//           .then((Position position) {
//         currentPosition.value = position;
//         getAddressFromLatLng(currentPosition.value!);
//       });
//     } catch (exception) {
//       debugPrint(exception.toString());
//     }
//   }
//
//   Future<void> getUserPosition() async {
//     try {
//       await Geolocator.getCurrentPosition(
//               desiredAccuracy: LocationAccuracy.high)
//           .then((Position position) {
//         currentPosition.value = position;
//         getAddressFromLatLng(currentPosition.value!);
//       });
//     } catch (exception) {
//       debugPrint(exception.toString());
//     }
//   }
//
//   Future<bool> handleLocationPermission() async {
//     bool serviceEnabled;
//     LocationPermission permission;
//
//     serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) {
//       bottomSnackbar(
//           // snackPosition: SnackPosition.BOTTOM,
//           message: 'Location services are disabled. Please enable the services',
//           color: surfaceBrown3);
//       return false;
//     }
//     permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied) {
//         bottomSnackbar(
//             // snackPosition: SnackPosition.BOTTOM,
//             message: 'Location permissions are denied',
//             color: surfaceBrown3);
//         return false;
//       }
//     }
//     if (permission == LocationPermission.deniedForever) {
//       bottomSnackbar(
//           // snackPosition: SnackPosition.BOTTOM,
//           message:
//               'Location permissions are permanently denied, we cannot request permissions.',
//           color: surfaceBrown3);
//       return false;
//     }
//     return true;
//   }
//
//   // final String type;
//   // final String token;
//   // final String deviceModel;
//   // final String deviceOs;
//   // RxString deviceModel = "".obs;
//
//   Future<String> getDeviceInfo() async {
//     DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
//     logger.log("Getting device info");
//     logger.log("deviceType : $deviceType");
//
//     if (Platform.isAndroid) {
//       AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
//       deviceId.value = androidInfo.id;
//       deviceModel.value = androidInfo.model;
//       logger.log("Device info:: ${androidInfo.data.toString()}");
//       deviceType.value = 'Android';
//     } else if (Platform.isIOS) {
//       IosDeviceInfo iOSinfo = await deviceInfo.iosInfo;
//       deviceId.value = iOSinfo.identifierForVendor!;
//       deviceModel.value = iOSinfo.model;
//       logger.log("Device info:: ${iOSinfo.data.toString()}");
//       deviceType.value = 'iOS';
//     } else if (Platform.isLinux) {
//       LinuxDeviceInfo linuxInfo = await deviceInfo.linuxInfo;
//       deviceId.value = linuxInfo.machineId!;
//       deviceType.value = 'Linux';
//       logger.log(linuxInfo.data.toString());
//     } else if (Platform.isMacOS) {
//       MacOsDeviceInfo macOsInfo = await deviceInfo.macOsInfo;
//       deviceType.value = 'MacOS';
//       logger.log(macOsInfo.data.toString());
//     } else if (Platform.isWindows) {
//       WindowsDeviceInfo info = await deviceInfo.windowsInfo;
//       logger.log(info.data.toString());
//       deviceType.value = 'Windows';
//     }
//     return deviceType.value;
//   }
// }
