 import 'package:dio/dio.dart';
import '../../../../core/error/exception.dart';
import '../../../../core/network/api_constant.dart';
import '../../../../core/network/error_message_model.dart';
import '../../../../core/utils/constant.dart';
import '../../../../core/utils/dio_helper.dart';
import '../../../authentication/data/model/user_data_model.dart';
import '../../../cart/domain/usescase/delete_item_from_cart_use_case.dart';
import '../../../cart/data/model/cart_model.dart';
import '../model/category_by_id_model.dart';
import '../model/color_size_model.dart';
import '../model/product_by_id_model.dart';
import '../model/product_model.dart';

abstract class HomeBaseRemoteDataSource {
  Future<List<ProductModel>> getAllCategory();
  Future<List<ColorSizeModel>> getAllColors();
  Future<List<ColorSizeModel>> getAllSizes();
  Future<List<ProductModel>> filterSearch(Map<String,dynamic>body );
  Future<List<ProductModel>> getAllProducts();
  Future<List<ProductModel>> getAllProductFavourites();
  Future<List<ProductModel>> searchByName(String ProductName);
  Future<CategoryByIdModel> getCategoryById(int id);
  Future<CategoryByIdModel> getUserWithHisProducts(String id);
  Future<ProductByIdModel> getProductById(int id);
  Future<UserDataModel> addFavourite(int productId);
  Future<UserDataModel> deleteFavourite(int productId);
}

class HomeRemoteDataSource extends HomeBaseRemoteDataSource {
  @override
  Future<List<ProductModel>> getAllCategory() async {
    try {
      final response = await DioHelper.getData(
        url: ApiConstant.getAllCategory,
      );
      return (response.data as List<dynamic>)
          .map((e) => ProductModel.fromJson(e))
          .toList();
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }

  @override
  Future<CategoryByIdModel> getCategoryById(int id) async {
    try {
      final response = await DioHelper.getData(        query: {"token":token},

        url: ApiConstant.getCategoryById(id: id),
      );
      return CategoryByIdModel.fromJson(response.data);
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }

  @override
  Future<ProductByIdModel> getProductById(int id) async {
    try {
      final response = await DioHelper.getData(        query: {"token":token},

        url: ApiConstant.getProductById(id: id),
      );
      return ProductByIdModel.fromJson(response.data);
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }

  @override
  Future<CategoryByIdModel> getUserWithHisProducts(String id) async {
    try {
      final response = await DioHelper.getData(        query: {"token":token},

        url: ApiConstant.getUserWithHisProducts(id: id),
      );
      return CategoryByIdModel.fromJson(response.data);
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }

  @override
  Future<List<ProductModel>> searchByName(String ProductName) async {
    try {
      final response = await DioHelper.getData(        query: {"token":token},

        url: ApiConstant.searchByName(ProductName: ProductName),
      );
      return (response.data as List<dynamic>)
          .map((e) => ProductModel.fromJson(e))
          .toList();
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }






  @override
  Future<UserDataModel> addFavourite(int productId) async {
    try {
      final response = await DioHelper.postData(
        token: token,
        query: {
          "ProductId": productId,
        },
        url: ApiConstant.addFavourite,
      );
      return UserDataModel.fromJson(response.data);
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }

  @override
  Future<UserDataModel> deleteFavourite(int productId) async {
    try {
      final response = await DioHelper.postData(
        token: token,
        query: {
          "ProductId": productId,
        },
        url: ApiConstant.deleteFavourite,
      );
      return UserDataModel.fromJson(response.data);
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }

  @override
  Future<List<ProductModel>> getAllProductFavourites() async {
    try {
      final response = await DioHelper.getData(bearerToken:token ,
        query: {"token":token},
        url: ApiConstant.getAllFavorites,
      );
      return (response.data as List<dynamic>)
          .map((e) => ProductModel.fromJson(e))
          .toList();
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }

  @override
  Future<List<ProductModel>> getAllProducts()  async {
    try {
      final response = await DioHelper.getData(
        bearerToken: token ,
        url: ApiConstant.getAllProducts,
      );
      return (response.data as List<dynamic>)
          .map((e) => ProductModel.fromJson(e))
          .toList();
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }

  @override
  Future<List<ProductModel>> filterSearch(Map<String, dynamic> body) async {
    try {
      final response = await DioHelper.getData(
        query:body ,
        bearerToken: token ,
        url: ApiConstant.filterSearch,
      );
      return (response.data as List<dynamic>)
          .map((e) => ProductModel.fromJson(e))
          .toList();
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }

  @override
  Future<List<ColorSizeModel>> getAllColors()  async {
    try {
      final response = await DioHelper.getData(
        url: ApiConstant.getAllColors,
      );
      return (response.data as List<dynamic>)
          .map((e) => ColorSizeModel.fromJson(e))
          .toList();
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }

  @override
  Future<List<ColorSizeModel>> getAllSizes()  async {
    try {
      final response = await DioHelper.getData(
        url: ApiConstant.getAllSizes,
      );
      return (response.data as List<dynamic>)
          .map((e) => ColorSizeModel.fromJson(e))
          .toList();
    } on DioException catch (error) {
      throw ServerException(
          errorMessageModel: ErrorMessageModel.fromJson(error.response!.data));
    }
  }
}
