import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:giftly/core/error/failure.dart';
import 'package:giftly/features/authentication/domain/entites/user_data_entity.dart';

import '../entites/address_entity.dart';
import '../entites/order_details.dart';
import '../entites/order_entity.dart';
import '../usescase/get_address_use_ case.dart';

abstract class ProfileBaseRepository {
  Future<Either<Failure, UserDataEntity>> changePassword(Map<String, dynamic> body);
  Future<Either<Failure, UserDataEntity>> updateUser(Map<String, dynamic> body);
  Future<Either<Failure, AddressEntity>> addAddress(Map<String, dynamic> body);
  Future<Either<Failure, AddressEntity>> editAddress(Map<String, dynamic> body);
  Future<Either<Failure, List<AddressEntity>>> getUserAddresses();
  Future<Either<Failure, AddressEntity>> getAddress(int id);
  Future<Either<Failure, UserDataEntity>> addProfilePhoto( FormData formData);
  Future<Either<Failure, UserDataEntity>> logOut();
  Future<Either<Failure, UserDataEntity>> getUser();
  Future<Either<Failure,List<OrderEntity>>>getAllOrders( );
  Future<Either<Failure,UserDataEntity>>cancelOrder(int id  );
  Future<Either<Failure,UserDataEntity>>reOrder(int id  );
  Future<Either<Failure,OrderDetailsEntity>>getSpecificOrder(int id  );

}
