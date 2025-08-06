// import 'dart:convert';
//
// import 'package:foodlify/core/helpers/helpers.dart';
// import 'package:foodlify/core/navigators/navigator.dart';
// import 'package:get/get.dart';
// import 'package:http/http.dart' as http;
// import 'package:jwt_decoder/jwt_decoder.dart';
//
// import '../../features/auth/data/model/login_response_model.dart';
//
// ApiService get apiService => Get.find();
//
// var _client = http.Client();
// bool _isRefreshing = false;
// // String publicHost = ""; // Test
// // String publicHost = "https://foodlifybackend.onrender.com/api/v2/"; // Live
// // String publicHost = "https://foodlify-backend-v2.onrender.com/api/v2/"; // Live
// String publicHost =
//     "https://foodlify-backend-v2-966541614788.us-central1.run.app/api/v2/"; // Live
//
// // String sdkBaseUrl = ""; // Test
// String sdkBaseUrl = ""; // Live
// Logger logger = Logger("ApiService");
//
// // Queue to store requests that are waiting for token refresh
// final List<Future Function()> _requestsQueue = [];
//
// // Helper method to process response
// Future<T> processResponse<T>(
//   http.Response response,
//   T Function(Map<String, dynamic>) fromJson,
// ) async {
//   if (response.statusCode == 200 || response.statusCode == 201) {
//     final jsonResponse = json.decode(response.body);
//     return fromJson(jsonResponse);
//   }
//   throw ApiException(
//       statusCode: response.statusCode, message: response.body, data: "");
// }
//
// class ApiService {
//   // api helper methods
//
//   static Uri _buildUrl(String endpoint) {
//     final apiPath = "$publicHost$endpoint";
//     return Uri.parse(apiPath);
//   }
//
//   static Map<String, String> _buildHeaders(String? token) {
//     return {
//       "Content-Type": "application/json",
//       "Accept": "*/*",
//       if (token != null && token.isNotEmpty) 'Authorization': "Bearer $token",
//     };
//   }
//
//   static Future<bool> _shouldRefreshToken(String? token) async {
//     if (token == null || token.isEmpty) return false;
//     try {
//       return JwtDecoder.isExpired(token);
//     } catch (e) {
//       logger.log("Error checking token expiration: $e");
//       return false;
//     }
//   }
//
//   static Future<void> _refreshToken() async {
//     if (_isRefreshing) {
//       // Wait for the ongoing refresh to complete
//       await Future.doWhile(() async {
//         await Future.delayed(const Duration(milliseconds: 100));
//         return _isRefreshing;
//       });
//       return;
//     }
//
//     _isRefreshing = true;
//     try {
//       final response = await _client.post(
//         _buildUrl("user-auth/refresh-token"),
//         headers: _buildHeaders(userService.userToken?.value.refresh),
//       );
//
//       if (response.statusCode == 200 || response.statusCode == 201) {
//         final jsonResponse = json.decode(response.body);
//         final tokens = Tokens.fromRawJson(jsonResponse);
//         await userService.saveUserTokens(tokens);
//       } else {
//         // Handle failed refresh - might need to logout user
//         // await userService.logout();
//         routeService.offAllNamed(RouteName.loginScreen);
//         throw Exception("Failed to refresh token");
//       }
//     } finally {
//       _isRefreshing = false;
//     }
//   }
//
//   static Future<T> _executeWithRetry<T>({
//     required Future<T> Function(String token) operation,
//     int maxRetries = 1,
//   }) async {
//     String? token = userService.userToken?.value.access;
//
//     for (int attempt = 0; attempt <= maxRetries; attempt++) {
//       try {
//         if (await _shouldRefreshToken(token)) {
//           await _refreshToken();
//           token = userService.userToken?.value.access;
//         }
//
//         return await operation(token ?? '');
//       } on TokenExpiredException {
//         if (attempt == maxRetries) rethrow;
//         await _refreshToken();
//         token = userService.userToken?.value.access;
//       }
//     }
//
//     throw Exception("Max retries exceeded");
//   }
//
//   static void _validateResponse(http.Response response) {
//     if (response.statusCode == 401) {
//       throw TokenExpiredException();
//     }
//     if (response.statusCode == 400) {
//       throw ApiException(
//           statusCode: response.statusCode, message: response.body, data: "");
//     }
//   }
//
//   // request methods
//
//   // Get
//   static Future<http.Response> getDataWithAuth({
//     required String endpoint,
//   }) async {
//     return _executeWithRetry(
//       operation: (token) async {
//         logger.log("GET REQUEST:: $endpoint $token");
//         final response = await _client.get(
//           _buildUrl(endpoint),
//           headers: _buildHeaders(token),
//         );
//
//         _validateResponse(response);
//         return response;
//       },
//     );
//   }
//
//   // Post
//   static Future<http.Response> postDataWithAuth({
//     required String endpoint,
//     dynamic body,
//   }) async {
//     return _executeWithRetry(
//       operation: (token) async {
//         logger.log("POST DATA:: $endpoint: $body");
//
//         // Ensure body is not double-encoded
//         final encodedBody = body is String ? body : json.encode(body);
//
//         // Log the actual request details for debugging
//         logger.log("Request Headers: ${_buildHeaders(token)}");
//         logger.log("Request Body: $encodedBody");
//
//         final response = await _client.post(
//           _buildUrl(endpoint),
//           body: encodedBody,
//           headers: _buildHeaders(
//               userService.userToken?.value.access), // Get fresh token
//         );
//
//         // Log response for debugging
//         logger.log("Response Status Code: ${response.statusCode}");
//         logger.log("Response Body: ${response.body}");
//
//         _validateResponse(response);
//         return response;
//       },
//     );
//   }
//
//   // Put
//   static Future<http.Response> putDataWithAuth({
//     required String endpoint,
//     dynamic body,
//   }) async {
//     return _executeWithRetry(
//       operation: (token) async {
//         logger.log("PUT DATA:: $endpoint: $body");
//
//         final encodedBody = body is String ? body : json.encode(body);
//
//         // Log the actual request details for debugging
//         logger.log("Request Headers: ${_buildHeaders(token)}");
//         logger.log("Request Body: $encodedBody");
//         final response = await _client.put(
//           _buildUrl(endpoint),
//           body: encodedBody,
//           headers: _buildHeaders(token),
//         );
//
//         _validateResponse(response);
//         return response;
//       },
//     );
//   }
//
//   // Delete
//   static Future<http.Response> deleteDataWithAuth({
//     required String endpoint,
//     dynamic body, // Make it optional by not requiring it
//   }) async {
//     return _executeWithRetry(
//       operation: (token) async {
//         logger.log("DELETE DATA:: $endpoint: $body");
//
//         final response = await _client.delete(
//           _buildUrl(endpoint),
//           headers: _buildHeaders(token),
//           // Only include body if it's not null
//           body:
//               body != null ? (body is String ? body : json.encode(body)) : null,
//         );
//
//         _validateResponse(response);
//         return response;
//       },
//     );
//   }
//
//   /// Make a get request
//   static Future<http.Response> getData(var endpoint) async {
//     // String? tenantId = await storage.read(key: "authID");
//     logger.log("GET REQUEST:: $endpoint:");
//     var response = await _client.get(_buildUrl(endpoint),
//         headers: {"Content-Type": "application/json", "Accept": "*/*"});
//     return response;
//   }
//
//   /// Make a get request
//   static Future<http.Response> getDataNoHeader(var endpoint) async {
//     var response = await _client.get(_buildUrl(endpoint),
//         headers: {"Content-Type": "application/json"});
//     return response;
//   }
//
//   /// Post data
//   static Future<http.Response> postData(
//       {required String endpoint, var body}) async {
//     // String? tenantId = await storage.read(key: "tenantID");
//     logger.log("POST DATA:: $endpoint: $body");
//     var response = await _client.post(_buildUrl(endpoint),
//         body: body,
//         headers: {"Content-Type": "application/json", "Accept": "*/*"});
//     return response;
//   }
//
//   static Future<http.Response> postDataWithAuth1({
//     required String endpoint,
//     var body,
//     String? token,
//   }) async {
//     // #TODO: Test this code first
//     // String yourToken = userService.user?.value.tokens?.access ?? "";
//     // bool hasExpired = JwtDecoder.isExpired(yourToken);
//     // if (!hasExpired) {
//     //   logger.log("Getting refresh token::");
//     //   final res = await getDataWithAuth(endpoint: "user-auth/refresh-token");
//
//     //   if (res.statusCode == 200 || res.statusCode == 201) {
//     //     var jsonResponse = json.decode(res.body);
//
//     //     final Tokens tokens = Tokens.fromRawJson(jsonResponse);
//
//     //     // final refreshToken = jsonResponse['data'];
//     //     await userService.saveUserTokens(tokens);
//     //     // return postDataWithAuth(
//     //     //     endpoint: endpoint, body: body, token: refreshToken);
//     //     // } else {
//     //     //   throw Exception("Failed to refresh token");
//     //     // }
//     //   }
//     // }
//
// // whichever, still deliberating if i should just cal the token here than passing it whenever i call this method
//     var userToken = token ?? userService.userToken?.value.access ?? "";
//
//     logger.log("POST DATA:: $endpoint: $body");
//     var response =
//         await _client.post(_buildUrl(endpoint), body: body, headers: {
//       "Content-Type": "application/json",
//       "Accept": "*/*",
//       'Authorization': "Bearer $userToken"
//     });
//     return response;
//   }
//
//   static Future<http.Response> putDataWithAuth1({
//     required String endpoint,
//     var body,
//     String? token,
//   }) async {
//     // String? tenantId = await storage.read(key: "tenantID");
//
//     // #TODO: Test this code first
//     // String yourToken = userService.user?.value.tokens?.access ?? "";
//     // bool hasExpired = JwtDecoder.isExpired(yourToken);
//     // if (!hasExpired) {
//     //   logger.log("Getting refresh token::");
//     //   final res = await getDataWithAuth(endpoint: "user-auth/refresh-token");
//
//     //   if (res.statusCode == 200 || res.statusCode == 201) {
//     //     var jsonResponse = json.decode(res.body);
//
//     //     final Tokens tokens = Tokens.fromRawJson(jsonResponse);
//
//     //     // final refreshToken = jsonResponse['data'];
//     //     await userService.saveUserTokens(tokens);
//     //     // return postDataWithAuth(
//     //     //     endpoint: endpoint, body: body, token: refreshToken);
//     //     // } else {
//     //     //   throw Exception("Failed to refresh token");
//     //     // }
//     //   }
//     // }
//
// // whichever, still deliberating if i should just cal the token here than passing it whenever i call this method
//     var userToken = token ?? userService.userToken?.value.access ?? "";
//
//     logger.log("POST DATA:: $endpoint: $body");
//     var response = await _client.put(_buildUrl(endpoint), body: body, headers: {
//       "Content-Type": "application/json",
//       "Accept": "*/*",
//       'Authorization': "Bearer $userToken"
//     });
//     return response;
//   }
//
//   /// Delete data
//   static Future<http.Response> deleteData(var endpoint) async {
//     // String? tenantId = await storage.read(key: "authID");
//     var response = await _client.delete(_buildUrl(endpoint), headers: {
//       // "tenant": tenantId!,
//
//       "Content-Type": "application/json",
//       "Accept": "*/*"
//     });
//     return response;
//   }
//
//   /// Update Data with Auth
//   static Future<http.Response> getDataWithAuth1(
//       {required String endpoint}) async {
//     // String? token = await storage.read(key: "token");
//     // String? tenantID = await storage.read(key: "authID");
//     logger.log("Token:: ${userService.userToken?.value.access}");
//     logger.log("GET REQUEST:: $endpoint");
//     var response = await _client.get(_buildUrl(endpoint), headers: {
//       "Content-Type": "application/json",
//       // "Authorization": 'Bearer $token',
//       "Authorization": 'Bearer ${userService.userToken?.value.access ?? ""}',
//       "Accept": "*/*"
//     });
//     return response;
//   }
//
//   /// Update Data with Auth
//   static Future<http.Response> deleteDataWithAuth1({
//     required String endpoint,
//     var body,
//   }) async {
//     // String? token = await storage.read(key: "token");
//     // String? tenantID = await storage.read(key: "authID");
//     var userToken = userService.userToken!.value.access!;
//
//     var response =
//         await _client.delete(_buildUrl(endpoint), body: body, headers: {
//       "Content-Type": "application/json",
//       "Authorization": 'Bearer $userToken',
//       // "Authorization': "Bearer $userToken",
//       "Accept": "*/*"
//     });
//     return response;
//   }
// }
