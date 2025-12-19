import 'dart:developer';
import 'dart:io';
import 'package:financial_familia/common_imports.dart';
import 'package:financial_familia/theme/app_colors.dart';
import 'package:financial_familia/utils/extensions/future_extension.dart';
import 'package:financial_familia/utils/extensions/string_extensions.dart';
import 'package:image_picker/image_picker.dart';

import '../../../repositories/auth_repository.dart';
import '../../../services/local_storage_service.dart';
import '../../../utils/constants.dart';
import '../../../utils/extensions/validations.dart';
import '../../../widgets/custom_primary_button.dart';
import '../../../widgets/custom_text_widget.dart';
import '../../choose_your_plan/choose_your_plan_screen.dart';

class SetupAccountController extends GetxController {
  final formKey = GlobalKey<FormState>();

  final TextEditingController fullNameTEC = TextEditingController();
  final TextEditingController nickNameTEC = TextEditingController();
  final TextEditingController emailTEC = TextEditingController();

  final Rx<File?> selectedImage = Rx<File?>(null);
  final RxString imageError = ''.obs;
  final RxString completePhoneNumber = ''.obs;
  final RxString fullNameError = ''.obs;
  final RxString nickNameError = ''.obs;
  final RxString emailError = ''.obs;
  final authRepository = AuthRepository();
  RxBool isFormValid = false.obs;

  String? validateEmail(String email) {
    if (Validations.mInstance.isFieldEmpty(email)) {
      return 'Email can\'t be empty';
    } else if (Validations.mInstance.isInvalidEmail(email)) {
      return 'Invalid email';
    }
    return null;
  }

  void validateFullNameField() {
    final name = fullNameTEC.text.trim();
    fullNameError.value = name.isEmpty ? 'Enter your full name' : '';
    _updateIsFormValid();
  }

  void validateNickNameField() {
    final name = nickNameTEC.text.trim();
    nickNameError.value = name.isEmpty ? 'Enter your nickname' : '';
    _updateIsFormValid();
  }

  void validateEmailField() {
    final email = emailTEC.text.trim();
    if (email.isEmpty) {
      emailError.value = 'Enter your email';
    } else if (!GetUtils.isEmail(email)) {
      emailError.value = 'Enter a valid email';
    } else {
      emailError.value = '';
    }
    _updateIsFormValid();
  }

  void _updateIsFormValid() {
    isFormValid.value =
        fullNameError.value.isEmpty &&
            nickNameError.value.isEmpty &&
            emailError.value.isEmpty &&
            fullNameTEC.text.trim().isNotEmpty &&
            nickNameTEC.text.trim().isNotEmpty &&
            emailTEC.text.trim().isNotEmpty;
  }

  Future<void> pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final XFile? image = await picker.pickImage(
      source: source,
      imageQuality: 75,
    );

    if (image != null) {
      selectedImage.value = File(image.path);
      imageError.value = '';
    }
  }

  Future<void> onPressContinue() async {
    validateFullNameField();
    validateNickNameField();
    validateEmailField();

    final isImageSelected = selectedImage.value != null;

    if (!isImageSelected) {
      imageError.value = 'Please upload a profile picture.';
    } else {
      imageError.value = '';
    }

    if (isFormValid.value && isImageSelected) {
      final response = await authRepository
          .profileSetupApi(
        fullName: fullNameTEC.text,
        nickName: nickNameTEC.text,
        gender: "Male",
        email: emailTEC.text,
        plan: "68403786e039f7c2a5065c0f",
        profilePic: File(selectedImage.value!.path),
      )
          .showLoader();

      if (response.success == true) {
        final profilePath = response.data?.profilePic ?? "";
        if (profilePath.isNotEmpty) {
          await LocalStorageService.saveProfilePic(profilePath);
          log("Profile pic saved path (from server): $profilePath");
        }
        await LocalStorageService.saveUsername(fullNameTEC.text);
        await LocalStorageService.saveEmail(emailTEC.text);
        ChooseYourPlanScreenGetPage.toNamed(
          arg: ChooseYourPlanArgs(),
        );
        Get.toNamed(ChooseYourPlanScreen.name);
        response.message.showSuccessToast();
      } else {
        log("else print");
        response.message.showErrorToast();
      }
    }
  }

  @override
  void onClose() {
    fullNameTEC.dispose();
    nickNameTEC.dispose();
    emailTEC.dispose();
    super.onClose();
  }
}

