import 'package:dartz/dartz.dart';
import 'package:dio/src/form_data.dart';

import 'package:giftly/core/error/failure.dart';
import 'package:giftly/features/cart/domain/entites/cart_entity.dart';
import 'package:giftly/features/profile/domain/entites/order_entity.dart';
import 'package:giftly/features/cart/domain/entites/shipping_cost_entity.dart';
import 'package:giftly/features/cart/domain/usescase/choose_shipping_cart_use_case.dart';
import 'package:giftly/features/cart/domain/usescase/create_order_use_case.dart';

import 'package:giftly/features/home/domain/entites/product_entity.dart';
import 'package:giftly/features/cart/domain/usescase/delete_item_from_cart_use_case.dart';

import '../../../../core/error/exception.dart';
import '../../../authentication/domain/entites/user_data_entity.dart';
import '../../domain/baserepository/cart_base_repository.dart';
import '../datasource/cart_data_source.dart';


class CartRepository extends CartBaseRepository {

  final CartBaseRemoteDataSource cartBaseRemoteDataSource;
  CartRepository(this.cartBaseRemoteDataSource);



  @override
  Future<Either<Failure, ProductEntity>> addProductToCart(FormData formData)async {
    try {
      final result = await cartBaseRemoteDataSource.addProductToCart(formData);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }

  @override
  Future<Either<Failure, CartEntity>> getCart()async {
    try {
      final result = await cartBaseRemoteDataSource.getCart();
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }

  @override
  Future<Either<Failure, UserDataEntity>> deleteItemFromCart(DeleteItemFromCartParameters deleteItemFromCartParameters) async {
    try {
      final result = await cartBaseRemoteDataSource.deleteItemFromCart(deleteItemFromCartParameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }

  @override
  Future<Either<Failure, UserDataEntity>> decreaseItemInCart(DeleteItemFromCartParameters deleteItemFromCartParameters) async {
    try {
      final result = await cartBaseRemoteDataSource.decreaseItemInCart(deleteItemFromCartParameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }

  @override
  Future<Either<Failure, UserDataEntity>> increaseItemInCart(DeleteItemFromCartParameters deleteItemFromCartParameters) async {
    try {
      final result = await cartBaseRemoteDataSource.increaseItemInCart(deleteItemFromCartParameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }

  @override
  Future<Either<Failure, List<ShippingCostEntity>>> getAllShippingCost() async {
    try {
      final result = await cartBaseRemoteDataSource.getAllShippingCost();
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }

  @override
  Future<Either<Failure, CartEntity>> chooseShippingCart(ChooseShippingCartParameters chooseShippingCartParameters) async {
    try {
      final result = await cartBaseRemoteDataSource.chooseShippingCart(chooseShippingCartParameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }

  @override
  Future<Either<Failure, UserDataEntity>> createOrder(CreateOrderParameters createOrderParameters) async {
    try {
      final result = await cartBaseRemoteDataSource.createOrder(createOrderParameters);
      return Right(result);
    } on ServerException catch (failure) {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }




}