import 'package:dio/dio.dart';

import '../../../../core/error/exception.dart';
import '../../../../core/network/api_constant.dart';
import '../../../../core/network/error_message_model.dart';
import '../../../../core/utils/constant.dart';
import '../../../../core/utils/dio_helper.dart';
import '../../../authentication/data/model/user_data_model.dart';
import '../../domain/usescase/get_address_use_ case.dart';
import '../model/address_model.dart';
import '../model/order_details._model.dart';
import '../model/order_model.dart';

abstract class ProfileBaseRemoteDataSource {
  Future<UserDataModel> changePassword(Map<String, dynamic> body);
  Future<UserDataModel> updateUser(Map<String, dynamic> body);
  Future<AddressModel> addAddress(Map<String, dynamic> body);
  Future<AddressModel> editAddress(Map<String, dynamic> body);
  Future< List<AddressModel>> getUserAddresses();
  Future< AddressModel> getAddress(int getAddressParameters);
  Future<UserDataModel> addProfilePhoto( FormData  body);
  Future<UserDataModel> logOut();
  Future<UserDataModel> getUser();
  Future<UserDataModel> cancelOrder(int id );
  Future<UserDataModel> reOrder(int id );
  Future<OrderDetailsModel> getSpecificOrder(int id );
  Future<List<OrderModel>>getAllOrders();

}

class ProfileRemoteDataSource extends ProfileBaseRemoteDataSource {
  @override
  Future<UserDataModel> changePassword(Map<String, dynamic> body) async {
    try {
      final response = await DioHelper.postData(
        token: token,
        url: ApiConstant.changePassword,
        data: body,
      );
      return UserDataModel.fromJson(response.data);
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }

  @override
  Future<UserDataModel> logOut()  async {
    try {
      final response = await DioHelper.postData(
        token: token,
        url: ApiConstant.logOut,
      );
      return UserDataModel.fromJson(response.data);
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }

  @override
  Future<UserDataModel> getUser()async {
    try {
      final response = await DioHelper.getData(
        bearerToken: token,
        url: ApiConstant.getUser,
      );
      return UserDataModel.fromJson(response.data);
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }

  @override
  Future<UserDataModel> updateUser(Map<String, dynamic> body) async {
    try {
      final response = await DioHelper.putData(
        token: token,
        url: ApiConstant.updateUser,
        data: body,
      );
      return UserDataModel.fromJson(response.data);
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }

  @override
  Future<UserDataModel> addProfilePhoto( FormData  body)async {
    try {
      final response = await DioHelper.putData(
        token: token,
        url: ApiConstant.addProfilePhoto,
        data: body,
      );
      return UserDataModel.fromJson(response.data);
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }

  @override
  Future<AddressModel> addAddress(Map<String, dynamic> body)async {
    try {
      final response = await DioHelper.postData(
        token: token,
        url: ApiConstant.addAddress,
        data: body,
      );
      return AddressModel.fromJson(response.data);
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }

  @override
  Future<AddressModel> editAddress(Map<String, dynamic> body) async {
    try {
      final response = await DioHelper.putData(
        token: token,
        url: ApiConstant.editAddress,
        data: body,
      );
      return AddressModel.fromJson(response.data);
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }

  @override
  Future<AddressModel> getAddress(int getAddressParameters) async {
    try {
      final response = await DioHelper.getData(
        bearerToken: token,
        url: ApiConstant.getAddress,query: {"id":getAddressParameters}
      );
      return AddressModel.fromJson(response.data);
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }
  @override
  Future<List<AddressModel>> getUserAddresses() async {
    try {
      final response = await DioHelper.getData(
        bearerToken: token,
        url: ApiConstant.getUserAddresses,
      );

      List<AddressModel> addresses = (response.data as List)
          .map((addressJson) => AddressModel.fromJson(addressJson))
          .toList();

      return addresses;
    } on DioException catch (error) {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(error.response!.data),
      );
    }
  }
  @override
  Future<List<OrderModel>> getAllOrders() async {
    try {
      final response = await DioHelper.getData(bearerToken: token,
        url: ApiConstant.getAllOrders,
      );
      return   (response.data as List<dynamic>)
          .map((e) => OrderModel.fromJson(e))
          .toList();
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }

  @override
  Future<UserDataModel> cancelOrder(int id) async {
    try {
      final response = await DioHelper.putData(
          token: token,
          url: ApiConstant.cancelOrder(id: id),
      );
      return UserDataModel.fromJson(response.data);
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }

  @override
  Future<UserDataModel> reOrder(int id)  async {
    try {
      final response = await DioHelper.putData(
        token: token,
        url: ApiConstant.reOrder(id: id),
      );
      return UserDataModel.fromJson(response.data);
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }

  @override
  Future<OrderDetailsModel> getSpecificOrder(int id) async {
    try {
      final response = await DioHelper.getData(
          bearerToken: token,
          url: ApiConstant.getSpecificOrder(id: id),
      );
      return OrderDetailsModel.fromJson(response.data);
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }

}
