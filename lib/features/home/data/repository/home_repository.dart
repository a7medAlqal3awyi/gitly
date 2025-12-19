import 'package:dartz/dartz.dart';
import 'package:dio/src/form_data.dart';

import 'package:giftly/core/error/failure.dart';
import 'package:giftly/features/cart/domain/entites/cart_entity.dart';
import 'package:giftly/features/home/domain/entites/category_by_id_entity.dart';
import 'package:giftly/features/home/domain/entites/color_size_entity.dart';
import 'package:giftly/features/home/domain/entites/product_by_id_entity.dart';

import 'package:giftly/features/home/domain/entites/product_entity.dart';
import 'package:giftly/features/cart/domain/usescase/delete_item_from_cart_use_case.dart';

import '../../../../core/error/exception.dart';
import '../../../authentication/domain/entites/user_data_entity.dart';
import '../../domain/baserepository/home_base_repository.dart';
import '../datasource/home_data_source.dart';

class HomeRepository extends HomeBaseRepository {

  final HomeBaseRemoteDataSource homeBaseRemoteDataSource;
  HomeRepository(this.homeBaseRemoteDataSource);

  @override
  Future<Either<Failure, List<ProductEntity>>> getAllCategory()  async {
    try {
      final result = await homeBaseRemoteDataSource.getAllCategory();
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }

  @override
  Future<Either<Failure, CategoryByIdEntity>> getCategoryById(int id) async {
    try {
      final result = await homeBaseRemoteDataSource.getCategoryById(id);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }

  @override
  Future<Either<Failure, ProductByIdEntity>> getProductById(int id) async {
    try {
      final result = await homeBaseRemoteDataSource.getProductById(id);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }

  @override
  Future<Either<Failure, CategoryByIdEntity>> getUserWithHisProducts(String id)async {
    try {
      final result = await homeBaseRemoteDataSource.getUserWithHisProducts(id);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> searchByName(String ProductName) async {
    try {
      final result = await homeBaseRemoteDataSource.searchByName(ProductName);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }


  @override
  Future<Either<Failure, UserDataEntity>> addFavourite(int productId)async {
    try {
      final result = await homeBaseRemoteDataSource.addFavourite(productId);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }

  @override
  Future<Either<Failure, UserDataEntity>> deleteFavourite(int productId)async {
    try {
      final result = await homeBaseRemoteDataSource.deleteFavourite(productId);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> getAllProductFavourites() async {
    try {
      final result = await homeBaseRemoteDataSource.getAllProductFavourites();
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> getAllProducts()async {
    try {
      final result = await homeBaseRemoteDataSource.getAllProducts();
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> filterSearch(Map<String, dynamic> body) async {
    try {
      final result = await homeBaseRemoteDataSource.filterSearch(body);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }

  @override
  Future<Either<Failure, List<ColorSizeEntity>>> getAllColors() async {
    try {
      final result = await homeBaseRemoteDataSource.getAllColors();
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }

  @override
  Future<Either<Failure, List<ColorSizeEntity>>> getAllSizes() async {
    try {
      final result = await homeBaseRemoteDataSource.getAllSizes();
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }


}