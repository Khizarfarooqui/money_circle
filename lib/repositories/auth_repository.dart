import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import '../models/common_response.dart';
import '../models/request/login_request.dart';
import '../models/response/authResponse/auth_response.dart';
import '../models/response/forgotPasswordOtpResponse/verify_otp_response.dart';
import '../network/base_repository.dart';
import '../network/dio_client.dart';
import '../network/endpoints.dart';
import '../utils/enum/api_method.dart';
import '../utils/enum/otp_for.dart';

class AuthRepository extends BaseRepository {
  Future<AuthResponse> loginApi({required LoginRequest request}) async {
    return await dioClient.safeApiCall(
        method: ApiMethod.post,
        endpoint: Endpoints.login,
        body: request.toJson(),
        decoder: AuthResponse.fromJson,
        mockData: AuthResponse.mock());
  }

  Future<AuthResponse> googleLoginApi({
    required String accessToken,
    String? fcmToken,
  }) async {
    final request = {
      "accessToken": accessToken,
    };

    if (fcmToken.isNotNullOrEmpty()) {
      request['fcmToken'] = fcmToken!;
    }

    return await dioClient.safeApiCall(
        method: ApiMethod.post,
        endpoint: Endpoints.googleLogin,
        body: request,
        decoder: AuthResponse.fromJson,
        mockData: AuthResponse.mock());
  }

  Future<AuthResponse> appleLoginApi({
    required String idToken,
    String? fcmToken,
  }) async {
    final request = {
      "idToken": idToken,
    };

    if (fcmToken.isNotNullOrEmpty()) {
      request['fcmToken'] = fcmToken!;
    }

    return await dioClient.safeApiCall(
        method: ApiMethod.post,
        endpoint: Endpoints.appleLogin,
        body: request,
        decoder: AuthResponse.fromJson,
        mockData: AuthResponse.mock());
  }

  //error with 400 means username already exists
  Future<CommonResponse> checkUsernameExist({required String username}) =>
      _checkUserAvailabilityApi(username: username);

  //error with 400 means email already exists
  Future<CommonResponse> checkEmailExist({required String email}) =>
      _checkUserAvailabilityApi(email: email);

  //error with 400 means phone already exists
  Future<CommonResponse> checkPhoneExist({required String phone}) =>
      _checkUserAvailabilityApi(phone: phone);

  //error with 400 means data already exists
  Future<CommonResponse> _checkUserAvailabilityApi({
    String? username,
    String? email,
    String? phone,
  }) async {
    final req = <String, dynamic>{};
    if (username.isNullOrEmpty() &&
        email.isNullOrEmpty() &&
        phone.isNullOrEmpty()) {
      return CommonResponse.fromJson(
          DioClient.errorResponse("No username, email or phone provided"));
    }

    if (username.isNotNullOrEmpty()) {
      req["username"] = username;
    }
    if (email.isNotNullOrEmpty()) {
      req["email"] = email;
    }
    if (phone.isNotNullOrEmpty()) {
      req["phone"] = phone;
    }

    return await dioClient.safeApiCall(
        method: ApiMethod.post,
        endpoint: Endpoints.contactUs,
        body: req,
        decoder: CommonResponse.fromJson,
        mockData: CommonResponse.mock());
  }

  Future<AuthResponse> registerApi({
    required String phone,
    required String countryCode,
    required String password,
    String? referalCode,
    String? deviceId,
  }) async {
    return await dioClient.safeApiCall(
        method: ApiMethod.post,
        endpoint: Endpoints.register,
        body: {
          "phone": phone,
          "countryCode": countryCode,
          "password": password,
          "referalCode": referalCode,
        },
        decoder: AuthResponse.fromJson,
        mockData: AuthResponse.mock());
  }

  Future<DeleteResponse> deleteAccountApi() async {
    return await dioClient.safeApiCall(
        method: ApiMethod.post,
        endpoint: Endpoints.deleteAccount,
        decoder: DeleteResponse.fromJson,
        mockData: DeleteResponse.mock().toJson(),
    );
  }

  Future<AuthResponse> profileSetupApi({
    required String fullName,
    required String nickName,
    required String gender,
    required String email,
    required String plan,
    required File profilePic,
  }) async {
    final formData = FormData();


    formData.fields.addAll([
      MapEntry("fullName", fullName),
      MapEntry("nickName", nickName),
      MapEntry("gender", gender),
      MapEntry("email", email),
      MapEntry("plan", plan),
    ]);

    formData.files.add(
      MapEntry(
        "profilePic",
        await MultipartFile.fromFile(
          profilePic.path,
          contentType: MediaType.parse("image/jpeg"),
        ),
      ),
    );


    return await dioClient.safeFormDataRequest(
      method: ApiMethod.post,
      endpoint: Endpoints.profileSetup,
      body: formData,
      decoder: AuthResponse.fromJson,
      mockData: AuthResponse.mock(),
    );
  }
  Future<CommonResponse> resendOtpApi({
    required String phone,
  }) async {
    return await dioClient.safeApiCall(
        method: ApiMethod.post,
        endpoint: Endpoints.resendOtp,
        body: {"phone": phone},
        decoder: CommonResponse.fromJson,
        mockData: CommonResponse.mock());
  }



  Future<CommonResponse> sendOtpApi({
    required String phone,
    required OtpFor otpFor,
  }) async {
    return await dioClient.safeApiCall(
        method: ApiMethod.post,
        endpoint: Endpoints.otp,
        body: {"phone": phone},
        param: {'otpFor': otpFor.name},
        decoder: CommonResponse.fromJson,
        mockData: CommonResponse.mock());
  }

Future<CommonResponse> changePasswordApi({
    required String password,
  }) async {
    return await dioClient.safeApiCall(
        method: ApiMethod.post,
        endpoint: Endpoints.profileChangePassword,
        body: {"password": password},
        decoder: CommonResponse.fromJson,
        mockData: CommonResponse.mock());
  }

  Future<CommonResponse> authChangePasswordApi({
    required String password,
    required String countryCode,
    required String phone,
  }) async {
    return await dioClient.safeApiCall(
        method: ApiMethod.post,
        endpoint: Endpoints.authForgotPassword,
        body: {
          "password": password,
          "countryCode": countryCode,
          "phone": phone,
        },
        decoder: CommonResponse.fromJson,
        mockData: CommonResponse.mock());
  }

  Future<CommonResponse> requestChangePasswordApi({
    required String phone,
  }) async {
    return await dioClient.safeApiCall(
        method: ApiMethod.post,
        endpoint: Endpoints.requestChangePasswordOtp,
        body: {"phone": phone},
        decoder: CommonResponse.fromJson,
        mockData: CommonResponse.mock());
  }

  // Future<CommonResponse> verifyForgotPasswordOtpApi({
  //   required String phone,
  //   required OtpFor otpFor,
  //
  // }) async {
  //   return await dioClient.safeApiCall(
  //       method: ApiMethod.post,
  //       endpoint: Endpoints.forgotPassOtp,
  //       body: {"phone": phone},
  //       param: {'otpFor': otpFor.name},
  //       decoder: CommonResponse.fromJson,
  //       mockData: CommonResponse.mock());
  // }

  Future<VerifyOtpResponse> verifyRegistrationOtpApi({
    required String phone,
    required String countryCode,
    required String otp,
  }) async {
    return await dioClient.safeApiCall(
        method: ApiMethod.post,
        endpoint: Endpoints.otp,
        body: {"phone": phone,
          "countryCode": countryCode,
          "otp": otp},
        decoder: VerifyOtpResponse.fromJson,
        mockData: VerifyOtpResponse.mockVerifyRegistrationResponse());
  }

  //To verify forgot password otp
  Future<VerifyOtpResponse> verifyOtpApi({
    required String phone,
    required String otp,
  }) async {
    return await dioClient.safeApiCall(
        method: ApiMethod.post,
        endpoint: Endpoints.otp,
        body: {"phone": phone, "otp": otp},
        decoder: VerifyOtpResponse.fromJson,
        mockData: VerifyOtpResponse.mockVerifyPasswordResponse());
  }

  //To verify forgot password otp
  Future<CommonResponse> forgotPasswordApi({
    required String phone,
    required String countryCode,
  }) async {
    return await dioClient.safeApiCall(
        method: ApiMethod.post,
        endpoint: Endpoints.forgotPassword,
        body: {
          "phone": phone,
          "countryCode": countryCode,
        },
        decoder: CommonResponse.fromJson,
        mockData: CommonResponse.mock());
  }

  Future<VerifyOtpResponse> verifyChangePasswordOtpApi({
    required String phone,
    required String otp,
  }) async {
    return await dioClient.safeApiCall(
        method: ApiMethod.post,
        endpoint: Endpoints.verifyChangePasswordOtp,
        body: {"phone": phone, "otp": otp},
        decoder: VerifyOtpResponse.fromJson,
        mockData: VerifyOtpResponse.mockVerifyRegistrationResponse());
  }

  Future<VerifyOtpResponse> verifyForgotPasswordOtpApi({
    required String phone,
    required String countryCode,
    required String otp,
  }) async {
    return await dioClient.safeApiCall(
        method: ApiMethod.post,
        endpoint: Endpoints.verifyForgotPasswordOtp,
        body: {"phone": phone, "countryCode": countryCode, "otp": otp},
        decoder: VerifyOtpResponse.fromJson,
        mockData: VerifyOtpResponse.mockVerifyRegistrationResponse());
  }
}
