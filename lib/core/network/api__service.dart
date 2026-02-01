import 'package:dio/dio.dart';
import 'package:hungry/core/network/api_exptions.dart';
import 'package:hungry/core/network/dio-clinet.dart';

class ApiService {
  final Dioclinet _dioclinet = Dioclinet();

  ///Curd METHODS

  //get
  Future<dynamic> get(String endPoint) async {
    try {
      final respoonce = await _dioclinet.dio.get(endPoint);
      return respoonce.data;

      // ignore: deprecated_member_use
    } on DioError catch (error) {
      return ApiExptions.handlerError(error);
    }
  }

  //post
  Future<dynamic> post(String endPoint, dynamic body) async {
    try {
      final respoonce = await _dioclinet.dio.post(endPoint, data: body);
      return respoonce.data;

      // ignore: deprecated_member_use
    } on DioError catch (error) {
      return ApiExptions.handlerError(error);
    }
  }

  //put

  Future<dynamic> put(String endPoint, dynamic body) async {
    try {
      final respoonce = await _dioclinet.dio.put(endPoint, data: body);
      return respoonce.data;

      // ignore: deprecated_member_use
    } on DioError catch (error) {
      return ApiExptions.handlerError(error);
    }
  }

  //delete

  Future<dynamic> delete(String endPoint) async {
    try {
      final respoonce = await _dioclinet.dio.delete(endPoint);
      return respoonce.data;

      // ignore: deprecated_member_use
    } on DioError catch (error) {
      return ApiExptions.handlerError(error);
    }
  }
}
