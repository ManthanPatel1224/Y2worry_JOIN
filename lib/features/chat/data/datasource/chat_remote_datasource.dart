import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

import '../../../../core/constants/api_paths.dart';
import '../../../../core/network/client/api_client.dart';
import '../../../../core/network/excaptions/api_exceptions.dart';
import '../../../../core/network/response/api_response.dart';
import '../models/chat_message_model.dart';
import '../models/chat_model.dart';

class ChatRemoteDataSource {
  ChatRemoteDataSource(this._apiClient);

  final ApiClient _apiClient;

  //==================================================
  // GET CONVERSATIONS
  //==================================================

  Future<List<ChatModel>> getConversations() async {
    try {
      final Response response = await _apiClient.dio.get(
        ApiConstants.chatConversations,
      );

      final apiResponse = ApiResponse<Map<String, dynamic>>.fromJson(
        response.data,
        (json) => json as Map<String, dynamic>,
      );

      if (!apiResponse.isSuccess || apiResponse.data == null) {
        throw ApiException(apiResponse.message);
      }

      return (apiResponse.data!["conversations"] as List? ?? [])
          .map((e) => ChatModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    } catch (e) {
      if (e is ApiException) rethrow;
      throw const ApiException("Something went wrong.");
    }
  }

  //==================================================
  // GET MESSAGES
  //==================================================

  Future<List<ChatMessageModel>> getMessages({required int chatId}) async {
    try {
      final Response response = await _apiClient.dio.get(
        ApiConstants.chatMessages(chatId),
        queryParameters: {"per_page": 50},
      );

      final apiResponse = ApiResponse<List<dynamic>>.fromJson(
        response.data,
        (json) => json as List<dynamic>,
      );

      if (!apiResponse.isSuccess || apiResponse.data == null) {
        throw ApiException(apiResponse.message);
      }

      final messages = apiResponse.data!
          .map((e) => ChatMessageModel.fromJson(e as Map<String, dynamic>))
          .toList();

      for (final message in messages) {
        debugPrint("------------ CHAT MESSAGE ------------");
        debugPrint("Type      : ${message.messageType}");
        debugPrint("Attachment: ${message.attachment}");
        debugPrint("Message   : ${message.message}");
        debugPrint("--------------------------------------");
      }

      return messages;
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    } catch (e) {
      if (e is ApiException) rethrow;
      throw const ApiException("Something went wrong.");
    }
  }

  //==================================================
  // SEND TEXT MESSAGE
  //==================================================

  Future<ChatMessageModel> sendMessage({
    required int chatId,
    required String message,
  }) async {
    try {
      final Response response = await _apiClient.dio.post(
        ApiConstants.sendChatMessage(chatId),
        data: {"message": message, "message_type": "text"},
      );

      final apiResponse = ApiResponse<Map<String, dynamic>>.fromJson(
        response.data,
        (json) => json as Map<String, dynamic>,
      );

      if (!apiResponse.isSuccess || apiResponse.data == null) {
        throw ApiException(apiResponse.message);
      }

      return ChatMessageModel.fromJson(apiResponse.data!);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    } catch (e) {
      if (e is ApiException) rethrow;
      throw const ApiException("Unable to send message.");
    }
  }

  //==================================================
  // SEND ATTACHMENT
  //==================================================

  Future<ChatMessageModel> sendAttachment({
    required int chatId,
    required File file,
    required String messageType,
    String message = "",
  }) async {
    try {
      final formData = FormData.fromMap({
        "message": message,
        "message_type": messageType,
        "attachment_file": await MultipartFile.fromFile(
          file.path,
          filename: file.path.split('/').last,
        ),
      });

      final Response response = await _apiClient.dio.post(
        ApiConstants.sendChatMessage(chatId),
        data: formData,
        options: Options(contentType: "multipart/form-data"),
      );

      final apiResponse = ApiResponse<Map<String, dynamic>>.fromJson(
        response.data,
        (json) => json as Map<String, dynamic>,
      );

      if (!apiResponse.isSuccess || apiResponse.data == null) {
        throw ApiException(apiResponse.message);
      }

      return ChatMessageModel.fromJson(apiResponse.data!);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    } catch (e) {
      if (e is ApiException) rethrow;
      throw const ApiException("Unable to send attachment.");
    }
  }

  //==================================================
  // MARK CHAT AS SEEN
  //==================================================

  Future<void> markChatAsSeen({required int chatId}) async {
    try {
      final Response response = await _apiClient.dio.post(
        ApiConstants.markChatSeen(chatId),
      );

      final apiResponse = ApiResponse<dynamic>.fromJson(
        response.data,
        (json) => json,
      );

      if (!apiResponse.isSuccess) {
        throw ApiException(apiResponse.message);
      }
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    } catch (e) {
      if (e is ApiException) rethrow;
      throw const ApiException("Unable to mark conversation as seen.");
    }
  }

  //==================================================
  // UNREAD COUNT
  //==================================================

  Future<int> getUnreadCount() async {
    try {
      final Response response = await _apiClient.dio.get(
        ApiConstants.unreadChatCount,
      );

      final apiResponse = ApiResponse<Map<String, dynamic>>.fromJson(
        response.data,
        (json) => json as Map<String, dynamic>,
      );

      if (!apiResponse.isSuccess || apiResponse.data == null) {
        throw ApiException(apiResponse.message);
      }

      return apiResponse.data!["count"] ?? 0;
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    } catch (e) {
      if (e is ApiException) rethrow;
      throw const ApiException("Something went wrong.");
    }
  }
}
