import 'package:dartz/dartz.dart';

import 'package:giftly/core/error/failure.dart';

import 'package:giftly/features/authentication/domain/entites/user_data_entity.dart';

import '../../../../core/error/exception.dart';
import '../../domain/base_repository/auth_base_repository.dart';
import '../datasource/auth_data_source.dart';

class AuthRepository  extends   AuthBaseRepository{
  final AuthBaseRemoteDataSource authBaseRemoteDataSource;
  AuthRepository(this.authBaseRemoteDataSource);
@override
Future<Either<Failure, UserDataEntity>> login(Map<String, dynamic> body) async {
  try {
    final result = await authBaseRemoteDataSource.login(body);
    return Right(result);
  } on ServerException catch (failure) {
    return Left(ServerFailure(failure.errorMessageModel.message));
  }
}


  @override
  Future<Either<Failure, UserDataEntity>> register(Map<String, dynamic> body) async {
    try {
      final result = await authBaseRemoteDataSource.register(body);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }


  @override
  Future<Either<Failure, UserDataEntity>> forgetPassword(Map<String, dynamic> body) async {
    try {
      final result = await authBaseRemoteDataSource.forgetPassword(body);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }


  @override
  Future<Either<Failure, UserDataEntity>> verifyCode(Map<String, dynamic> body)async {
    try {
      final result = await authBaseRemoteDataSource.verifyCode(body);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }


  @override
  Future<Either<Failure, UserDataEntity>> resendCode(Map<String, dynamic> body) async {
    try {
      final result = await authBaseRemoteDataSource.resendCode(body);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }




  @override
  Future<Either<Failure, UserDataEntity>> resetPassword(Map<String, dynamic> body) async {
    try {
      final result = await authBaseRemoteDataSource.resetPassword(body);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }












  @override
  Future<Either<Failure, UserDataEntity>> logOut() {
    // TODO: implement logOut
    throw UnimplementedError();
  }








}