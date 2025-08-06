// import 'dart:convert';
//
// import 'package:flutter_secure_storage/flutter_secure_storage.dart';
// import 'package:foodlify/core/helpers/helpers.dart';
// import 'package:foodlify/features/auth/data/model/models.dart';
// import 'package:get/get.dart' as getx;
//
// UserService get userService => getx.Get.find();
//
// class UserService {
//   Logger logger = Logger('UserService');
//   // Rx<Agent> agentModel = Agent().obs;
//   // getx.Rx<UserModel>? user = UserModel().obs;
//   getx.Rx<UserData>? user = UserData().obs;
//
//   getx.Rx<Tokens>? userToken = Tokens().obs;
//   // getx.RxString subscriptionId = "".obs;
//
//   // getx.Rx<ListResponseModel> userKyc = ListResponseModel().obs;
//   static const FlutterSecureStorage _secureStorage = FlutterSecureStorage();
//
//   static final UserService _cache = UserService._internal();
//
//   factory UserService() {
//     return _cache;
//   }
//
//   UserService._internal() {
//     init();
//   }
//
//   void init() async {
//     logger.log('Initializing User service');
//     // Load user data from secure storage on initialization
//     String? userJson = await _secureStorage.read(key: 'user_data');
//     if (userJson != null) {
//       user?.value = UserData.fromJson(json.decode(userJson));
//     }
//   }
//
//
//   // bool setCurrentUser(userJson) {
//   //   user!.value = UserModel.fromJson(userJson);
//   //   return true;
//   // }
//   bool setCurrentUser(userJson) {
//     user!.value = UserData.fromJson(userJson);
//     return true;
//   }
//
//   bool setUserTokens(userTokensJson) {
//     userToken!.value = Tokens.fromJson(userTokensJson);
//     return true;
//   }
//
//   // bool setUserKyc(userKycJson) {
//   //   userKyc.value = ListResponseModel.fromJson(userKycJson);
//   //   return true;
//   // }
//
//   UserData? getCurrentUser() {
//     return user!.value;
//   }
//
// // Persisting User Data in local storage
//   Future<void> saveUserData(UserModel user) async {
//     logger.log('Saving user data');
//     String userJson = json.encode(user.toJson());
//     await _secureStorage.write(key: 'user_data', value: userJson);
//   }
//
//   Future<void> saveUserTokens(Tokens token) async {
//     logger.log('Saving user Tokens');
//     String tokenJson = json.encode(token.toJson());
//     await _secureStorage.write(key: 'user_token', value: tokenJson);
//   }
//
//   // need to save user object seperate from tokens object
//   Future<void> saveUserData1(UserData user) async {
//     logger.log('Saving user data');
//     String userJson = json.encode(user.toJson());
//     await _secureStorage.write(key: 'user_data', value: userJson);
//   }
//
//   Future<UserData?> getUserData() async {
//     logger.log('Getting user data');
//     String? userJson = await _secureStorage.read(key: 'user_data');
//     if (userJson != null) {
//       Map<String, dynamic> userModelMap = json.decode(userJson);
//       return UserData.fromJson(userModelMap);
//     }
//     return null;
//   }
//
//   Future<Tokens?> getUserTokens() async {
//     logger.log('Getting user tokens');
//     String? tokenJson = await _secureStorage.read(key: 'user_token');
//     if (tokenJson != null) {
//       Map<String, dynamic> userTokenMap = json.decode(tokenJson);
//       return Tokens.fromJson(userTokenMap);
//     }
//     return null;
//   }
//
//   Future<void> deleteUserData() async {
//     logger.log('Deleting user data');
//     await _secureStorage.deleteAll();
//     await _secureStorage.delete(key: 'user_data');
//     await _secureStorage.delete(key: 'user_token');
//
//     // Clear in-memory data
//     user?.value = UserData(); // Reset to empty UserData
//     userToken?.value = Tokens(); // Reset to empty Tokens
//   }
//
//   // save data
//   Future<void> saveData(String key, String value) async {
//     logger.log('Saving value');
//     await _secureStorage.write(key: key, value: value);
//   }
//
// // get data
//   Future<dynamic> getData(String key) async {
//     var value = await _secureStorage.read(key: key);
//     return value;
//   }
// }
