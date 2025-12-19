// import 'package:financial_familia/entry_screen.dart';
// import 'package:financial_familia/screens/auth/controllers/create_account_controller.dart';
// import 'package:financial_familia/screens/auth/create_account_screen.dart';
// import 'package:flutter/animation.dart';
// import 'package:get/get.dart';
//
// import '../screens/splash/controller/splash_controller.dart';
// import '../screens/splash/splash_screen.dart';
// import '../screens/unknown_route_page/unknown_route_page.dart';
//
// class AppRoutes {
//   AppRoutes._();
//
//   static const Duration defaultDuration = Duration(milliseconds: 300);
//   static const _defaultCurve = Curves.easeInQuad;
//   static const Transition defaultTransition = Transition.rightToLeft;
//
//   static const String splashScreen = "/splashScreen";
//   static const String unknownRoutePage = "/404";
//   static const String entryScreen = "/entryScreen";
//   static const String signUpScreen = "/signUpScreen";
//   static const String loginScreen = "/loginScreen";
//
//   static const String paymentMethodScreen = "/PaymentMethodScreen";
//   static const String createAccountScreen = "/CreateAccountScreen";
//   static const String dashboardScreen = "/DashboardScreen";
//
//   static const String forgotPasswordScreen = "/ForgotPasswordScreen";
//   static const String newPasswordScreen = "/NewPasswordScreen";
//   static const String bottomBarScreen = "/BottomBarScreen";
//   static const String editProfileScreen = "/EditProfileScreen";
//   static const String householdScreen = "/HouseholdScreen";
//   static const String editHouseholdScreen = "/EditHouseholdScreen";
//   static const String notifcationsSettingScreen = "/NotificationsSettingScreen";
//   static const String historyScreen = "/HistoryScreen";
//   static const String createTaskScreen = "/CreateTaskScreen";
//   static const String notificationScreen = "/NotificationScreen";
//   static const String chatListing = "/ChatListingScreen";
//   static const String chattingScreen = "/chattingScreen";
//   static const String subscriptionsPlan = "/subscriptionsPlan";
//   static const String faqScreen = "/FaqScreen";
//   static const String editTaskScreen = "/editTaskScreen";
//   static const String termsAndConditions = "/TermsAndConditionsScreen";
//   static const String createReminderScreen = "/createReminderScreen";
//   static const String taskDetailScreen = "/taskDetailScreen";
//
//   static List<GetPage<dynamic>>? pages = [
//     GetPage(
//       name: unknownRoutePage,
//       page: () => const UnknownRoutePage(),
//       curve: _defaultCurve,
//     ),
//     GetPage(
//       name: splashScreen,
//       page: () => const SplashScreen(),
//       curve: _defaultCurve,
//       binding: BindingsBuilder(
//         () => Get.put<SplashController>(SplashController()),
//       ),
//     ),
//
//     GetPage(
//       name: entryScreen,
//       page: () => const EntryScreen(),
//       curve: _defaultCurve,
//     ),
//
//     GetPage(
//       name: signUpScreen,
//       page: () => const SignUpScreen(),
//       curve: _defaultCurve,
//       binding: BindingsBuilder(
//         () => Get.put<SignUpController>(SignUpController()),
//       ),
//     ),
//   ];
// }
