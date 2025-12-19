import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get_storage/get_storage.dart';
import 'package:money_circle/payment_gateway_config.dart';
import 'package:money_circle/screens/splash/splash_screen.dart';
import 'package:money_circle/secrets/api_secrets.dart';
import 'package:money_circle/services/local_storage_service.dart';
import 'package:money_circle/services/notificartion_service.dart';
import 'package:money_circle/services/user_profile_service.dart';
import 'package:money_circle/theme/scaffold_color.dart';
import 'package:money_circle/utils/app_theme.dart';
import 'package:money_circle/utils/enum/server_type.dart';
import 'package:money_circle/utils/route_generator.dart';
import 'package:toastification/toastification.dart';
import 'common_imports.dart';
import 'network/dio_client.dart';

/// 🔹 Yeh top-level function hona chahiye
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Firebase initialize karo
  await Firebase.initializeApp();

  print("📩 Background message: ${message.messageId}");

  // Agar notification payload nahi hai to ignore
  if (message.notification == null) return;

  // Show local notification
  NotificationUtil.showNotification(
    title: message.notification?.title ?? "",
    body: message.notification?.body ?? "",
    payload: message.data,
  );
}
Future<void> _initServices() async {
  await Firebase.initializeApp();

  await dotenv.load();
  final String serverType = dotenv.get('SERVER_TYPE', fallback: "PROD");
  final bool isSandboxPayment =
  dotenv.getBool('IS_PAYMENT_MODE_SANDBOX', fallback: false);

  final serverTypeEnum = switch (serverType) {
    "DEV" => ServerType.test,
    "PROD" => ServerType.live,
    "MOCK" => ServerType.mock,
    _ => ServerType.live,
  };

  ApiSecrets.setBaseUrl(serverTypeEnum);
  Get.lazyPut(() => DioClient(serverTypeEnum), fenix: true);

  await GetStorage().initStorage;

  final config = PaymentGatewayConfig.custom(
    stripeSandboxMode: isSandboxPayment,
  );
  Get.lazyPut(() => config, fenix: true);

  Stripe.publishableKey = config.stripePublishableKey;
  await Stripe.instance.applySettings();

  await LocalStorageService.init();

  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  await Get.putAsync(() => UserProfileService().init());

  await NotificationUtil.initialize();
}


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);

  await _initServices();
  Get.put(ColorTheme(), permanent: true);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(393, 852),
      minTextAdapt: true,
      child: ToastificationWrapper(
        child: GetMaterialApp(
          theme: AppTheme.themeData,
          debugShowCheckedModeBanner: false,
          getPages: RouteGenerator.getPages(),
          initialRoute: SplashScreen.name,
          navigatorKey: NotificationUtil.navigatorKey,
        ),
      ),
    );
  }
}

