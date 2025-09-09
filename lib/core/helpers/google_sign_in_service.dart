// import 'dart:io';
// import 'dart:math';
//
// import 'package:foodlify/core/helpers/helpers.dart';
// import 'package:get/get.dart';
// import 'package:google_sign_in/google_sign_in.dart';
// import 'package:crypto/crypto.dart';
// import 'package:jwt_decoder/jwt_decoder.dart';
// import 'dart:convert';
//
// import 'package:sign_in_with_apple/sign_in_with_apple.dart';
//
// GoogleSignInService get googleSignInService => Get.find();
//
// class GoogleSignInService {
//   Logger logger = Logger("GoogleSignInService");
//
//   Future<Map<String, dynamic>>? signInWithGoogle() async {
//     try {
//       final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
//
//       if (googleUser == null) {
//         // Google sign-in canceled
//         return {};
//       }
//
//       final GoogleSignInAuthentication googleAuth =
//           await googleUser.authentication;
//
//       final String fullName = googleUser.displayName!;
//       final String email = googleUser.email;
//       final String googleAccessToken = googleAuth.accessToken!;
//       final String googleId = googleUser.id;
//       final String image = googleUser.photoUrl!;
//
//       logger.log("Google credentials: $email $googleAccessToken $googleId");
//
//       return {
//         "fullName": fullName,
//         "email": email,
//         "googleAccessToken": googleAccessToken,
//         "googleId": googleId,
//         "image": image,
//       };
//     } catch (e) {
//       final message = handleExceptionWithMessage(e);
//       throw message;
//       // rethrow;
//     }
//   }
//
//   String generateNonce([int length = 32]) {
//     const charset =
//         '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
//     final random = Random.secure();
//     return List.generate(length, (_) => charset[random.nextInt(charset.length)])
//         .join();
//   }
//
//   String sha256ofString(String input) {
//     final bytes = utf8.encode(input);
//     final digest = sha256.convert(bytes);
//     return digest.toString();
//   }
//
//   Future<Map<String, dynamic>> signInWithApple() async {
//   try {
//     // Configuration constants
//     const String clientID = 'com.qtss.foodlify-service';
//     const String redirectURL = 'https://scrawny-familiar-soul.glitch.me/callbacks/sign_in_with_apple';
//
//     // Generate a random string to use as a nonce
//     final rawNonce = generateNonce();
//     final nonce = sha256ofString(rawNonce);
//
//     // Fetch existing Apple credentials from local storage
//     final existingAppleCred = await storageService.fetch("user_apple_details");
//
//     // Perform Apple Sign In
//     final appleCredential = await SignInWithApple.getAppleIDCredential(
//       scopes: [
//         AppleIDAuthorizationScopes.email,
//         AppleIDAuthorizationScopes.fullName,
//       ],
//       nonce: Platform.isIOS ? nonce : null,
//       webAuthenticationOptions: Platform.isIOS
//           ? null
//           : WebAuthenticationOptions(
//               clientId: clientID,
//               redirectUri: Uri.parse(redirectURL),
//             ),
//     );
//
//     // Check if the current identityToken matches the stored one
//     if (existingAppleCred != null &&
//         existingAppleCred['appleUserId'] == appleCredential.userIdentifier) {
//       // Use stored credentials if identity token matches
//       logger.log('Using stored Apple credentials');
//       return {
//         "fullName": existingAppleCred['firstName'] + ' ' + existingAppleCred['lastName'],
//         "email": existingAppleCred['email'] ?? '',
//         "appleIdToken": existingAppleCred['identityToken'],
//         "appleUserId": existingAppleCred['appleUserId'],
//       };
//     }
//
//     // If no existing credentials or token doesn't match, store new credentials
//     final Map<String, dynamic> newAppleCredentials = {
//       "authorizationCode": appleCredential.authorizationCode,
//       "identityToken": appleCredential.identityToken,
//       "firstName": appleCredential.givenName ?? "NAN",
//       "lastName": appleCredential.familyName ?? "NAN",
//       "email": appleCredential.email ?? "",
//       "appleUserId": appleCredential.userIdentifier,
//     };
//
//     // Store new credentials
//     await storageService.insert("user_apple_details", newAppleCredentials);
//
//     // Prepare return data
//     final String fullName =
//         '${appleCredential.givenName ?? ''} ${appleCredential.familyName ?? ''}'.trim();
//
//     logger.log(
//         "New Apple credentials: $fullName ${appleCredential.email} ${appleCredential.identityToken} ${appleCredential.userIdentifier}");
//
//     return {
//       "fullName": fullName,
//       "email": appleCredential.email,
//       "appleIdToken": appleCredential.identityToken,
//       "appleUserId": appleCredential.userIdentifier,
//     };
//   } catch (e) {
//     logger.log('Error during Apple Sign In: $e');
//     final message = handleExceptionWithMessage(e);
//     throw message;
//   }
// }
//
//   Future<Map<String, dynamic>> signInWithApple1() async {
//     // Generate a random string to use as a nonce
//     final rawNonce = generateNonce();
//     final nonce = sha256ofString(rawNonce);
//
//     try {
//       // You have to put your service id here which you can find in previous steps
//       /// or in the following link: https://developer.apple.com/account/resources/identifiers/list/serviceId
//       String clientID = 'com.qtss.foodlify-service';
//
//       /// Now you have to put the redirectURL which you received from Glitch Server
//       /// make sure you only copy the part till "https://<GLITCH PROVIDED UNIQUE NAME>.glitch.me/"
//       /// and append the following part to it "callbacks/sign_in_with_apple"
//       ///
//       /// It will look something like this
//       /// https://<GLITCH PROVIDED UNIQUE NAME>.glitch.me/callbacks/sign_in_with_apple
//       String redirectURL =
//           'https://scrawny-familiar-soul.glitch.me/callbacks/sign_in_with_apple';
//       // Request credential for the currently signed in Apple account
//       final appleCredential = await SignInWithApple.getAppleIDCredential(
//         scopes: [
//           AppleIDAuthorizationScopes.email,
//           AppleIDAuthorizationScopes.fullName,
//         ],
//         nonce: Platform.isIOS ? nonce : null,
//
//         /// We are providing Web Authentication for Android Login,
//         /// Android uses web browser based login for Apple.
//         webAuthenticationOptions: Platform.isIOS
//             ? null
//             : WebAuthenticationOptions(
//                 clientId: clientID,
//                 redirectUri: Uri.parse(redirectURL),
//               ),
//       );
//       var userAppleCred = await storageService.fetch("user_apple_details");
//       if (userAppleCred == null) {
//         // save the user's apple credtials to local storage
//         await storageService.insert("user_apple_details", {
//           "authorizationCode": appleCredential.authorizationCode,
//           "identityToken": appleCredential.identityToken,
//           "firstName": appleCredential.givenName ?? "NAN",
//           "lastName": appleCredential.familyName ?? "NAN",
//         });
//       }
//
//       // check if the identityToken in the storage is the same as the current identityToken
//
//       final payload = {
//         "authorizationCode": appleCredential.authorizationCode,
//         "platform": Platform.isIOS ? "ios" : "android",
//         "firstName": appleCredential.givenName,
//         "lastName": appleCredential.familyName
//       };
//
//       logger.log("appleCredential: ${payload.toString()}");
//
//       // // Create an OAuthCredential
//       // final oauthCredential = OAuthProvider("apple.com").credential(
//       //   idToken: appleCredential.identityToken,
//       //   rawNonce: Platform.isIOS ? rawNonce : null,
//       //   accessToken: Platform.isIOS ? null : appleCredential.authorizationCode,
//       // );
//
//       /// Once you are successful in generating Apple Credentials,
//       /// We pass them into the Firebase function to finally sign in.
//       // Sign in to Firebase with the Apple OAuth credential
//       // final authResult =
//       //     await FirebaseAuth.instance.signInWithCredential(oauthCredential);
//       // logger.log(msg)
//       // final firebaseUser = authResult.user;
//
//       // if (firebaseUser == null) {
//       //   throw Exception('Firebase user is null');
//       // }
//
//       // Extracting user details
//       final String fullName =
//           '${appleCredential.givenName ?? ''} ${appleCredential.familyName ?? ''}'
//               .trim();
//       final String? email = appleCredential.email;
//       final String? appleIdToken = appleCredential.identityToken;
//       final String? appleUserId = appleCredential.userIdentifier;
//
//       logger.log(
//           "Apple credentials: $fullName $email $appleIdToken $appleUserId");
//
//       return {
//         "fullName": fullName,
//         "email": email,
//         "appleIdToken": appleIdToken,
//         "appleUserId": appleUserId,
//       };
//     } catch (e) {
//       logger.log('Error during Apple Sign In: $e');
//       final message = handleExceptionWithMessage(e);
//       throw message;
//     }
//   }
//
//   void decodeAppleIdentityToken(String identityToken) {
//     try {
//       // Decode the JWT token
//       Map<String, dynamic> decodedToken = JwtDecoder.decode(identityToken);
//
//       print('Decoded Token Details:');
//       print('Issuer: ${decodedToken['iss']}');
//       print('Subject (User ID): ${decodedToken['sub']}');
//       print('Email: ${decodedToken['email']}');
//       print('Full Token: $decodedToken');
//     } catch (e) {
//       print('Error decoding token: $e');
//     }
//   }
//
// // Helper function to generate a random nonce
// //   String generateNonce([int length = 32]) {
// //     final charset =
// //         '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
// //     final random = Random.secure();
// //     return List.generate(length, (_) => charset[random.nextInt(charset.length)])
// //         .join();
// //   }
//
// // // Helper function to calculate SHA256 hash
// //   String sha256ofString(String input) {
// //     final bytes = utf8.encode(input);
// //     final digest = sha256.convert(bytes);
// //     return digest.toString();
// //   }
// }
