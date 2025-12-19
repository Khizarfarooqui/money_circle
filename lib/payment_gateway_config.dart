import 'package:get/get.dart';

import 'secrets/stripe_secrets.dart';

class PaymentGatewayConfig {
  late final bool stripeSandboxMode;

  static PaymentGatewayConfig instance = Get.find<PaymentGatewayConfig>();

  PaymentGatewayConfig._();

  PaymentGatewayConfig.test() {
    stripeSandboxMode = true;
  }

  PaymentGatewayConfig.live() {
    stripeSandboxMode = false;
  }

  PaymentGatewayConfig.custom(
      {required this.stripeSandboxMode});

  String get stripePublishableKey => stripeSandboxMode
      ? StripeSecrets.testPublishableKey
      : StripeSecrets.livePublishableKey;
}
