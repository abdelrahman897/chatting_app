import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

abstract final class AppStrings {
  AppStrings._();

  static const String splashTitle = "Stay Connected\nStay Chatting";
  static const String versiontext = "Version 1.1.0";
  static const String onboardingPageOneTitle = "Group Chatting";
  static const String onboardingPageTwoTitle = "Video and Voice Calls";
  static const String onboardingPageThrTitle = "Message Encryption";
  static const String onboardingPageFouTitle = "Cross-Platform Compatibility";
  static const String onboardingPageOneBody =
      "Connect with multiple members in\n group chats.";
  static const String onboardingPageTwoBody =
      "Instantly connect via video and voice calls.";
  static const String onboardingPageThrBody =
      "Ensure privacy with encrypted messages.";
  static const String onboardingPageFouBody =
      "Access chats on any device seamlessly.";
  static const String newPasswordMessage = "Create New Password";
  static const String delete = 'Delete';
  static const String addToCart = 'Add to Cart';
  static const String noRouteFound = 'No Route Found';
  static const String searchHint = 'what do you search for?';
  static const String inFuture = 'in the future';
  static const String inFutureArabic = 'في المستقبل';
  static const String yesterday = 'Yesterday';
  static const String yesterdayArabic = 'أمس';
  static const String loginSuccessMessage = 'Login Successful! Welcome back.';
  static const String createPasswordSuccessMessage =
      'Create New Password Successfully.';
  static const String signUpSuccessMessage = 'Sign Up Successful!';
  static const String forgetPasswordSuccessMessage = 'verify Email Successful!';
  static const String soldParam = '-sold';
  static const String failureMessage =
      'Authentication Failed. Please check your credentials.';
  static const String searchHeroTag = 'search_bar_tag';
  static const String addToCartSuccessMessage =
      'add product to cart is Successfully.';
  static const String deletefromCartSuccessMessage =
      'delete product from cart is Successfully.';
  static const String updateProfileSuccessMessage =
      'Update Profile is Successfully.';
  static const String paymentSuccessMessage = "Payment done successfully.";
  static const String merchantName = "vision";
  static const String signUpMessage =
      "Get chatting with friends and family today by\nsigning up for our chat app!";
  static const String logInMessage =
      "Welcome back! Sign in using your social\naccount or email to continue us";
  static const String forgetPasswordMessage =
      "Don't worry, it happens! Enter your email and\nwe'll help you get back to chatting with friends\nand family in no time.";
  static const String verifyEmailMessage = "Enter the code sent to the email";
  static const String verifyEmailBody =
      "We will send you a message to set or reset\nyour new password.";
  static const String notReceiveCodeMessage = "Didn't Receive Code?";
  static const String resetPasswordMessage =
      "Your new password must be different from\npreviously used passwords.";
  static const String nameHint = "Enter your name";
  static const String phoneNumberHint = "Enter your mobile number";
  static const String emailHint = "Enter your email";
  static const String passwordHint = "Enter your password";
  static const String newPasswordHint = "Enter Your New Password";
  static const String confirmPasswordHint = "Enter Confirm Your Password";
  static const String doNotHaveAccount = "Don't have an account? ";
  static const String alreadyHaveAccount = "Already have an account? ";
  static const String obscureCharacter = '*';
}

abstract final class HiveBoxesConstant {
  HiveBoxesConstant._();
  static const String wishlistBox = 'wishlist';
  static const String profileBox = 'profile';
}

abstract final class ThemeConstants {
  ThemeConstants._();
  static const String themePreferenceKey = 'app_theme_mode';
  static const String lightModeValue = 'light';
  static const String darkModeValue = 'dark';
}

abstract final class AppErrorMessages {
  AppErrorMessages._();
  static const String unauthorized = 'You are not authorized';
  static const String notFound = 'Resource not found';
  static const String noInternet = 'No internet connection';
  static const String timeout = 'Request timed out';
  static const String requestCancelled = 'Request was cancelled';
  static const String serverError = 'Server error occurred';
  static const String unknown = 'Unknown error occurred';
  static const String forbidden = 'You don\'t have permission';
  static const String badCertificate = 'SSL certificate error';
  static const String gatewayTimeout = 'Gateway timeout';
  static const String conflict = 'Conflict error';
  static const String cacheNotFound = 'Data not found in cache';
  static const String cacheReadError = 'Failed to read from cache';
  static const String cacheWriteError = 'Failed to write to cache';
  static const String cacheClearError =
      'Failed to clear token from secure storage';
  static const String cacheClearUnexpectedError =
      'Unexpected error while clearing token';
  static const String cacheSavedError =
      'Failed to save token to secure storage';
  static const String cacheUnexpectedSaveError =
      'Unexpected error while saving token';
  static const String cacheReadedError =
      'Failed to read token from secure storage';
  static const String cacheUnexpectedReadError =
      'Unexpected error while reading token';
  static const String googleSignInCancelled =
      'تم إلغاء تسجيل الدخول بواسطة المستخدم';
  static const String googleNoIdToken =
      'لم يتم الحصول على رمز المصادقة من Google';
  static const String googleNoUser = 'لم يتم إرجاع بيانات المستخدم من Firebase';
  static const String paymentCancelled = 'Payment was cancelled';
  static const String errorResponse = 'Unexpected response: user data missing';
}

abstract final class GoogleAuthErrorMessages {
  GoogleAuthErrorMessages._();
  static const String cancelledByUser = 'تم إلغاء تسجيل الدخول بواسطة المستخدم';
  static const String noIdToken = 'لم يتم الحصول على رمز المصادقة من Google';
  static const String noUserReturned =
      'لم يتم إرجاع بيانات المستخدم من Firebase';
  static const String firebaseAuthFailed = 'فشل التحقق مع Firebase';
}

abstract final class FontConstants {
  FontConstants._();
  static const String cairoFontFamily = 'Cairo';
}

abstract final class AppStorageKeys {
  AppStorageKeys._();
  static const String onboardingCompleted = 'completed';
  static const String profileKey = 'cached_profile';
  static const String name = 'name';
  static const String email = 'email';
  static const String phoneNumber = 'phoneNumber';
  static const String address = 'address';
  static const String id = 'id';
  static const String details = 'details';
  static const String city = 'city';
  static const String isSignIn = 'isSignIn';
}

abstract final class DesignSize {
  DesignSize._();
  static const Size kDesignSize = Size(393, 852);
}

abstract final class AppSize {
  AppSize._();
  static const int pinputLength = 6;
}

abstract final class EnvKeys {
  EnvKeys._();
  static String get googleClientId => dotenv.env['SERVER_CLIENT_ID'] ?? '';
}

abstract final class AppConstants {
  AppConstants._();
  static const String appTitle = 'Chatting App';
  static const String skip = 'Skip';
  static const String prev = 'Prev';
  static const String next = 'Next';
  static const String getStarted = "Get Started";
  static const String or = "OR";
  static const String login = "Login";
  static const String signUp = "SignUp";
  static const String createAccount = "Create an account";
  static const String verification = "Verification";
  static const String verifyEmail = "Verify Email";
  static const String continueWord = "Continue";
  static const String resend = "Resend";
  static const String name = "Your Name";
  static const String email = "Your Email";
  static const String password = "Password";
  static const String confirmPassword = "Confirm Password";
  static const String phoneNumber = "Your Phone Number";
  static const String back = "Back";
  static const String forgetPassword = "Forget Password ?";
  static const String logInTitle = "Log in yo Chatbox";
  static const String signUpTitle = "Sign up with Email";
  static const String newPassword = " New Password";
  static const String newPasswordTitle = "Create New Password";
  static const String resetPassword = "Reset Password";
  static const String resetToken = "resetToken";
  static const String unauthorizedText = 'UNAUTHORIZED';
  static const String notFoundText = 'NOT_FOUND';
  static const String noInternetText = 'NO_INTERNET';
  static const String timeOutText = 'TIMEOUT';
  static const String unknownText = 'UNKNOWN';
  static const String conflictText = 'CONFLICT';
  static const String forbiddenText = 'FORBIDDEN';
  static const String en = 'en';
  static const String ar = 'ar';
  static const String emptyDash = '—';
  static const String languageCode = 'languageCode';
  static const String themeMode = 'themeMode';
  static const String loading = 'Loading';
  static const String success = 'Success';
  static const String failure = 'Failure';
  static const String unknown = 'unknown';
  static const String googleCancelledText = 'GOOGLE_CANCELLED';
  static const String googleNoIdTokenText = 'GOOGLE_NO_ID_TOKEN';
  static const String googleNoUserText = 'GOOGLE_NO_USER';
  static const String defaultLimit = '10';
  static const String defaultCategoryLimit = '5';
  static const String defaultBrandLimit = '5';
  static const String firstPage = '1';
  static const String egyptcurrency = 'EGP';
  static const String fixedNumber = "*********2109";
}

abstract final class WidgetKeys {
  WidgetKeys._();
  static const String emailFormField = "email_text_form_field";
  static const String phoneFormField = "phone_text_form_field";
  static const String nameFormField = "name_text_form_field";
  static const String passwordFormField = "password_text_form_field";
  static const String newPasswordFormField = "new_password_text_form_field";
  static const String confirmPasswordFormField =
      "confirm_password_text_form_field";
  static const String addressFormField = "address_text_form_field";
  static const String signUpElevatedButton = "sign_up_elevated_button";
  static const String logInElevatedButton = "login_in_elevated_button";
  static const String verifyEmailElevatedButton =
      "verify_email_elevated_button";
  static const String resetPasswordElevatedButton =
      "reset_password_elevated_button";
  static const String continueElevatedButton = "continue_elevated_button";
  static const String backElevatedButton = "back_elevated_button";
  static const String signInWithGoogleIconButton =
      "sign-in-with-google-icon-button";
  static const String signInWithFacebookIconButton =
      "sign-in-with-facebook-icon-button";
  static const String signInWithGitHubIconButton =
      "sign-in-with-git-hub-icon-button";
  static const String signUpWithGoogleElevatedButton =
      "sign_up_with_google_elevated_button";
  static const String signInWithGoogleElevatedButton =
      "sign_in_with_google_elevated_button";
  static const String updateProfileElevatedButton =
      "update_profile_elevated_button";
  static const String forgetPasswordTextButton = "forget_password_text_button";
  static const String signInTextButton = "sign_in_text_button";
  static const String signUpTextButton = "sign_up_text_button";
  static const String registerScrollView = "register_scroll_view";
  static const String resendTextButton = "resend_text_button";
  static const String verifyEmailPinput = "verify_email_pinput";
}
