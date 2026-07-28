// import 'package:dio/dio.dart';
//
// import '../../../features/auth/data/services/auth_api_service.dart';
// import '../api_client.dart';
//
// class TestApi {
//
//   Future<int?> apiTest() async {
//     final dio = ApiClient().dio;
//     final res =  await dio.get("/posts");
//     return res.statusCode;
//   }
//
//   Future<Response> testLogin() async{
//     final api = AuthApiService();
//
//     final res = await api.login(email: "technoZman@gmail.com", password: "technoZ123");
//     return res.data["token"];
//   }
//
//
// }