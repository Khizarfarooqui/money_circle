abstract class Endpoints {
  static const String login = "/api/auth/login";
  static const String googleLogin = "/api/auth/login/google";
  static const String appleLogin = "/api/auth/login/apple";
  static const String register = "/api/auth/register";
  static const String profileSetup = "/api/auth/profile/setup";

  //Generate OTP or Resend OTP for registration
  static const String otp = "/api/auth/verify-otp";
  static const String resendOtp = "/api/auth/resend-otp";
  static const String verifyChangePasswordOtp = "/api/user/verify-resetPassword-otp";
  static const String requestChangePasswordOtp = "/api/user/request-reset-otp";
  static const String profileChangePassword = "/api/user/reset-password";
  static const String authForgotPassword = "/api/auth/reset-password";

  static const String profile = "/api/user/profile";

  static const String forgotPassword = "/api/auth/request-forgetPassword";
  static const String verifyForgotPasswordOtp = "/api/auth/verify-forgetPassword-otp";

  static const String authChangePassword = "/api/user/change/password";

  static const String contactUs = "/api/user/contactUs";
  static const String createMoneyCircle = "/api/moneyCircle/create";
  static const String createSubscription = "/api/auth/createSubscription";
  static const String updateSubscriptionStatus = "/api/auth/updateSubscriptionStatus";
  static const String upgradeSubscription = "/api/auth/upgradeSubscription";
  static const String cancelSubscription = "/api/auth/cancelSubscription";
  // static const String updateSubscriptionStatus = "/api/auth/updateSubscriptionStatus";
  static const String checkSubscriptionStatus = "/api/auth/subscriptionStatus";
  static const String shareInviteLink = "/api/moneyCircle/invite";
  static const String acceptInviteLink = "/api/moneyCircle/accept-invite";
  static const String getCircleById = "/api/moneyCircle";
  static const String getCircleByUrl = "/api/moneyCircle/get-by-url";
  static const String acceptCircleByUrl = "/api/moneyCircle/join-with-link";
  static const String getDashboard = "/api/user/dashboard";
  static const String getUserProfile = "/api/user/profile";
  static const String getAdSpace= "/api/user/adSpace";
  static const String getConversationList= "/api/conversations";
  static const String getAllPlans = "/api/auth/plans";
  static const String getSuggestedUsers = "/api/moneyCircle/suggestedUsers";
  static const String updateProfile = "/api/auth/profile/update";
  static const String profileCustomization = "/api/user/profile-customization";
  static const String makeSecondAdmin = "/api/moneyCircle/make-second-admin";
  static const String voteForPole = "/api/polls";
  static const String voteForChangeReq = "/api/moneyCircle/vote-request-change";
  static const String approveReqChange = "/api/moneyCircle/approve-turn-change";
  static const String conversationById = "/api/conversations/";
  static const String groupInfo = "/api/conversations/";
  static const String createStripeAccount = "/api/user/connectStripe";
  static const String stripeAccountStatus = "/api/user/stripeAccountStatus";
  static const String addPaymentMethodId = "/api/user/paymentMethod/add";
  static const String getPaymentMethod = "/api/user/paymentMethods";
  static const String deletePaymentMethod = "/api/user/paymentMethod/";
  static const String reportMember = "/api/conversations/report/member";
  static const String reportConversation = "/api/conversations/report/conversation";
  static const String getNotification = "/api/user/notifications";
  static const String getMarkReadNotification = "/api/user/notifications/markAsRead";
  static const String getNotificationCount = "/api/user/notifications/count";
  static const String closeVoting = "/api/polls";
  static const String reportCircle = "/api/moneyCircle/report/circle";
  static const String requestChange = "/api/moneyCircle/request-turn-change";
  static const String editMoneyCircle = "/api/moneyCircle";
  static const String payInNow = "/api/moneyCircle/payin";
  static const String leaveCircleRequest = "/api/moneyCircle/leaveCircle";
  static const String leaveCircleStatus = "/api/moneyCircle/leaveCircle/update";

  static const String deleteAccount = "/api/user/delete-account";
  static const String logout = "/logout";
}
