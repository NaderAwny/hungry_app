import 'package:dio/dio.dart';
import 'package:hungry/core/network/api__service.dart';
import 'package:hungry/core/network/api_error.dart';
import 'package:hungry/core/network/api_exptions.dart';
import 'package:hungry/features/home/data/model/productmodel.dart';
import 'package:hungry/features/home/data/model/sideoptions.dart';
import 'package:hungry/features/home/data/model/toppingmodel.dart';

class ProductRepo {
  final ApiService apiservice = ApiService();

  Future<List<Productmodel>> getproduct() async {
    try {
      final response = await apiservice.get('/products');

      if (response is ApiError) {
        throw response;
      }

      if (response is Map<String, dynamic>) {
        final data = response['data'];
        if (data is List) {
          return data
              .whereType<Map<String, dynamic>>()
              .map(Productmodel.fromJson)
              .toList();
        }
      }

      if (response is List) {
        return response
            .whereType<Map<String, dynamic>>()
            .map(Productmodel.fromJson)
            .toList();
      }

      throw ApiError(message: 'Unexpected response while fetching products');
      // ignore: deprecated_member_use
    } on DioError catch (error) {
      throw ApiExptions.handlerError(error);
    } on ApiError {
      rethrow;
    } catch (error) {
      throw ApiError(message: error.toString());
    }
  }
  //get topping

  Future<List<Toppingmodel>> gettopping() async {
    try {
      final response = await apiservice.get('/toppings');

      if (response is ApiError) {
        throw response;
      }

      if (response is Map<String, dynamic>) {
        final data = response['data'];
        if (data is List) {
          return data
              .whereType<Map<String, dynamic>>()
              .map(Toppingmodel.fromJson)
              .toList();
        }
      }

      if (response is List) {
        return response
            .whereType<Map<String, dynamic>>()
            .map(Toppingmodel.fromJson)
            .toList();
      }

      throw ApiError(message: 'Unexpected response while fetching products');
      // ignore: deprecated_member_use
    } on DioError catch (error) {
      throw ApiExptions.handlerError(error);
    } on ApiError {
      rethrow;
    } catch (error) {
      throw ApiError(message: error.toString());
    }
  }

  //get side options
  Future<List<Sideoptionsmodel>> getsideoptions() async {
    try {
      final response = await apiservice.get('/side-options');

      if (response is ApiError) {
        throw response;
      }

      if (response is Map<String, dynamic>) {
        final data = response['data'];
        if (data is List) {
          return data
              .whereType<Map<String, dynamic>>()
              .map(Sideoptionsmodel.fromJson)
              .toList();
        }
      }

      if (response is List) {
        return response
            .whereType<Map<String, dynamic>>()
            .map(Sideoptionsmodel.fromJson)
            .toList();
      }

      throw ApiError(message: 'Unexpected response while fetching products');
      // ignore: deprecated_member_use
    } on DioError catch (error) {
      throw ApiExptions.handlerError(error);
    } on ApiError {
      rethrow;
    } catch (error) {
      throw ApiError(message: error.toString());
    }
  }
}
