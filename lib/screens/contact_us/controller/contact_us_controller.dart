import 'dart:developer';
import 'dart:io';
import 'package:financial_familia/screens/dashboard/dashboard_screen.dart';
import 'package:financial_familia/utils/extensions/future_extension.dart';
import 'package:financial_familia/utils/extensions/string_extensions.dart';
import 'package:image_picker/image_picker.dart';

import '../../../common_imports.dart';
import '../../../repositories/contact_us_repository.dart';

class ContactUsController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final TextEditingController issueTEC = TextEditingController();
  final Rx<File?> selectedImage = Rx<File?>(null);
  final RxString imageError = ''.obs;
  final RxString issueError = ''.obs;
  final _contactUsRepo = ContactUsRepository();

  Future<void> pickImageFromGallery() async {
    final picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery, imageQuality: 75);

    if (image != null) {
      selectedImage.value = File(image.path);
      imageError.value = '';
    }
  }
  // void onPressContinue() async {
  //   final isTextValid = formKey.currentState?.validate() ?? false;
  //   final isImageValid = selectedImage.value != null;
  //
  //   if (!isTextValid || !isImageValid) {
  //     if (!isImageValid) {
  //       imageError.value = 'Please attach an image.';
  //     }
  //     return;
  //   }
  //
  //   final response = await _contactUsRepo
  //       .contactUsApi(
  //     issue: issueTEC.text,
  //     imageFile: File(selectedImage.value!.path),
  //   )
  //       .showLoader();
  //
  //   if (response.success == true) {
  //     Get.offAllNamed(DashboardScreen.name);
  //     response.message.showSuccessToast();
  //   } else {
  //     response.message?.showErrorToast();
  //   }
  // }
  void onPressContinue() async {
    final isImageValid = selectedImage.value != null;

    // ✅ Validate issue text
    if (issueTEC.text.trim().isEmpty) {
      issueError.value = 'Please type your issue.';
    } else {
      issueError.value = '';
    }

    // ✅ Validate image
    if (!isImageValid) {
      imageError.value = 'Please attach an image.';
    } else {
      imageError.value = '';
    }

    // Stop if any errors
    if (issueError.value.isNotEmpty || imageError.value.isNotEmpty) {
      return;
    }

    // ✅ Proceed to API call
    final response = await _contactUsRepo
        .contactUsApi(
      issue: issueTEC.text,
      imageFile: File(selectedImage.value!.path),
    )
        .showLoader();

    if (response.success == true) {
      Get.offAllNamed(DashboardScreen.name);
      response.message.showSuccessToast();
    } else {
      response.message?.showErrorToast();
    }
  }

}

