class AuthServices {
  static const String _email  = "technoZman@gmail.com";
  static const String _password = "technoZ123";

  static bool login(String email, String password) {
    if (email == _email && password == _password) {
      return true;
    }
    return false;
  }

}