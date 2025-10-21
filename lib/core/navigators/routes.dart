// import 'package:flutter/material.dart';
// import 'package:foodlify/core/navigators/route_name.dart';
// import 'package:foodlify/features/auth/presentation/pages.dart';
// import 'package:foodlify/features/coupons/data/model/coupon_model.dart';
// import 'package:foodlify/features/coupons/presentation/pages.dart';
// import 'package:foodlify/features/dashboard/presentation/pages.dart';
// import 'package:foodlify/features/geo_location/presentation/pages.dart';
// import 'package:foodlify/features/order_or_cart/presentation/pages.dart';
// import 'package:foodlify/features/products_or_category/presentation/pages.dart';
// import 'package:foodlify/features/profile/presentation/pages.dart';
// import 'package:foodlify/features/vendor/presentation/pages.dart';
//
// import '../../features/payment_checkout/presentation/pages.dart';
// import '../../features/referrals/presentation/referral_page.dart';
// import '../../features/wallet/presentation/pages.dart';
//
// final Map<String, Widget Function(BuildContext)> routes = {
//     '/': (context) => const SplashScreen(),
//     RouteName.onBoardingScreen: (context) => const OnboardingScreen(),
//     RouteName.platformAuth: (context) => const PlatformAuth(),
//     RouteName.createAccountEmail: (context) => CreateAccountEmail(),
//     RouteName.createAccountDetails: (context) => CreateAccountDetails(phoneOrEmail: '',),
//     RouteName.accountVerification: (context) => AccountVerification(
//           isPasswordReset: false,
//           phoneOrEmail: "",
//           isPhoneNumber: false,
//         ),
//     RouteName.choosePassword: (context) => const ChangePassword(
//           token: "",
//         ),
//     RouteName.loginScreen: (context) => LoginScreen(),
//     RouteName.forgotPasswordEmail: (context) => const ForgotPasswordEmail(
//           isPhoneNumber: false,
//         ),
//     RouteName.changePassword: (context) => const ChangePassword(
//           token: "",
//         ),
//     RouteName.locationAuth: (context) => const LocationAuth(),
//     RouteName.mapView: (context) => const MapView(),
//     RouteName.searchLocation: (context) => const SearchLocation(),
//     RouteName.dashboard: (context) => const Dashboard(),
//     RouteName.productDetails: (context) => const ProductDetails(),
//     RouteName.restaurantPage: (context) => const CategoryPage(
//           vendorType: "",
//         ),
//     RouteName.categoryPage: (context) => const CategoryPage(
//          vendorType: "",
//     ),
//     RouteName.paymentCheckoutPage: (context) => const PaymentCheckoutPage(),
//     RouteName.orderSummary: (context) => const OrderSummary(),
//     RouteName.ordertracking: (context) => const Ordertracking(),
//     RouteName.addBank: (context) => AddBank(),
//     RouteName.addCard: (context) => const AddCard(),
//     RouteName.transactionDetails: (context) => const TransactionDetails(),
//     RouteName.profileSetting: (context) => ProfileSettings(),
//     RouteName.addressSetting: (context) => AddressSettings(),
//     RouteName.editProfile: (context) => EditProfile(),
//     RouteName.advancedSettings: (context) => const AdvancedSettings(),
//     RouteName.deactivateAccount: (context) => const DeactivateAccount(),
//     RouteName.termsAndConditions: (context) => const TermsAndCondition(),
//     RouteName.privacyPolicy: (context) => const PrivacyPolicy(),
//     RouteName.categorySearch: (context) => const CategorySearch(),
//     RouteName.favorites: (context) => const Favorites(),
//     RouteName.checkoutPage: (context) => const CheckoutPage(
//           cartId: "",
//         ),
//     RouteName.viewCoupon: (context) => ViewCoupon(coupon: CouponModel(),cartId: ""),
//     RouteName.couponsPage: (context) => CouponsPage(),
//     RouteName.referralPage: (context) => const ReferralPage(),
//     // RouteName.orderTracking: (context) => OrderTrackingScreen(),
// };
