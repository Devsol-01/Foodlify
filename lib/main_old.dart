// import 'package:firebase_core/firebase_core.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:foodlify/core/constants/constants.dart';
// import 'package:foodlify/core/helpers/helpers.dart';
// import 'package:foodlify/core/helpers/theme/theme_colors.dart';
// import 'package:foodlify/core/navigators/navigator.dart';
// import 'package:foodlify/features/auth/data/repository/repository.dart';
// import 'package:foodlify/features/coupons/bloc/coupon_bloc.dart';
// import 'package:foodlify/features/coupons/data/repository/coupon_repository.dart';
// import 'package:foodlify/features/dashboard/bloc/dashboard_bloc.dart';
// import 'package:foodlify/features/foodlify_ai/bloc/foodlify_ai_bloc.dart';
// import 'package:foodlify/features/foodlify_ai/data/repository/foodlify_ai_repo.dart';
// import 'package:foodlify/features/geo_location/bloc/location_bloc.dart';
// import 'package:foodlify/features/geo_location/data/repository/repositories.dart';
// import 'package:foodlify/features/groceries/bloc/grocery_bloc.dart';
// import 'package:foodlify/features/order_or_cart/bloc/cart_bloc.dart';
// import 'package:foodlify/features/order_or_cart/data/repository/repository.dart';
// import 'package:foodlify/features/products_or_category/data/repository/repositories.dart';
// import 'package:foodlify/features/profile/controllers/controller.dart';
// import 'package:foodlify/features/profile/data/repository/favorites_repository.dart';
// import 'package:foodlify/features/profile/data/repository/profile_repository.dart';
// import 'package:foodlify/features/vendor/bloc/vendor_bloc.dart';
// import 'package:foodlify/features/vendor/data/become_vendor_repository.dart';
// import 'package:foodlify/features/wallet/bloc/wallet_bloc.dart';
// import 'package:foodlify/features/wallet/data/repository/wallet_repository.dart';
// import 'package:foodlify/firebase_options.dart';
// import 'package:get/get.dart';
// // import 'package:onesignal_flutter/onesignal_flutter.dart';
// import 'features/auth/auth_bloc/a1uth_bloc/bloc.dart';
// import 'features/auth/auth_bloc/reset_bloc/reset_bloc.dart';
// import 'features/products_or_category/bloc/products_bloc.dart';
// import 'features/profile/bloc/profile_bloc.dart';
// import 'package:intercom_flutter/intercom_flutter.dart';
//
// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp(
//       // name: 'GTi Rides',
//       options: DefaultFirebaseOptions.currentPlatform);
//   // Initialize NotificationService
//   await NotificationService().init();
//   await Intercom.instance.initialize('wmcv3du9',
//       iosApiKey: 'ios_sdk-9bc01b92bf6acbc1e6b339cd5bd310620e7afb1b',
//       androidApiKey:
//           'android_sdk-android_sdk-bbcbfe5321a30eedc9f2e4e4b49dabd976fd56fd');
//
//   //Remove this method to stop OneSignal Debugging
//
//   runApp(const FoodlifyAppV2());
// }
//
// class FoodlifyAppV2 extends StatefulWidget {
//   const FoodlifyAppV2({super.key});
//
//   @override
//   State<FoodlifyAppV2> createState() => _FoodlifyAppV2State();
//
//   static _FoodlifyAppV2State of(BuildContext context) =>
//       context.findAncestorStateOfType<_FoodlifyAppV2State>()!;
// }
//
// class _FoodlifyAppV2State extends State<FoodlifyAppV2> {
//   AppBinding appBinding = AppBinding();
//   NetworkService networkService = NetworkService(); // Add this line
//   String? screen;
//   static final navigatorKey = GlobalKey<NavigatorState>();
//
//   ThemeMode _themeMode = ThemeColors.themeMode;
//   void setThemeMode(ThemeMode mode) => setState(() {
//         _themeMode = mode;
//         ThemeColors.saveThemeMode(mode);
//       });
//   @override
//   void initState() {
//     Get.put(StorageService());
//     storageService.init();
//     appBinding.dependencies();
//     super.initState();
//     // locationService.requestDeviceLocationPermission();
//   }
//
//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     final MediaQueryData selectedSize = getScreenSize(context);
//     // OneSignal.Notifications.addClickListener((event) {
//     //   final data = event.notification.additionalData;
//     //   print("Data: $data");
//     //   print("Data: ${data!["screen"]}");
//
//     //   screen = data?["screen"];
//     //   if (screen != null) {
//     //     print("Data: $screen");
//     //     navigatorKey.currentState?.pushNamed("screen");
//     //   }
//     // });
//
//     return ScreenUtilInit(
//         designSize: selectedSize.size,
//         minTextAdapt: true,
//         useInheritedMediaQuery: true,
//         rebuildFactor: (old, data) => true,
//         builder: (
//           context,
//           child,
//         ) {
//           precacheImage(const AssetImage(Assets.onboarding01), context);
//           precacheImage(const AssetImage(Assets.onboarding02), context);
//           precacheImage(const AssetImage(Assets.onboarding03), context);
//
//           return MultiRepositoryProvider(
//             providers: [
//               RepositoryProvider<AuthRepositoty>(
//                 create: (context) => AuthRepositoty(),
//               ),
//               RepositoryProvider<LocationRepository>(
//                 create: (context) => LocationRepository(),
//               ),
//               RepositoryProvider<ProductsRepository>(
//                 create: (context) => ProductsRepository(),
//               ),
//               RepositoryProvider<ProfileController>(
//                 create: (context) => ProfileController(),
//               ),
//               RepositoryProvider<AddProductToCartRepository>(
//                 create: (context) => AddProductToCartRepository(),
//               ),
//               RepositoryProvider<CartRepository>(
//                 create: (context) => CartRepository(),
//               ),
//               RepositoryProvider<CheckoutRepository>(
//                 create: (context) => CheckoutRepository(),
//               ),
//               RepositoryProvider<GiftingRepository>(
//                 create: (context) => GiftingRepository(),
//               ),
//               RepositoryProvider<CouponRepository>(
//                 create: (context) => CouponRepository(),
//               ),
//               RepositoryProvider<ProfileRepository>(
//                 create: (context) => ProfileRepository(),
//               ),
//               RepositoryProvider<FavoritesRepository>(
//                 create: (context) => FavoritesRepository(),
//               ),
//               RepositoryProvider<BcomeVendorRepository>(
//                 create: (context) => BcomeVendorRepository(),
//               ),
//               RepositoryProvider<WalletRepository>(
//                 create: (context) => WalletRepository(),
//               ),
//               RepositoryProvider<OrderRepository>(
//                 create: (context) => OrderRepository(),
//               ),
//               RepositoryProvider<FoodlifyAiRepo>(
//                 create: (context) => FoodlifyAiRepo(),
//               ),
//             ],
//             child: MultiBlocProvider(
//               providers: [
//                 BlocProvider<AuthBloc>(
//                   create: (BuildContext context) =>
//                       AuthBloc(authRepository: context.read<AuthRepositoty>()),
//                 ),
//                 BlocProvider<ResetBloc>(
//                   create: (BuildContext context) =>
//                       ResetBloc(authRepository: context.read<AuthRepositoty>()),
//                 ),
//                 BlocProvider<LocationBloc>(
//                   create: (BuildContext context) => LocationBloc(
//                     locationRepository: context.read<LocationRepository>(),
//                     // profileController: context.read<ProfileController>()
//                   ),
//                 ),
//                 BlocProvider<ProductsBloc>(
//                   create: (BuildContext context) => ProductsBloc(
//                       productRepo: context.read<ProductsRepository>(),
//                       addProductToCartRepo:
//                           context.read<AddProductToCartRepository>()),
//                 ),
//                 BlocProvider<CartBloc>(
//                   create: (BuildContext context) => CartBloc(
//                       checkoutrepo: context.read<CheckoutRepository>(),
//                       cartrepo: context.read<CartRepository>(),
//                       giftingRepo: context.read<GiftingRepository>(),
//                       orderRepo: context.read<OrderRepository>()),
//                 ),
//                 BlocProvider<DashboardBloc>(
//                   create: (BuildContext context) => DashboardBloc(),
//                 ),
//                 BlocProvider<CouponBloc>(
//                   create: (BuildContext context) => CouponBloc(
//                       couponRepository: context.read<CouponRepository>()),
//                 ),
//                 BlocProvider<ProfileBloc>(
//                   create: (BuildContext context) => ProfileBloc(
//                     favRepo: context.read<FavoritesRepository>(),
//                     profileRepo: context.read<ProfileRepository>(),
//                     // becomeAVendorController: context.read<BecomeAVendorController>()
//                   ),
//                 ),
//                 BlocProvider<VendorBloc>(
//                   create: (BuildContext context) => VendorBloc(
//                     vendorRepo: context.read<BcomeVendorRepository>(),
//                   ),
//                 ),
//                 BlocProvider<WalletBloc>(
//                   create: (BuildContext context) => WalletBloc(
//                     walletRepo: context.read<WalletRepository>(),
//                   ),
//                 ),
//                 BlocProvider<GroceryBloc>(
//                   create: (BuildContext context) => GroceryBloc(
//                     addProductToCartRepo:
//                         context.read<AddProductToCartRepository>(),
//                   ),
//                 ),
//                 //Just some chnages
//
//                 BlocProvider<FoodlifyAiBloc>(
//                   create: (BuildContext context) => FoodlifyAiBloc(
//                     aiRepo: context.read<FoodlifyAiRepo>(),
//                   ),
//                 ),
//               ],
//               child: GetMaterialApp(
//                 title: 'Foodlify App',
//                 theme: ThemeData.light().copyWith(
//                   scaffoldBackgroundColor:
//                       ThemeColors.of(context).backgroundColor,
//                   appBarTheme: AppBarTheme(
//                     surfaceTintColor: ThemeColors.of(context).whiteColor,
//                     color: ThemeColors.of(context).backgroundColor,
//                   ),
//                 ),
//                 darkTheme: ThemeData.light().copyWith(
//                     scaffoldBackgroundColor:
//                         ThemeColors.of(context).backgroundColor,
//                     appBarTheme: AppBarTheme(
//                       color: ThemeColors.of(context).backgroundColor,
//                     )),
//                 // darkTheme: ThemeData.dark(),
//                 themeMode: _themeMode,
//                 ///////
//
//                 // theme: CustomTheme.lightTheme, // CustomThemeData for Light Theme
//                 // darkTheme: CustomTheme.darkTheme,
//                 // themeMode: themeService.themeStateFromSetting,
//                 initialBinding: appBinding,
//                 // theme: ThemeData(
//                 //   useMaterial3: true,
//                 //   appBarTheme: const AppBarTheme(
//                 //     color: primaryColor,
//                 //   ),
//                 //   scaffoldBackgroundColor: pureWhite,
//                 //   bottomSheetTheme: const BottomSheetThemeData(
//                 //     backgroundColor: Colors.transparent,
//                 //   ),
//                 //   bottomNavigationBarTheme: BottomNavigationBarThemeData(
//                 //     backgroundColor: pureWhite,
//                 //   ),
//                 //   primaryColorLight: primaryColor,
//                 //   primaryColor: primaryColor,
//                 //   colorScheme: ColorScheme.fromSwatch(
//                 //     accentColor: primaryColor,
//                 //   ),
//                 // ),]
//
//                 onInit: () async {
//                   await firebaseService.getDeviceToken();
//                   networkService.onInit();
//                   await deviceService.getDeviceInfo();
//                   SystemChrome.setPreferredOrientations([
//                     DeviceOrientation.portraitUp,
//                     DeviceOrientation.portraitDown
//                   ]);
//                 },
//                 navigatorObservers: [
//                   RouteService(),
//                   RouteService().routeObserver
//                 ],
//                 routes: routes,
//
//                 navigatorKey: navigatorKey,
//                 debugShowCheckedModeBanner: false,
//                 // onGenerateRoute: gennerateRoute,
//                 initialRoute: RouteName.splashScreen,
//                 // home: const MyHomePage(title: 'Flutter Demo Home Page'),
//               ),
//             ),
//           );
//         });
//   }
// }
