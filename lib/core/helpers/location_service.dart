// import 'dart:async';
// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
// import 'package:foodlify/core/helpers/helpers.dart';
// import 'package:foodlify/core/helpers/theme/theme_colors.dart';
// import 'package:foodlify/core/widgets/widget.dart';
// // import 'package:foodlify/features/geo_location/data/model/models.dart';
// // import 'package:foodlify/features/geo_location/presentation/location_permission_denied.dart';
// // import 'package:foodlify/features/widgets/widgets.dart';
// import 'package:geocoding/geocoding.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:get/get.dart';
// import 'package:location/location.dart' as lo;
// import 'package:http/http.dart' as http;
//
// LocationService get locationService => Get.find();
//
// class LocationService {
//   Logger logger = Logger('LocationService');
//
//   RxString? currentAddress = ''.obs;
//   Rx<Position?> currentPosition = Rx<Position?>(null);
//
//   Future<void> openPhoneSettings() async {
//     var data = await Geolocator.openLocationSettings();
//     logger.log("value>> $data");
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
//   Future<bool> getCurrentPosition(BuildContext context) async {
//     final hasPermission = await handleLocationPermission(context);
//     if (!hasPermission) return false;
//
//     try {
//       Position position = await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.high,
//       );
//
//       currentPosition.value = position;
//       logger.log("User's position: $position");
//
//       getAddressFromLatLng(position);
//       return true;
//     } catch (exception) {
//       debugPrint("Error getting location: $exception");
//       return false;
//     }
//   }
//
//   void monitorLocationService(BuildContext context) {
//     Geolocator.getServiceStatusStream().listen((ServiceStatus status) {
//       if (status == ServiceStatus.disabled) {
//         logger.log("Location service was turned off.");
//         Future.delayed(Duration.zero, () {
//           Navigator.push(
//             context,
//             createRoute(const LocationPermissionDenied(), TransitionType.slideUp),
//           );
//         });
//       }
//     });
//   }
//
//   Future<bool> handleLocationPermission(BuildContext context) async {
//     bool serviceEnabled;
//     LocationPermission permission;
//
//     serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) {
//       // showSuccessSnackbar(
//       //     snackPosition: SnackPosition.BOTTOM,
//       //     message: 'Location services are disabled. Please enable the services',
//       //     color: grey4);
//       bottomSnackbar(
//           message: 'Location services are disabled. Please enable the services',
//           color: ThemeColors.of(context).surfaceBrown3);
//       return false;
//     }
//     permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied) {
//         // showSuccessSnackbar(
//         //     snackPosition: SnackPosition.BOTTOM,
//         //     message: 'Location permissions are denied',
//         //     color: grey4);
//         bottomSnackbar(
//             message: 'Location permissions are denied',
//             color: ThemeColors.of(context).surfaceBrown3);
//         return false;
//       }
//     }
//     if (permission == LocationPermission.deniedForever) {
//       // showSuccessSnackbar(
//       //     snackPosition: SnackPosition.BOTTOM,
//       //     message:
//       //         'Location permissions are permanently denied, we cannot request permissions.',
//       //     color: grey4);
//       bottomSnackbar(
//           message:
//               'Location permissions are permanently denied, we cannot request permissions.',
//           color: ThemeColors.of(context).surfaceBrown3);
//       return false;
//     }
//     return true;
//   }
//
//   Future<bool> requestDeviceLocationPermission() async {
//     lo.Location location = lo.Location();
//     lo.PermissionStatus permissionGranted = await location.hasPermission();
//
//     if (permissionGranted == lo.PermissionStatus.denied) {
//       bool? allowLocation = await showLocationPermissionDialog();
//       if (allowLocation == false) return false;
//
//       permissionGranted = await location.requestPermission();
//       if (permissionGranted != lo.PermissionStatus.granted) return false;
//     }
//
//     return true;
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
//   final String apiKey = "AIzaSyD_3pPYwqjifuJDPS75az1VTGFduH7axwc";
//   String type = "(regions)";
//   String component = "country:ng";
//
//   Future<List<AutocompletePrediction>> fetchPlacesSuggestions(
//       {required String input}) async {
//     final String url =
//         'https://maps.googleapis.com/maps/api/place/autocomplete/json?input=$input&components=$component&key=$apiKey';
//
//     // final response = await ApiService.getData(url);
//     final response = await http.get(Uri.parse(url));
//
//     try {
//       if (response.statusCode == 200 || response.statusCode == 201) {
//         logger.log("Good Result ${response.body.toString()}");
//
//         PlaceAutocompleteResponse autocompleteResponse =
//             PlaceAutocompleteResponse.parseAutocompleteResult(response.body);
//         final List<AutocompletePrediction> predictions =
//             autocompleteResponse.predictions!;
//
//         return predictions;
//         // final List predictions = jsonDecode(response.body)['predictions'];
//         //  return predictions.map((p) => PlaceSuggestion.fromJson(p)).toList();
//
//         // return predictions.map((p) => p['description'].toString()).toList();
//       } else {
//         logger.log("Bad Result** ${response.body.toString()}");
//         return [];
//       }
//     } catch (e) {
//       logger.log("$e Exception Result** ${response.body.toString()}");
//       throw Exception('$e Failed to load predictions');
//     }
//   }
//
//   Future<GeoLocationModel?> fetchPlaceDetails({required String placeId}) async {
//     final String url =
//         'https://maps.googleapis.com/maps/api/place/details/json?placeid=$placeId&key=$apiKey';
//
//     try {
//       final response = await http.get(
//         Uri.parse(url),
//       );
//
//       if (response.statusCode == 200) {
//         final json = jsonDecode(response.body);
//         final result = json['result'];
//         if (result != null) {
//           final location = result['geometry']['location'];
//           logger.log("gotten result:: $result $location");
//
//           return GeoLocationModel(
//             latitude: location['lat']!,
//             longitude: location['lng']!,
//             formattedAddress: result['formatted_address'] as String,
//           );
//           //  {
//           //   'latitude': location['lat'],
//           //   'longitude': location['lng'],
//           //   'formatted_address': result['formatted_address'],
//           // };
//         }
//       } else {
//         // Handle the error
//         logger.log("Failed to load place details");
//       }
//       return null;
//     } catch (e) {
//       logger.log("Exception $e");
//     }
//     return null;
//   }
// }
