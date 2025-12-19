import '../../../common_imports.dart';

class MyStripeAccountController extends GetxController {
  RxBool isConnected = true.obs;

  void toggleConnection() {
    isConnected.value = !isConnected.value;
  }
}
