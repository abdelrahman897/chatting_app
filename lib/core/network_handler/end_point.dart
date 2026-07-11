abstract final class EndPoint {
  EndPoint._();
  static const String verifyEmail = "send-reset-code";
  static const String confirmCode = "confirm-reset-code";
  static const String resetPassword = "reset-password";
  static const String signIn = "auth/signin";
  static const String signUp = "auth/signup";
  static const String forgotPassword = "auth/forgotPasswords";
  static const String categories = "categories";
  static const String brands = "brands";
  static const String products = "products";
  static const String cart = "cart";
  static const String wishlist = "wishlist";
  static const String addresses = "addresses";
  static const String changeMyPassword = "users/changeMyPassword";
  static const String updateUserData = "users/updateMe/";
  static const String paymentIntents = "payment_intents";
}
