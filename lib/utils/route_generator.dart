import 'package:financial_familia/screens/terms&condition/terms_condition_screen.dart';
import 'package:get/get.dart';
import '../screens/add_account/add_account_screen.dart';
import '../screens/create_account/create_account_screen.dart';
import '../screens/change_password/change_password_screen.dart';
import '../screens/chat_member_screen/chat_member_screen.dart';
import '../screens/chat_screen/chat_screen.dart';
import '../screens/choose_your_plan/choose_your_plan_screen.dart';
import '../screens/circle_page/circle_screen.dart';
import '../screens/connect_stripe/connect_stripe_screen.dart';
import '../screens/contact_us/contact_us_screen.dart';
import '../screens/create_money_circle_screen/create_money_circle_screen.dart';
import '../screens/dashboard/dashboard_screen.dart';
import '../screens/delete_account/delete_account_screen.dart';
import '../screens/enter_otp/enter_otp_screen.dart';
import '../screens/entry_screen/entry_screen.dart';
import '../screens/forgotPassword/forgot_password_screen.dart';
import '../screens/home_page/home_screen.dart';
import '../screens/in_a_circle/in_a_circle_screen.dart';
import '../screens/linked_payment_method/linked_payment_method_screen.dart';
import '../screens/login/login_screen.dart';
import '../screens/messages_screen/messages_screen.dart';
import '../screens/my_stripe_account/my_stripe_account_screen.dart';
import '../screens/new_password/new_password_screen.dart';
import '../screens/notification_screen/notification_screen.dart';
import '../screens/other_user_profile_screen/other_user_profile_screen.dart';
import '../screens/personal_information/personal_information_screen.dart';
import '../screens/profile_customisation/profile_customisation_screen.dart';
import '../screens/profile_screen/profile_screen.dart';
import '../screens/select_payment_method/select_payment_method_screen.dart';
import '../screens/set_new_password/set_new_password_screen.dart';
import '../screens/settings_screen/settings_screen.dart';
import '../screens/setup_account/setup_account_screen.dart';
import '../screens/splash/splash_screen.dart';
import '../screens/subscription_plan/subscription_plan_screen.dart';
import '../screens/voting_second_admin/voting_second_admin_screen.dart';

class RouteGenerator {
  static List<GetPage> getPages() {
    return [
      SplashGetPage(),
      CreateAccountScreenGetPage(),
      SetupAccountScreenGetPage(),
      ChooseYourPlanScreenGetPage(),
      SelectPaymentMethodScreenGetPage(),
      TermsConditionGetPage(),
      HomeScreenGetPage(),
      DashboardGetPage(),
      ConnectStripeScreenGetPage(),
      CircleScreenGetPage(),
      InACircleScreenGetPage(),
      VotingSecondAdminScreenGetPage(),
      CreateMoneyCircleScreenGetPage(),
      ProfileScreenGetPage(),
      PersonalInformationScreenGetPage(),
      ContactUsScreenGetPage(),
      DeleteAccountScreenGetPage(),
      ChangePasswordScreenGetPage(),
      OtpGetPage(),
      SetNewPasswordScreenGetPage(),
      SubscriptionPlanScreenGetPage(),
      ProfileCustomisationScreenGetPage(),
      NotificationScreenGetPage(),
      MyStripeAccountScreenGetPage(),
      MessagesScreenGetPage(),
      ChatMemberScreenGetPage(),
      ChatScreenGetPage(),
      LinkedPaymentMethodScreenGetPage(),
      AddAccountScreenGetPage(),
      LoginScreenGetPage(),
      ForgotPasswordScreenGetPage(),
      NewPasswordScreenGetPage(),
      EntryScreenGetPage(),
      OtherUserProfileGetPage(),
      SettingsScreenGetPage(),
    ];
  }
}
