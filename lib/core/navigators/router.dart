// import 'package:flutter/material.dart';
// import 'package:foodlify/core/navigators/navigator.dart';
// import 'package:foodlify/features/auth/presentation/pages.dart';
// import 'package:foodlify/features/coupons/data/model/coupon_model.dart';
// import 'package:foodlify/features/foodlify_ai/presentation/pages.dart';
// import 'package:foodlify/features/groceries/presentation/pages.dart';
// import 'package:foodlify/features/products_or_category/presentation/pages.dart';
// import 'package:foodlify/features/payment_checkout/presentation/pages.dart';
// import 'package:foodlify/features/order_or_cart/presentation/pages.dart';
// import 'package:foodlify/features/dashboard/presentation/dashboard.dart';
// import 'package:foodlify/features/geo_location/presentation/pages.dart';
// import 'package:foodlify/features/referrals/presentation/pages.dart';
// import 'package:foodlify/features/vendor/presentation/pages.dart';
// import 'package:foodlify/features/profile/presentation/pages.dart';
// import 'package:foodlify/features/wallet/presentation/pages.dart';
//
// import '../../features/coupons/presentation/pages.dart';
//
// Route<dynamic> gennerateRoute(RouteSettings settings) {
//   switch (settings.name) {
//     case RouteName.loginScreen:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: LoginScreen(),
//       );
//     case RouteName.splashScreen:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: const SplashScreen(),
//       );
//     case RouteName.onBoardingScreen:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: const OnboardingScreen(),
//       );
//     case RouteName.platformAuth:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: const PlatformAuth(),
//       );
//     case RouteName.createAccountEmail:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: CreateAccountEmail(),
//       );
//     case RouteName.createAccountDetails:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: CreateAccountDetails(
//           phoneOrEmail: '',
//         ),
//       );
//     case RouteName.accountVerification:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: AccountVerification(
//           isPasswordReset: settings.arguments as bool? ?? false,
//           phoneOrEmail: "",
//           isPhoneNumber: false,
//         ),
//       );
//     // case RouteName.choosePassword:
//     //   return _getPageRoute(
//     //     routeName: settings.name,
//     //     viewToShow: const ChoosePassword(),
//     //   );
//
//     case RouteName.forgotPasswordEmail:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: const ForgotPasswordEmail(
//           isPhoneNumber: false,
//         ),
//       );
//     case RouteName.changePassword:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: const ChangePassword(
//           token: "",
//         ),
//       );
//     case RouteName.locationAuth:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: const LocationAuth(),
//       );
//     case RouteName.mapView:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: const MapView(),
//       );
//     case RouteName.searchLocation:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: const SearchLocation(),
//       );
//     case RouteName.dashboard:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: const Dashboard(),
//       );
//     case RouteName.productDetails:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: const ProductDetails(),
//       );
//
//     case RouteName.restaurantPage:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: const CategoryPage(
//           vendorType: "",
//         ),
//       );
//     case RouteName.paymentCheckoutPage:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: const PaymentCheckoutPage(),
//       );
//     case RouteName.orderSummary:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: const OrderSummary(),
//       );
//     case RouteName.orderTracking:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: const Ordertracking(),
//       );
//     case RouteName.addBank:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: AddBank(),
//       );
//     case RouteName.addCard:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: const AddCard(),
//       );
//     case RouteName.transactionDetails:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: const TransactionDetails(),
//       );
//     case RouteName.profileSetting:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: ProfileSettings(),
//       );
//     case RouteName.editProfile:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: EditProfile(),
//       );
//     case RouteName.advancedSettings:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: const AdvancedSettings(),
//       );
//     case RouteName.addressSetting:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: AddressSettings(),
//       );
//     case RouteName.deactivateAccount:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: const DeactivateAccount(),
//       );
//     case RouteName.termsAndConditions:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: const TermsAndCondition(),
//       );
//     case RouteName.privacyPolicy:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: const PrivacyPolicy(),
//       );
//     case RouteName.categorySearch:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: const CategorySearch(),
//       );
//     case RouteName.favorites:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: const Favorites(),
//       );
//     case RouteName.checkoutPage:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: const CheckoutPage(
//           cartId: "",
//         ),
//       );
//     case RouteName.couponsPage:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: CouponsPage(),
//       );
//     case RouteName.viewCoupon:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: ViewCoupon(coupon: CouponModel(), cartId: ""),
//       );
//     case RouteName.referralPage:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: const ReferralPage(),
//       );
//     case RouteName.foodlifyAiDashboard:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: const FoodlifyAiDashboard(),
//       );
//     case RouteName.foodlifyAiCategories:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: const FoodlifyAiCategory(collection:  ""),
//       );
//     case RouteName.foodlifyAiProductList:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: const FoodlifyAiProductList(),
//       );
//     case RouteName.foodlifyAiAnalyzeProduct:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: const FoodlifyAiAnalyzeProduct(),
//       );
//     case RouteName.groceries:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: const GroceriesPage(
//           vendorType: '',
//         ),
//       );
//     case RouteName.groceryDetails:
//       return _getPageRoute(
//         routeName: settings.name,
//         viewToShow: const GroceryDetailsPage(
//           productId: "2",
//         ),
//       );
//     // case RouteName.passwordResetOptions:
//     default:
//       return MaterialPageRoute<void>(
//         builder: (_) => Scaffold(
//           body: Center(
//             child: Text(
//               'No route defined for ${settings.name}',
//             ),
//           ),
//         ),
//       );
//   }
// }
//
// PageRoute _getPageRoute({String? routeName, Widget? viewToShow}) {
//   return MaterialPageRoute<void>(
//     settings: RouteSettings(
//       name: routeName,
//     ),
//     builder: (_) => viewToShow!,
//   );
// }
