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

  factory LoginResponseModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return LoginResponseModel(
      accessToken: json["access_token"] ?? "",
      tokenType: json["token_type"] ?? "",
      user: UserModel.fromJson(
        json["user"] ?? {},
      ),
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