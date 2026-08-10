class Validators {
  Validators._();

  static final RegExp _emailRegex =
  RegExp(r'^[\w\-.]+@([\w-]+\.)+[\w-]{2,4}$');

  static final RegExp _phoneRegex =
  RegExp(r'^[0-9]{10}$');

  static final RegExp _uppercaseRegex =
  RegExp(r'[A-Z]');

  static final RegExp _lowercaseRegex =
  RegExp(r'[a-z]');

  static final RegExp _numberRegex =
  RegExp(r'[0-9]');

  static final RegExp _specialCharacterRegex =
  RegExp(r'[!@#$%^&*(),.?":{}|<>_\-\\/\[\]+=;`~]');

  /// Required Field
  static String? required(
      String? value, {
        String field = 'This field',
      }) {
    if (value == null || value.trim().isEmpty) {
      return '$field is required';
    }

    return null;
  }

  /// Full Name
  static String? name(String? value) {
    final error = required(value, field: 'Full name');

    if (error != null) return error;

    if (value!.trim().length < 3) {
      return 'Enter a valid full name';
    }

    return null;
  }

  /// Email
  static String? email(String? value) {
    final error = required(value, field: 'Email');

    if (error != null) return error;

    if (!_emailRegex.hasMatch(value!.trim())) {
      return 'Enter a valid email address';
    }

    return null;
  }

  /// Phone Number
  static String? phone(String? value) {
    final error = required(value, field: 'Phone number');

    if (error != null) return error;

    if (!_phoneRegex.hasMatch(value!.trim())) {
      return 'Enter a valid 10-digit phone number';
    }

    return null;
  }

  /// Strong Password
  static String? password(
      String? value, {
        int minLength = 8,
      }) {
    final error = required(value, field: 'Password');

    if (error != null) return error;

    final password = value!;

    if (password.length < minLength) {
      return 'Password must be at least $minLength characters';
    }

    if (!_uppercaseRegex.hasMatch(password)) {
      return 'Password must contain at least one uppercase letter';
    }

    if (!_lowercaseRegex.hasMatch(password)) {
      return 'Password must contain at least one lowercase letter';
    }

    if (!_numberRegex.hasMatch(password)) {
      return 'Password must contain at least one number';
    }

    if (!_specialCharacterRegex.hasMatch(password)) {
      return 'Password must contain at least one special character';
    }

    return null;
  }

  /// Confirm Password
  static String? confirmPassword({
    required String? password,
    required String? confirmPassword,
  }) {
    final error = required(
      confirmPassword,
      field: 'Confirm password',
    );

    if (error != null) return error;

    if (password != confirmPassword) {
      return 'Passwords do not match';
    }

    return null;
  }
}