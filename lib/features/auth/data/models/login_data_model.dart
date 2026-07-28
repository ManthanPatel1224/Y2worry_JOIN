import 'user_model.dart';

class LoginDataModel {
  final String accessToken;
  final String tokenType;
  final UserModel user;

  LoginDataModel({
    required this.accessToken,
    required this.tokenType,
    required this.user,
  });

  factory LoginDataModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return LoginDataModel(
      accessToken: json["access_token"] ?? "",
      tokenType: json["token_type"] ?? "",
      user: UserModel.fromJson(json["user"] ?? {}),
    );
  }
}