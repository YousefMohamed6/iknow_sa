import 'package:phone_numbers_parser/phone_numbers_parser.dart';

class AppValidator {
  static bool isValidEmail(String email) {
    if (email.isEmpty) return false;
    return RegExp(
            r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
        .hasMatch(email);
  }

  static bool isValidPassword(String password) {
    if (password.isEmpty) return false;
    return password.length >= 6;
  }

  static bool isValidName(String name) {
    if (name.isEmpty) return false;
    return name.length >= 7;
  }

  static bool isValidUserName(String name) {
    return name.isNotEmpty;
  }

  static bool isValidPhone(String phoneNumber) {
    if (phoneNumber.isEmpty) return false;
    final phone = PhoneNumber.parse(phoneNumber);
    return phone.isValid();
  }

  static bool isValidInternationalPhone(String phoneNumber) {
    if (phoneNumber.isEmpty) return false;
    final regex = RegExp(r'^\d+\d{1,3}\d{8,12}$');
    return regex.hasMatch(phoneNumber);
  }

  static bool isValidOTP(String otp) {
    if (otp.isEmpty) return false;
    final regex = RegExp(r'^\d{6}$');
    return regex.hasMatch(otp);
  }

  static bool isMatchedPassword({
    required String password,
    required String confirmPassword,
  }) {
    if (password.isEmpty || confirmPassword.isEmpty) return false;
    return password == confirmPassword;
  }
}
