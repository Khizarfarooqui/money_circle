import 'package:financial_familia/screens/setup_account/setup_account_screen.dart';

import '../../../common_imports.dart';
import '../terms_condition_screen.dart';

class TermsConditionController extends GetxController {
  final TermsConditionArgs args;

  TermsConditionController({required this.args});

  final scrollController = ScrollController();
  final isAtBottom = false.obs;

  @override
  void onInit() {
    super.onInit();
    scrollController.addListener(_scrollListener);
  }

  void _scrollListener() {
    if (!scrollController.hasClients) return;
    final maxScroll = scrollController.position.maxScrollExtent;
    final currentScroll = scrollController.position.pixels;

    isAtBottom.value = currentScroll >= (maxScroll - 10);
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }

  void onDownloadTerms() {
  }

  void onAccept() {
    Get.toNamed(SetupAccountScreen.name);
  }
}
