
import 'dart:developer';
import 'package:financial_familia/utils/extensions/future_extension.dart';
import 'package:financial_familia/utils/extensions/object_extension.dart';
import 'package:financial_familia/utils/extensions/string_extensions.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import '../../../common_imports.dart';
import '../../../models/response/linkedPaymentMethodReesponse/linked_payment_method_data.dart';
import '../../../payment_gateway_config.dart';
import '../../../repositories/linked_payment_method_repository.dart';
import '../../../repositories/subscription_repository.dart';
import '../../dashboard/dashboard_screen.dart';
import '../select_payment_method_screen.dart';

const int card = 0;
const int googlePay = 1;
const int applePay = 2;

const paymentMethodCard = "card";
const paymentMethodGooglePay = "googlepay";
const paymentMethodApplePay = "applepay";
class SelectPaymentMethodController extends GetxController {
  final _subscriptionRepo = SubscriptionRepository();


  final selectedMethod = (-1).obs;

  final nameTEC = TextEditingController();
  final cardNumberTEC = TextEditingController();
  final expiryTEC = TextEditingController();
  final securityCodeTEC = TextEditingController();

  final isSaveChecked = false.obs;

  final savedCardsList = RxList<BankCardDetails>();
  final selectedCard = Rxn<BankCardDetails>();
  final formKey = GlobalKey<FormState>();
  final SelectPaymentMethodArgs args;
  final linkedPaymentMethodRepository = LinkedPaymentMethodRepository();
  final linkedPaymentMethods = <RegularCard>[].obs;
  final selectedCardId = RxnString();

  SelectPaymentMethodController({required this.args}) {

    selectedMethod.listen((d) {
      selectedCard.value = null;
      isSaveChecked.value = false;
    });
  }
  @override
  void onReady() {
    super.onReady();
    getLinkedPaymentMethod();
  }

  void selectMethod(int method) {
    selectedMethod.value = method;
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
        }
      }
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
  Future<void> onContinuePressed() async {
    // 🧠 Step 1: Validate selection
    if (selectedMethod() == -1 && selectedCardId.value == null) {
      Get.snackbar('Error', 'Please select a payment method');
      return;
    }

    // 🧩 Step 2: If a saved (linked) card is selected
    if (selectedCardId.value != null) {
      await payWithLinkedCard(selectedCardId.value!);
      return;
    }

    // 🧩 Step 3: Handle new payment method selection
    final selectedType = getPaymentType(selectedMethod.value);

    if (selectedMethod() == card) {
      // ✅ Validate form inputs
      if (!formKey.currentState!.validate()) return;

      // Create card token + process payment
      final token = await validateCardAndCreateToken();
      if (token == null) return;
    } else if (selectedMethod() == googlePay) {
      payWithGooglePay();
    } else if (selectedMethod() == applePay) {
      payWithApplePay();
    }
  }


  Future<void> payWithLinkedCard(String cardId) async {
    final selectedType = getPaymentType(card);

    final response = await _subscriptionRepo
        .createSubscriptionApi(
      planId: args.selectedPlanId,
      paymentMethodId: cardId,
      paymentType: selectedType,
    )
        .showLoader();

    if (response.success == true) {
      if (response.data?.clientSecret.isNotNullOrEmpty() == true) {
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
  }


  CardDetails _getCardDetails({
    required String cardNumber,
    required int expMonth,
    required int expYear,
    required String cvv,
  }) {
    CardDetails card = CardDetails();
    card = card.copyWith(number: cardNumber);
    card = card.copyWith(expirationMonth: expMonth);
    card = card.copyWith(expirationYear: expYear);
    card = card.copyWith(cvc: cvv);

    return card;
  }

  // Future<String?> _getCardToken(String validatedCardNumber) async {
  //   try {
  //     final List<String> expiry = expiryTEC.text.trim().split("/");
  //     if (expiry.length != 2) {
  //       debugPrint("Invalid expiry format");
  //       return null;
  //     }
  //
  //     final int expMonth = int.parse(expiry[0]);
  //     final int expYear = int.parse(expiry[1]);
  //
  //     final cardDetails = CardDetails(
  //       number: validatedCardNumber,
  //       expirationMonth: expMonth,
  //       expirationYear: expYear,
  //       cvc: securityCodeTEC.text.trim(),
  //     );
  //
  //     await Stripe.instance.dangerouslyUpdateCardDetails(cardDetails);
  //
  //     final paymentMethod = await Stripe.instance.createPaymentMethod(
  //       params: PaymentMethodParams.card(
  //         paymentMethodData: PaymentMethodData(
  //           billingDetails: BillingDetails(
  //             name: nameTEC.text,
  //           ),
  //         ),
  //       ),
  //     );
  //     log("Payment Method ID: ${paymentMethod.id}");
  //     final response = await _subscriptionRepo
  //         .createSubscriptionApi(
  //           planId: args.selectedPlanId,
  //           paymentMethodId: paymentMethod.id,
  //           paymentType: getPaymentType(selectedMethod.value),
  //         )
  //         .showLoader();
  //     if (response.success == true) {
  //       if (response.data?.clientSecret.isNotNullOrEmpty() == true) {
  //         log("3DS required");
  //         handleCompleteSecurePayment(
  //             clientSecret: response.data?.clientSecret ?? "",
  //             subId: response.data?.subscriptionId ?? "");
  //       } else {
  //         Get.offAllNamed(DashboardScreen.name);
  //         response.message.showSuccessToast();
  //       }
  //     } else {
  //       response.message.showErrorToast();
  //     }
  //     return paymentMethod.id;
  //   } catch (e) {
  //     debugPrint("Create Payment Method error: $e");
  //     if (e is StripeException) {
  //       if (e.error.localizedMessage?.isNotEmpty ?? false) {
  //         debugPrint("Stripe error: ${e.error.localizedMessage}");
  //         // Optionally show toast
  //       }
  //     } else {
  //       debugPrint("General error: $e");
  //       // Optionally show toast
  //     }
  //     return null;
  //   }
  //   return null;
  // }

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
        planId: args.selectedPlanId,
        paymentMethodId: paymentMethod.id,
        paymentType: getPaymentType(selectedMethod.value),
      )
          .showLoader();

      if (response.success == true) {
        /// If clientSecret is returned → 3DS authentication required
        if (response.data?.clientSecret.isNotNullOrEmpty() == true) {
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
        response.message.showErrorToast();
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

  // Future<void> handleCompleteSecurePayment(
  //     {String? clientSecret, String? subId}) async {
  //   log('clientSecret $clientSecret');
  //   try {
  //     PaymentIntent paymentIntent =
  //         await Stripe.instance.handleNextAction(clientSecret ?? '');
  //     if (paymentIntent.status == PaymentIntentsStatus.Succeeded) {
  //       completePaymentSuccess(subId??"");
  //     } else {
  //       "Payment has been cancelled".showErrorToast();
  //     }
  //   } on StripeException catch (e) {
  //     if (e.error.code == FailureCode.Canceled) {
  //       log(e.toString());
  //       (e.error.message ?? '').showErrorToast();
  //     } else if (e.error.code == FailureCode.Failed) {
  //       log(e.error.toString());
  //       (e.error.message ?? '').showErrorToast();
  //     } else {
  //       log(e.error.toString());
  //       (e.error.message ?? '').showErrorToast();
  //     }
  //   }
  // }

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


  Future<void> completePaymentSuccess(String subId) async {
    final response = await _subscriptionRepo.updateSubscriptionStatusApi(subId)
        .showLoader();
    if (response.success == true) {
      Get.offAllNamed(DashboardScreen.name);
      response.message.showSuccessToast();
    } else {
      response.message.showErrorToast();
    }
  }

  //On error it will show error toast else return card token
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

  // //----------------Google Pay-----------
  payWithGooglePay() async {
    try {
      final config = Get.find<PaymentGatewayConfig>();
      final paymentMethod =
          await Stripe.instance.createPlatformPayPaymentMethod(
        params: PlatformPayPaymentMethodParamsGooglePay(
          googlePayParams: GooglePayParams.fromJson({
            'merchantCountryCode': 'GB',
            'currencyCode': 'GBP',
            'testEnv': config.stripeSandboxMode,
            // 'testEnv': config.stripeSandboxMode,
          }),
          googlePayPaymentMethodParams:
          GooglePayPaymentMethodParams(amount: (double.parse(args.selectedPlanPrice) * 100).round()),
        ),
      );
      debugPrint("Google Payment Method ID: ${paymentMethod.paymentMethod.id}");
      final response = await _subscriptionRepo.createSubscriptionApi(
        planId: args.selectedPlanId,
        paymentMethodId: paymentMethod.paymentMethod.id,
        paymentType: getPaymentType(selectedMethod.value),
      );
      if (response.success == true) {
        //subscription id
        Get.offAllNamed(DashboardScreen.name);
        response.message.showSuccessToast();
      } else {
        response.message.showErrorToast();
      }
    } catch (e) {
      debugPrint(e.toString());
      if (e is StripeException) {
        if (e.error.localizedMessage.isNotNullOrEmpty()) {
          // Toast.show(e.error.localizedMessage!, variant: ToastVariant.warning);
        }
      } else {
        // Toast.show("Unable to complete payment", variant: ToastVariant.warning);
      }
    }
  }

// ----------------Apple Pay-----------
  Future<void> payWithApplePay() async {
    try {
      //Todo: handle apple pay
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
                          amount: args.selectedPlanPrice)
                      .toJson()
                ]
              }),
            ),
          )
          .showLoader();
      final response = await _subscriptionRepo.createSubscriptionApi(
        planId: args.selectedPlanId,
        paymentMethodId: paymentMethod.paymentMethod.id,
        paymentType: getPaymentType(selectedMethod.value),
      );
      if (response.success == true) {
        Get.offAllNamed(DashboardScreen.name);
        response.message.showSuccessToast();
      } else {
        response.message.showErrorToast();
      }
    } catch (e) {
      debugPrint(e.toString());
      if (e is StripeException) {
        if (e.error.localizedMessage.isNotNullOrEmpty()) {
          // Toast.show(e.error.localizedMessage!, variant: ToastVariant.warning);
        }
      } else {
        // Toast.show("Unable to complete payment", variant: ToastVariant.warning);
      }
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

  factory BankCardDetails.fromJson(Map<String, dynamic> json) =>
      BankCardDetails(
        id: json["_id"] ?? "",
        cardBrand: json["cardBrand"] ?? "",
        last4: json["last4"] ?? "",
        paymentId: json["paymentId"] ?? "",
        expiryMonth: json["expiryMonth"]?.toInt() ?? 0,
        expiryYear: json["expiryYear"]?.toInt() ?? 0,
      );

  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "cardBrand": cardBrand,
      "last4": last4,
      "paymentId": paymentId,
      "expiryMonth": expiryMonth,
      "expiryYear": expiryYear,
    };
  }
}


