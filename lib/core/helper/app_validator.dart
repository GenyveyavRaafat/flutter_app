import 'package:flutter/widgets.dart';

class AppValidator {
  static String? validateEmail(String? value, BuildContext context) {
    final emailValid = RegExp(r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9]+\.[a-zA-Z]+$");
    if (value == null || value.trim().isEmpty) {
      return "هذا الحقل مطلوب";
    } else if (!emailValid.hasMatch(value)) {
      return "البريد الإلكتروني غير صحيح";
    }
    return null;
  }

  static String? validatePassword(String? value, BuildContext context) {
    final passwordValid = RegExp(r'^(?=.*[a-zA-Z])(?=.*[0-9])');
    if (value == null || value.isEmpty) {
      return "هذا الحقل مطلوب";
    } else if (value.length < 8 || !passwordValid.hasMatch(value)) {
      return "كلمة المرور ضعيفة، يجب أن تحتوي على 8 أحرف على الأقل وتشمل أرقام وحروف";
    }
    return null;
  }

  static String? validateLoginPassword(String? value, BuildContext context) {
    if (value == null || value.isEmpty) {
      return "هذا الحقل مطلوب";
    }
    return null;
  }

  static String? validateConfirmPassword(String? value, String? password, BuildContext context) {
    if (value == null || value.isEmpty) {
      return "هذا الحقل مطلوب";
    } else if (value != password) {
      return "كلمتا المرور غير متطابقتين";
    }
    return null;
  }

  static String? validateUserName(String? value, BuildContext context) {
    final userNameValid = RegExp(r'^[a-zA-Z0-9,.-]+$');
    if (value == null || value.isEmpty) {
      return "هذا الحقل مطلوب";
    } else if (!userNameValid.hasMatch(value)) {
      return "اسم المستخدم غير صالح، يُسمح فقط بالأحرف والأرقام";
    }
    return null;
  }

  static String? validateFullName(String? value, BuildContext context) {
    if (value == null || value.trim().isEmpty) {
      return "هذا الحقل مطلوب";
    }
    return null;
  }

  static String? validatePhoneNumber(String? value, BuildContext context) {
    if (value == null || value.trim().isEmpty) {
      return "هذا الحقل مطلوب";
    } else if (int.tryParse(value.trim()) == null) {
      return "من فضلك أدخل رقم هاتف صحيح";
    }
    return null;
  }
}
