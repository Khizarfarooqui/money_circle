

import 'dio_client.dart';
import 'endpoints.dart';

class RepositoryService extends DioClient {
  static const kDefaultLimit50 = 50;
  static const kDefaultSkip = 0;

  RepositoryService(super.serverType);

  //==================== [ API Methods ] =======================
  // Future<CommonResponse> deleteMyAccountApi({
  //   required DeleteAccountReasons reason,
  // }) async {
  //   return await safeApiCall(
  //     method: ApiMethod.post,
  //     endpoint: Endpoint.deleteAccount,
  //     headers: _tokenHeader(),
  //     body: {
  //       "reason": reason.apiValue,
  //     },
  //     decoder: CommonResponse.fromJson,
  //     mockData: CommonResponse.mock(),
  //   );
  // }

  // Future<AuthResponse> loginApi({required LoginRequest request}) async {
  //   return await safeApiCall(
  //     method: ApiMethod.post,
  //     endpoint: Endpoint.login,
  //     body: request.toJson(),
  //     decoder: AuthResponse.fromJson,
  //     mockData: AuthResponse.mock(),
  //   );
  // }
  //
  // Future<AuthResponse> googleLoginApi({required LoginRequest request}) async {
  //   return await safeApiCall(
  //     method: ApiMethod.post,
  //     endpoint: Endpoint.googleLogin,
  //     body: request.toJson(),
  //     decoder: AuthResponse.fromJson,
  //     mockData: AuthResponse.mock(),
  //   );
  // }
  //
  // Future<AuthResponse> socialLoginApi({required LoginRequest request}) async {
  //   return await safeApiCall(
  //     method: ApiMethod.post,
  //     endpoint: Endpoint.appleLogin,
  //     body: request.toJson(),
  //     decoder: AuthResponse.fromJson,
  //     mockData: AuthResponse.mock(),
  //   );
  // }
  //
  // // Generate OTP or Resend OTP for registration
  // Future<CommonResponse> sendOtpApi({
  //   required String email,
  //   required OtpFor otpFor,
  // }) async {
  //   return await safeApiCall(
  //     method: ApiMethod.post,
  //     endpoint: Endpoint.otp,
  //     decoder: CommonResponse.fromJson,
  //     body: {"email": email},
  //     param: {'otpFor': otpFor.apiValue},
  //     mockData: CommonResponse.mock(),
  //   );
  // }
  //
  // Future<AuthResponse> verifyOtpApi({
  //   required String email,
  //   required String otp,
  //   required OtpFor otpFor,
  // }) async {
  //   final endpoint = switch (otpFor) {
  //     OtpFor.registration => Endpoint.verifyRegistrationOtp,
  //     OtpFor.forgotPassword => Endpoint.verifyResetPasswordOtp,
  //   };
  //   return await safeApiCall(
  //     method: ApiMethod.post,
  //     endpoint: endpoint,
  //     body: {"email": email, "otp": otp},
  //     decoder: AuthResponse.fromJson,
  //     mockData: AuthResponse.mock(),
  //   );
  // }
  //
  // Future<CommonResponse> registerApi({
  //   required String name,
  //   required String email,
  //   required String password,
  //   String? deviceId,
  // }) async {
  //   return await safeApiCall(
  //     method: ApiMethod.post,
  //     endpoint: Endpoint.register,
  //     body: {
  //       "name": name,
  //       "email": email,
  //       "password": password,
  //       "deviceId": deviceId,
  //     },
  //     decoder: CommonResponse.fromJson,
  //     mockData: CommonResponse.mock(),
  //   );
  // }
}
