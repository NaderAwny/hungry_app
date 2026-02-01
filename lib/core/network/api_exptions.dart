import 'package:dio/dio.dart';
import 'package:hungry/core/network/api_error.dart';

class ApiExptions {
  // ignore: deprecated_member_use
  static ApiError handlerError(DioError error) {
    final statuescode = error.response?.statusCode;
    final data = error.response?.data;
    if (statuescode != null) {
      if (data is Map<String, dynamic> && data['message'] != null) {
        return ApiError(message: data["message"], statuscode: statuescode);
      }
    }
    if (statuescode == 429) {
      throw ApiError(
        message: "⚠ Too many requests. Please wait a moment and try again.",
      );
    }

    if (statuescode == 302) {
      throw ApiError(message: " This email actually exits");
    }
    print(statuescode);
    print(data);
    switch (error.type) {
      // ignore: deprecated_member_use
      case DioErrorType.connectionTimeout:
        return ApiError(message: "Bad connection");
      // ignore: deprecated_member_use
      case DioErrorType.badResponse:
        return ApiError(message: "This is not found?please try again");

      default:
        return ApiError(message: 'some thing went Wrong');
    }
  }
}
