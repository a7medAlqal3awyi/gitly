import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:giftly/core/error/failure.dart';
import 'package:giftly/features/authentication/domain/entites/user_data_entity.dart';
import 'package:giftly/features/profile/domain/entites/order_details.dart';
import '../../../../core/error/exception.dart';
import '../../domain/baserepository/profile_base_repository.dart';
import '../../domain/entites/address_entity.dart';
import '../../domain/entites/order_entity.dart';
import '../datasource/profile_data_source.dart';
class ProfileRepository  extends   ProfileBaseRepository{
  final ProfileBaseRemoteDataSource profileBaseRemoteDataSource;
  ProfileRepository(this.profileBaseRemoteDataSource);
@override
Future<Either<Failure, UserDataEntity>> changePassword(Map<String, dynamic> body) async {
  try {
    final result = await profileBaseRemoteDataSource.changePassword(body);
    return Right(result);
  } on ServerException catch (failure) { 
    return Left(ServerFailure(failure.errorMessageModel.message));
  }
}

  @override
  Future<Either<Failure, UserDataEntity>> logOut() async {
    try {
      final result = await profileBaseRemoteDataSource.logOut();
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }

  @override
  Future<Either<Failure, UserDataEntity>> getUser()  async {
    try {
      final result = await profileBaseRemoteDataSource.getUser();
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }

  @override
  Future<Either<Failure, UserDataEntity>> updateUser(Map<String, dynamic> body)  async {
    try {
      final result = await profileBaseRemoteDataSource.updateUser(body);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }

  @override
  Future<Either<Failure, UserDataEntity>> addProfilePhoto( FormData  body) async {
    try {
      final result = await profileBaseRemoteDataSource.addProfilePhoto(body);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }

  @override
  Future<Either<Failure, AddressEntity>> addAddress(Map<String, dynamic> body) async {
    try {
      final result = await profileBaseRemoteDataSource.addAddress(body);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }

  @override
  Future<Either<Failure, AddressEntity>> editAddress(Map<String, dynamic> body)async {
    try {
      final result = await profileBaseRemoteDataSource.editAddress(body);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }

  @override
  Future<Either<Failure, AddressEntity>> getAddress(int getAddressParameters) async {
    try {
      final result = await profileBaseRemoteDataSource.getAddress(getAddressParameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }

  @override
  Future<Either<Failure, List<AddressEntity>>> getUserAddresses()  async {
    try {
      final result = await profileBaseRemoteDataSource.getUserAddresses();
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }

  @override
  Future<Either<Failure, List<OrderEntity>>> getAllOrders() async {
    try {
      final result = await profileBaseRemoteDataSource.getAllOrders();
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }

  @override
  Future<Either<Failure, UserDataEntity>> cancelOrder(int id) async {
    try {
      final result = await profileBaseRemoteDataSource.cancelOrder(id);

      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }

  @override
  Future<Either<Failure, UserDataEntity>> reOrder(int id) async {
    try {
      final result = await profileBaseRemoteDataSource.reOrder(id);

      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }}

  @override
  Future<Either<Failure, OrderDetailsEntity>> getSpecificOrder(int id)async {
    try {
      final result = await profileBaseRemoteDataSource.getSpecificOrder(id);

      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }}}

