import 'user_model.dart';

class LoginResponseModel {
  final String accessToken;
  final String tokenType;
  final UserModel user;

  const LoginResponseModel({
    required this.accessToken,
    required this.tokenType,
    required this.user,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    final response = json["data"] is Map<String, dynamic>
        ? json["data"] as Map<String, dynamic>
        : json;

    return LoginResponseModel(
      accessToken: response["access_token"] ?? "",
      tokenType: response["token_type"] ?? "",
      user: UserModel.fromJson(response["user"] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "access_token": accessToken,
      "token_type": tokenType,
      "user": user.toJson(),
    };
  }
}
