import 'package:dio/dio.dart';

import '../../../../core/error/exception.dart';
import '../../../../core/network/api_constant.dart';
import '../../../../core/network/error_message_model.dart';
import '../../../../core/utils/constant.dart';
import '../../../../core/utils/dio_helper.dart';
import '../../../authentication/data/model/user_data_model.dart';
import '../../../cart/domain/usescase/delete_item_from_cart_use_case.dart';
import '../../../cart/data/model/cart_model.dart';
import '../../../home/data/model/product_model.dart';
import '../../domain/usescase/choose_shipping_cart_use_case.dart';
import '../../domain/usescase/create_order_use_case.dart';
import '../../../profile/data/model/order_model.dart';
import '../model/shipping_cost_model.dart';

abstract class CartBaseRemoteDataSource{

  Future<ProductModel>addProductToCart(FormData formData);
  Future<CartModel>getCart();
  Future<CartModel>chooseShippingCart(ChooseShippingCartParameters chooseShippingCartParameters);
  Future<UserDataModel>deleteItemFromCart( DeleteItemFromCartParameters deleteItemFromCartParameters);
  Future<UserDataModel>increaseItemInCart( DeleteItemFromCartParameters deleteItemFromCartParameters);
  Future<UserDataModel>decreaseItemInCart( DeleteItemFromCartParameters deleteItemFromCartParameters);
  Future<UserDataModel>createOrder( CreateOrderParameters createOrderParameters);
  Future<List<ShippingCostModel>>getAllShippingCost();

}
class CartRemoteDataSource extends CartBaseRemoteDataSource{


  @override
  Future<ProductModel> addProductToCart(FormData formData) async {
    try {
      final response = await DioHelper.postData(data: formData,token:token,
        url: ApiConstant.cart,
      );
      return  ProductModel.fromJson(response.data);
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }

  @override
  Future<CartModel> getCart() async {
    try {
      final response = await DioHelper.getData(bearerToken:token,
        url: ApiConstant.getCart,
      );
      return  CartModel.fromJson(response.data);
    } on DioException catch (error) {

      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }

  @override
  Future<UserDataModel> deleteItemFromCart(DeleteItemFromCartParameters deleteItemFromCartParameters)async {
    try {
      final response = await DioHelper.deleteData(token:token,
        query: {
          "cartid":deleteItemFromCartParameters.cartId,
          "Itemid":deleteItemFromCartParameters.itemId,
        },

        url: ApiConstant.deleteCart,
      );
      return  UserDataModel.fromJson(response.data);
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }

  @override
  Future<UserDataModel> decreaseItemInCart(DeleteItemFromCartParameters deleteItemFromCartParameters)async {
    try {
      final response = await DioHelper.postData(token:token,
        query: {
          "cartid":deleteItemFromCartParameters.cartId,
          "Itemid":deleteItemFromCartParameters.itemId,
        },
        url: ApiConstant.decrease,
      );
      return  UserDataModel.fromJson(response.data);
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }

  @override
  Future<UserDataModel> increaseItemInCart(DeleteItemFromCartParameters deleteItemFromCartParameters) async {
    try {
      final response = await DioHelper.postData(token:token,
        query: {
          "cartid":deleteItemFromCartParameters.cartId,
          "Itemid":deleteItemFromCartParameters.itemId,
        },

        url: ApiConstant.increase,
      );
      return  UserDataModel.fromJson(response.data);
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }

  @override
  Future<List<ShippingCostModel>> getAllShippingCost()async {
    try {
      final response = await DioHelper.getData(bearerToken: token,
        url: ApiConstant.getAllShippingCost,
      );
      return   (response.data as List<dynamic>)
          .map((e) => ShippingCostModel.fromJson(e))
          .toList();
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }

  @override
  Future<CartModel> chooseShippingCart(ChooseShippingCartParameters chooseShippingCartParameters) async {
    try {
      final response = await DioHelper.postData(token:token,
        query: {
          "ShippingId":chooseShippingCartParameters.shippingId,
          "CartId":chooseShippingCartParameters.cartId,
        },

        url: ApiConstant.chooseShippingCart,
      );
      return  CartModel.fromJson(response.data);
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }

  @override
  Future<UserDataModel> createOrder(CreateOrderParameters createOrderParameters)async {
    try {
      final response = await DioHelper.postData(token:token,
        data: {
          "shippingCostId":createOrderParameters.shippingId,
          "CartId":createOrderParameters.cartId,
          "addressId":createOrderParameters.addressId,
        },

        url: ApiConstant.createOrder,
      );
      return  UserDataModel.fromJson(response.data);
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }



}