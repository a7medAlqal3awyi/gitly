import 'package:dartz/dartz.dart';
import 'package:giftly/core/error/failure.dart';
import 'package:giftly/features/authentication/domain/entites/user_data_entity.dart';
abstract class AuthBaseRepository {
  Future<Either<Failure,UserDataEntity>>login(Map<String ,dynamic>body);
  Future<Either<Failure,UserDataEntity>>register(Map<String ,dynamic>body);
  Future<Either<Failure,UserDataEntity>>forgetPassword(Map<String ,dynamic>body);
  Future<Either<Failure,UserDataEntity>>verifyCode(Map<String ,dynamic>body);
  Future<Either<Failure,UserDataEntity>>resendCode(Map<String ,dynamic>body);
  Future<Either<Failure,UserDataEntity>>logOut();
  Future<Either<Failure,UserDataEntity>>resetPassword(Map<String ,dynamic>body);
}