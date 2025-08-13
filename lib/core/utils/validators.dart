import 'package:email_validator/email_validator.dart';

class Validators {
  static bool isValidEmail(String email) {
    return EmailValidator.validate(email);
  }

  static bool isValidPassword(String password) {
    if (password.length < 8) return false;
    if (!password.contains(RegExp(r'[A-Z]'))) return false; // Uppercase
    if (!password.contains(RegExp(r'[a-z]'))) return false; // Lowercase
    if (!password.contains(RegExp(r'[0-9]'))) return false; // Number
    if (!password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) return false; // Symbol
    return true;
  }
}