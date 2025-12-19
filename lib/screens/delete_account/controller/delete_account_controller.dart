import 'package:financial_familia/screens/create_account/create_account_screen.dart';
import 'package:financial_familia/screens/entry_screen/entry_screen.dart';
import 'package:financial_familia/utils/extensions/future_extension.dart';
import 'package:financial_familia/utils/extensions/string_extensions.dart';

import '../../../common_imports.dart';
import '../../../dialogs/app_dialogs.dart';
import '../../../repositories/auth_repository.dart';

class DeleteAccountController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final authRepository = AuthRepository();
  final TextEditingController feedbackTEC = TextEditingController();

  RxBool isChecked = false.obs;
  RxString checkboxError = ''.obs;

  void onPressDeleteButton() {
    if (!isChecked.value) {
      checkboxError.value = "You must agree before deleting your account.";
      return;
    }

    checkboxError.value = '';

    AppDialog.alertAndDeleteUser(() async {
      final response = await authRepository.deleteAccountApi().showLoader();
      if (response.success == true) {
        Get.offAllNamed(EntryScreen.name);
      } else {
        response.message?.showErrorToast();
      }
    });
  }
}


