import 'package:financial_familia/common_imports.dart';
import 'package:get/get.dart';

enum StripeConnectionState {
  connecting,
  success,
  failed,
}


class ConnectStripeController extends GetxController {
  final stripeState = StripeConnectionState.connecting.obs;

  void setStripeState(StripeConnectionState newState) {
    stripeState.value = newState;
  }
}