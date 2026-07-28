class Validators {
  static String? name(String value) {
    if (value.trim().isEmpty) {
      return "Full name is required";
    }
    return null;
  }

  static String? email(String value) {
    if (value.trim().isEmpty) {
      return "Email is required";
    }

    if (!value.contains("@")) {
      return "Enter valid email";
    }

    return null;
  }

  static String? password(String value) {
    if (value.trim().isEmpty) {
      return "Password is required";
    }

    if (value.length < 6) {
      return "Password must be at least 6 characters";
    }

    return null;
  }

  static String? confirmPassword(
      String password,
      String confirmPassword,
      ) {
    if (confirmPassword.trim().isEmpty) {
      return "Confirm password is required";
    }

    if (password != confirmPassword) {
      return "Passwords do not match";
    }

    return null;
  }
}