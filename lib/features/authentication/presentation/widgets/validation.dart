String? passwordValidation(String ?value) {
if (value!.isEmpty) {
    return 'كلمة المرور مطلوبة';
  }

  if (!_hasUpperCase(value)) {
    return 'يجب أن تحتوي كلمة المرور على حرف كبير واحد على الأقل (A-Z)';
  }

  if (!_hasLowerCase(value)) {
    return 'يجب أن تحتوي كلمة المرور على حرف صغير واحد على الأقل (a-z)';
  }

  if (!_hasNumber(value)) {
    return 'يجب أن تحتوي كلمة المرور على رقم واحد على الأقل (0-9)';
  }

  if (!_hasSpecialCharacter(value)) {
    return 'يجب أن تحتوي كلمة المرور على حرف خاص واحد على الأقل مثل @ أو #';
  }

  if (!_hasValidLength(value)) {
    return 'يجب أن تكون كلمة المرور مكونة من 8 أحرف على الأقل';
  }

  return null; // Password is valid
}

bool _hasUpperCase(String value) {
  String pattern = r'^(?=.*[A-Z])';
  return RegExp(pattern).hasMatch(value);
}

bool _hasLowerCase(String value) {
  String pattern = r'^(?=.*[a-z])';
  return RegExp(pattern).hasMatch(value);
}

bool _hasNumber(String value) {
  String pattern = r'^(?=.*[0-9])';
  return RegExp(pattern).hasMatch(value);
}

bool _hasSpecialCharacter(String value) {
  String pattern = r'^(?=.*[!@#\$&*~])';
  return RegExp(pattern).hasMatch(value);
}

bool _hasValidLength(String value) {
  return value.length >= 8;
}


// Validation for email
String? emailValidation(String? email) {
  RegExp regex = RegExp(
      r'^[a-zA-Z0-9._%-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$'
  );

  if (email!.isEmpty) {
    return 'البريد الإلكتروني مطلوب';
  }
  if (!regex.hasMatch(email)) {
    return 'يرجى إدخال بريد إلكتروني صحيح';
  }
  return null;
}

String? phoneValidation(String? phone) {
  RegExp regex = RegExp(
      r'^\+?[0-9]{10,15}$'
  );

  if (phone!.isEmpty) {
    return 'رقم الهاتف مطلوب';
  }
  if (!regex.hasMatch(phone)) {
    return 'يرجى إدخال رقم هاتف صحيح';
  }
  return null;
}

String? usernameValidation(String? username) {
  if (username!.isEmpty) {
    return 'اسم المستخدم مطلوب';
  }
  if (username.length < 3) {
    return 'اسم المستخدم قصير جدًا';
  }
  if (username.length > 25) {
    return 'اسم المستخدم طويل جدًا';
  }
  return null;
}


String? noteValidation(String? username) {
  if (username!.isEmpty) {
    return 'اسم المستخدم مطلوب';
  }

  return null;
}
String? confirmPasswordValidation(String? password, String? confirmPassword) {
  if (confirmPassword!.isEmpty) {
    return 'تأكيد كلمة المرور مطلوب';
  }
  if (confirmPassword != password) {
    return 'كلمتا المرور غير متطابقتين';
  }
  return null;
}