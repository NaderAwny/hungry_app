import 'package:dio/dio.dart';
import 'package:hungry/core/network/api__service.dart';
import 'package:hungry/core/network/api_error.dart';
import 'package:hungry/core/network/api_exptions.dart';
import 'package:hungry/features/cart/data/cartmodel.dart';
import 'package:hungry/features/cart/data/ordercartmodel.dart';

class Cartrepo {
  final ApiService _apiService = ApiService();
  // add to cart
  Future<void> addcart(cartreqestmodel cart) async {
    try {
      // ignore: unused_local_variable
      final responce = await _apiService.post('/cart/add', cart.tojson());
      //  throw ApiError(message: 'product added succfuley');

      // ignore: deprecated_member_use
    } on DioError catch (error) {
      throw ApiExptions.handlerError(error);
    } catch (error) {
      throw ApiError(message: error.toString());
    }
  }

  // get to cart
  // ignore: body_might_complete_normally_nullable
  Future<GetCartResponse?> getcart() async {
    final responce = await _apiService.get('/cart');

    try {
      if (responce is ApiError) {
        throw ApiError(message: responce.message);
      }
      return GetCartResponse.fromJson(responce);
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }

  // delete from cart
  Future<void> deletefromcart(int id) async {
    try {
      final responce = await _apiService.delete("/cart/remove/$id");
      if (responce is ApiError) {
        throw ApiError(message: responce.message);
      }
      // ignore: deprecated_member_use
    } on DioError catch (error) {
      throw ApiExptions.handlerError(error);
    }
  }
}
