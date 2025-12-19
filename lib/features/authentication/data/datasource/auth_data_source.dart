import 'package:dio/dio.dart';
import 'package:giftly/features/authentication/data/model/user_data_model.dart';
import '../../../../core/error/exception.dart';
import '../../../../core/network/api_constant.dart';
import '../../../../core/network/error_message_model.dart';
import '../../../../core/utils/dio_helper.dart';
abstract class AuthBaseRemoteDataSource{
  Future<UserDataModel>login(Map<String,dynamic>body);
  Future<UserDataModel>register(Map<String,dynamic>body);
  Future<UserDataModel>forgetPassword(Map<String,dynamic>body);
  Future<UserDataModel>verifyCode(Map<String,dynamic>body);
  Future<UserDataModel>resendCode(Map<String,dynamic>body);
  Future<UserDataModel>resetPassword(Map<String,dynamic>body);
}
class AuthRemoteDataSource extends AuthBaseRemoteDataSource{
  @override
  Future<UserDataModel> login(Map<String, dynamic> body) async {
    try {
      final response = await DioHelper.postData(
          url: ApiConstant.login,
          data: body,);
      return UserDataModel.fromJson(response.data);
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }
  @override
  Future<UserDataModel> register(Map<String, dynamic> body) async {
    try {
      final response = await DioHelper.postData(
        url: ApiConstant.register,
        data: body,);
      return UserDataModel.fromJson(response.data);
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }

  @override
  Future<UserDataModel> forgetPassword(Map<String, dynamic> body)async {
    try {
      final response = await DioHelper.postData(
        url: ApiConstant.forgetPassword,
        data: body,);
      return UserDataModel.fromJson(response.data);
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }

  @override
  Future<UserDataModel> verifyCode(Map<String, dynamic> body) async {
    try {
      final response = await DioHelper.postData(
        url: ApiConstant.verifyCode,
        data: body,);
      return UserDataModel.fromJson(response.data);
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }

  @override
  Future<UserDataModel> resendCode(Map<String, dynamic> body)async {
    try {
      final response = await DioHelper.getData(
        url: ApiConstant.resendCode,
        data: body,);
      return UserDataModel.fromJson(response.data);
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }

  @override
  Future<UserDataModel> resetPassword(Map<String, dynamic> body)async {
    try {
      final response = await DioHelper.postData(
        url: ApiConstant.resetPassword,
        data: body,);
      return UserDataModel.fromJson(response.data);
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }
}