import 'dart:developer';
import 'package:financial_familia/repositories/linked_payment_method_repository.dart';
import 'package:financial_familia/screens/dashboard/dashboard_screen.dart';
import 'package:financial_familia/utils/extensions/future_extension.dart';
import 'package:financial_familia/utils/extensions/object_extension.dart';
import 'package:financial_familia/utils/extensions/string_extensions.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import '../../../common_imports.dart';
import '../../../models/response/linkedPaymentMethodReesponse/linked_payment_method_data.dart';
import '../../../payment_gateway_config.dart';
import '../../../repositories/subscription_repository.dart';
import '../../../services/user_profile_service.dart';

const int card = 0;
const int googlePay = 1;
const int applePay = 2;

const paymentMethodCard = "card";
const paymentMethodGooglePay = "googlepay";
const paymentMethodApplePay = "applepay";

class LinkedPaymentMethodController extends GetxController {
  final selectedMethod = (-1).obs;

  final nameTEC = TextEditingController();
  final cardNumberTEC = TextEditingController();
  final expiryTEC = TextEditingController();
  final securityCodeTEC = TextEditingController();

  final isSaveChecked = false.obs;
  final savedCardsList = <BankCardDetails>[].obs;
  final selectedCard = Rxn<BankCardDetails>();

  final formKey = GlobalKey<FormState>();
  final linkedPaymentMethodRepository = LinkedPaymentMethodRepository();
  final _subscriptionRepo = SubscriptionRepository();
  final _userProfileService = Get.find<UserProfileService>();
  final linkedPaymentCard = Rxn<RegularCard>();
  final applePayCards = <dynamic>[].obs;
  final googlePayCards = <dynamic>[].obs;
  final isEditMode = false.obs;
  final selectedCardId = RxnString();
  String? selectedPlanId;
  var isContinueEnabled = false.obs;
  final linkedPaymentMethods = <RegularCard>[].obs;


  LinkedPaymentMethodController() {
    selectedMethod.listen((_) {
      selectedCard.value = null;
      isSaveChecked.value = false;
    });
  }
  @override
  void onReady() {
    super.onReady();
    getLinkedPaymentMethod();
    getUserProfile();
  }
  void updateContinueButtonState() {
    if (selectedCardId.value != null || selectedMethod.value != -1) {
      isContinueEnabled.value = true;
    } else {
      isContinueEnabled.value = false;
    }
  }

  void selectMethod(int method) {
    selectedMethod.value = method;
    selectedCardId.value = null;
    updateContinueButtonState();
  }

  void selectExistingCard(String cardId) {
    selectedCardId.value = cardId;
    selectedMethod.value = -1;
    updateContinueButtonState();
  }

  getUserProfile() async {
    final response = await _userProfileService.getUserProfile();
    if (response.success == true && response.data != null) {
      selectedPlanId = response.data?.plan?.id;
      update();
    }
  }

  Future<void> onContinuePressed() async {
    // Safety: Nothing selected
    if (selectedMethod.value == -1 && selectedCardId.value == null) {
      Get.snackbar('Error', 'Please select a payment method');
      return;
    }

    // 🔹 Case 1: Existing Linked Card selected
    if (selectedCardId.value != null && selectedMethod.value == -1) {
      log("Using linked payment method ID: ${selectedCardId.value}");
      final response = await _subscriptionRepo
          .createSubscriptionApi(
        planId: selectedPlanId ?? "",
        paymentMethodId: selectedCardId.value!,
        paymentType: "Stripe",
      )
          .showLoader();

      if (response.success == true) {
        if (response.data?.clientSecret?.isNotEmpty ?? false) {
          await handleCompleteSecurePayment(
            clientSecret: response.data?.clientSecret ?? "",
            subId: response.data?.subscriptionId ?? "",
          );
        } else {
          Get.offAllNamed(DashboardScreen.name);
          response.message.showSuccessToast();
        }
      } else {
        response.message.showErrorToast();
      }
      return;
    }

    // 🔹 Case 2: New Stripe Card
    if (selectedMethod.value == card) {
      if (!formKey.currentState!.validate()) return;

      final token = await validateCardAndCreateToken();
      if (token == null) return;
      await addLinkedPaymentMethod(cardNumberTEC.text);
      return;
      // Save card if user checked "Save Card Details"
      if (isSaveChecked.value) {
        await addLinkedPaymentMethod(cardNumberTEC.text);
      }
      return;
    }

    // 🔹 Case 3: Google Pay
    if (selectedMethod.value == googlePay) {
      await payWithGooglePay();
      return;
    }

    // 🔹 Case 4: Apple Pay
    if (selectedMethod.value == applePay) {
      await payWithApplePay();
      return;
    }
  }



  // Future<void> onContinuePressed() async {
  //   if (selectedMethod() == -1 && selectedCard() == null) {
  //     Get.snackbar('Error', 'Please select a payment method');
  //     return;
  //   }
  //
  //   if (selectedMethod() == card) {
  //     if (!formKey.currentState!.validate()) {
  //       return;
  //     }
  //
  //     final token = await validateCardAndCreateToken();
  //     if (token == null) return;
  //
  //     // Rest of your payment processing logic
  //   } else if (selectedMethod() == googlePay) {
  //     payWithGooglePay();
  //   } else if (selectedMethod() == applePay) {
  //     payWithApplePay();
  //   }
  // }

  Future<String?> validateCardAndCreateToken() async {
    Get.focusScope?.unfocus();
    final cardNumber = cardNumberTEC.text;
    debugPrint("cardNumberTEC $cardNumber");

    // final errorMsg = CardValidator(
    //   cardNumber: cardNumber,
    //   expiry: expiryTEC.text.trim(),
    //   securityCode: securityCodeTEC.text.trim(),
    // ).validate();
    // if (errorMsg != null && errorMsg.isNotEmpty) {
    //   Get.snackbar(
    //     'Invalid Card Details',
    //     errorMsg,
    //     snackPosition: SnackPosition.TOP,
    //     backgroundColor: AppColors.appbarBackgroundColor,
    //     colorText: Colors.black,
    //   );
    //   return null;
    // }
    debugPrint('card is valid');
    return await _getCardToken(cardNumber);
  }
  Future<String?> _getCardToken(String validatedCardNumber) async {
    try {
      /// Parse expiry date
      final List<String> expiry = expiryTEC.text.trim().split("/");
      if (expiry.length != 2) {
        debugPrint("Invalid expiry format (use MM/YY)");
        "Invalid expiry format".showErrorToast();
        return null;
      }

      final int expMonth = int.parse(expiry[0]);
      final int expYear = expiry[1].length == 2
          ? int.parse("20${expiry[1]}") // handle YY format → 20YY
          : int.parse(expiry[1]);       // handle YYYY format

      /// Card details (⚠️ for testing/dev only, avoid in prod)
      final cardDetails = CardDetails(
        number: validatedCardNumber,
        expirationMonth: expMonth,
        expirationYear: expYear,
        cvc: securityCodeTEC.text.trim(),
      );

      await Stripe.instance.dangerouslyUpdateCardDetails(cardDetails);

      /// Create payment method
      final paymentMethod = await Stripe.instance.createPaymentMethod(
        params: PaymentMethodParams.card(
          paymentMethodData: PaymentMethodData(
            billingDetails: BillingDetails(
              name: nameTEC.text.trim(),
            ),
          ),
        ),
      );

      log("✅ Payment Method ID: ${paymentMethod.id}");

      /// Call backend to create subscription
      final response = await _subscriptionRepo
          .createSubscriptionApi(
        planId: selectedPlanId ?? "",
        paymentMethodId: paymentMethod.id,
        paymentType: getPaymentType(selectedMethod.value),
      )
          .showLoader();

      if (response.success == true) {
        /// If clientSecret is returned → 3DS authentication required
        if (response.data?.clientSecret?.isNotNullOrEmpty() == true) {
          log("🔒 3DS authentication required");
          await handleCompleteSecurePayment(
            clientSecret: response.data?.clientSecret ?? "",
            subId: response.data?.subscriptionId ?? "",
          );
        } else {
          /// No 3DS → payment successful
          log("🎉 Payment success without 3DS");
          Get.offAllNamed(DashboardScreen.name);
          response.message.showSuccessToast();
        }
      } else {
        /// Backend returned error
        // response.message.showErrorToast();
      }

      return paymentMethod.id;
    } catch (e) {
      debugPrint("❌ Create Payment Method error: $e");

      if (e is StripeException) {
        if (e.error.localizedMessage?.isNotEmpty ?? false) {
          debugPrint("Stripe error: ${e.error.localizedMessage}");
          e.error.localizedMessage?.showErrorToast();
        }
      } else {
        debugPrint("General error: $e");
        "Something went wrong".showErrorToast();
      }
      return null;
    }
  }
  Future<void> handleCompleteSecurePayment({
    required String clientSecret,
    required String subId,
  }) async {
    try {
      final result = await Stripe.instance.handleNextAction(clientSecret);

      if (result.status == PaymentIntentsStatus.Succeeded) {
        log("✅ Payment + 3DS Success for Subscription $subId");
        Get.offAllNamed(DashboardScreen.name);
        "Subscription successful".showSuccessToast();
      } else {
        log("⚠️ Payment not completed (status: ${result.status})");
        "Payment not completed".showErrorToast();
      }
    } catch (e) {
      log("3DS Error: $e");
      "Payment failed during authentication".showErrorToast();
    }
  }
  String getPaymentType(int method) {
    switch (method) {
      case card:
        return "Stripe";
      case googlePay:
        return "GooglePay";
      case applePay:
        return "ApplePay";
      default:
        return "unknown";
    }
  }
  // void selectMethod(int method) => selectedMethod.value = method;

  void getLinkedPaymentMethod() async {
    final response = await linkedPaymentMethodRepository
        .getPaymentMethodApi()
        .showLoader();

    if (response.success == true) {
      final data = response.data;
      if (data != null) {
        final allCards = [
          ...?data.regularCards,
          ...?data.googlePayCards,
          ...?data.applePayCards,
        ];

        if (allCards.isNotEmpty) {
          linkedPaymentMethods.assignAll(allCards);
          selectedCardId.value = allCards.first.id;
        } else {
          linkedPaymentMethods.clear();
          selectedCardId.value = null;
          // "No linked payment method found.".showErrorToast();
        }
      }
    }
  }



  Future<void> deletePaymentMethod() async {
    try {
      final cardId = selectedCardId.value;

      if (cardId == null) {
        "No payment method selected.".showErrorToast();
        return;
      }

      final response = await linkedPaymentMethodRepository
          .deletePaymentMethodApi(cardId)
          .showLoader();

      log("Deleting card with ID: $cardId");

      if (response.success == true) {
        response.message.showSuccessToast();
        Get.back();
      } else {
        response.message.showErrorToast();
      }
    } catch (e, stackTrace) {
      debugPrint("Error in deletePaymentMethod: $e\n$stackTrace");
      "Something went wrong while deleting the card.".showErrorToast();
    }
  }


  Future<String?> addLinkedPaymentMethod(String validatedCardNumber) async {
    try {
      final List<String> expiry = expiryTEC.text.trim().split("/");
      if (expiry.length != 2) {
        debugPrint("Invalid expiry format");
        return null;
      }

      final int expMonth = int.parse(expiry[0]);
      final int expYear = int.parse(expiry[1]);

      final cardDetails = CardDetails(
        number: validatedCardNumber,
        expirationMonth: expMonth,
        expirationYear: expYear,
        cvc: securityCodeTEC.text.trim(),
      );

      await Stripe.instance.dangerouslyUpdateCardDetails(cardDetails);

      final paymentMethod = await Stripe.instance.createPaymentMethod(
        params: PaymentMethodParams.card(
          paymentMethodData: PaymentMethodData(
            billingDetails: BillingDetails(
              name: nameTEC.text.trim(),
            ),
          ),
        ),
      );

      log("Payment Method ID: ${paymentMethod.id}");

      final response = await linkedPaymentMethodRepository
          .addPaymentMethodApi(paymentMethodId: paymentMethod.id)
          .showLoader();

      if (response.success == true) {
        response.message.showSuccessToast();
        Get.offAllNamed(DashboardScreen.name);
        return paymentMethod.id;

      } else {
        // response.message.showErrorToast();
        return null;
      }
    } catch (e, stackTrace) {
      // debugPrint("Error in _getCardToken: $e\n$stackTrace");
      // "Something went wrong while processing the card.".showErrorToast();
      return null;
    }
  }

  Future<void> payWithGooglePay() async {
    try {
      final config = Get.find<PaymentGatewayConfig>();
      final paymentMethod = await Stripe.instance.createPlatformPayPaymentMethod(
        params: PlatformPayPaymentMethodParamsGooglePay(
          googlePayParams: GooglePayParams.fromJson({
            'merchantCountryCode': 'GB',
            'currencyCode': 'GBP',
            'testEnv': config.stripeSandboxMode,
          }),
          googlePayPaymentMethodParams: const GooglePayPaymentMethodParams(amount: 5999),
        ),
      );

      Get.back();
    } catch (e) {
      debugPrint('Google Pay Error: $e');
    }
  }

  Future<void> payWithApplePay() async {
    try {
      final config = Get.find<PaymentGatewayConfig>();
      final paymentMethod = await Stripe.instance
          .createPlatformPayPaymentMethod(
        params: PlatformPayPaymentMethodParamsApplePay(
          applePayParams: ApplePayParams.fromJson({
            'merchantCountryCode': 'GB',
            'currencyCode': 'GBP',
            'testEnv': config.stripeSandboxMode,
            'cartItems': [
              ApplePayCartSummaryItem.immediate(
                label: 'Annual subscription',
                amount: "59.99",
              ).toJson(),
            ],
          }),
        ),
      ).showLoader();

      Get.back();

    } catch (e) {
      debugPrint('Apple Pay Error: $e');
    }
  }

  @override
  void onClose() {
    nameTEC.dispose();
    cardNumberTEC.dispose();
    expiryTEC.dispose();
    securityCodeTEC.dispose();
    super.onClose();
  }
}

// Bank Card Model
class BankCardDetails {
  String? id;
  String? cardBrand;
  String? last4;
  String? paymentId;
  int expiryMonth = 0;
  int expiryYear = 0;

  BankCardDetails({
    this.id,
    this.cardBrand,
    this.last4,
    this.paymentId,
    this.expiryMonth = 0,
    this.expiryYear = 0,
  });

  factory BankCardDetails.fromJson(Map<String, dynamic> json) => BankCardDetails(
    id: json["_id"] ?? "",
    cardBrand: json["cardBrand"] ?? "",
    last4: json["last4"] ?? "",
    paymentId: json["paymentId"] ?? "",
    expiryMonth: json["expiryMonth"]?.toInt() ?? 0,
    expiryYear: json["expiryYear"]?.toInt() ?? 0,
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "cardBrand": cardBrand,
    "last4": last4,
    "paymentId": paymentId,
    "expiryMonth": expiryMonth,
    "expiryYear": expiryYear,
  };
}
