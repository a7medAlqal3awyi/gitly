import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:giftly/core/error/failure.dart';
import 'package:giftly/features/home/domain/entites/product_entity.dart';
import '../../../authentication/domain/entites/user_data_entity.dart';
import '../entites/cart_entity.dart';
import '../../../profile/domain/entites/order_entity.dart';
import '../entites/shipping_cost_entity.dart';
import '../usescase/choose_shipping_cart_use_case.dart';
import '../usescase/create_order_use_case.dart';
import '../usescase/delete_item_from_cart_use_case.dart';

abstract class CartBaseRepository{
  Future<Either<Failure,ProductEntity>>addProductToCart(FormData formData );
  Future<Either<Failure,CartEntity>>getCart( );
  Future<Either<Failure,UserDataEntity>>deleteItemFromCart( DeleteItemFromCartParameters deleteItemFromCartParameters);
  Future<Either<Failure,UserDataEntity>>increaseItemInCart( DeleteItemFromCartParameters deleteItemFromCartParameters);
  Future<Either<Failure,UserDataEntity>>decreaseItemInCart( DeleteItemFromCartParameters deleteItemFromCartParameters);
  Future<Either<Failure,List<ShippingCostEntity>>>getAllShippingCost( );
  Future<Either<Failure,CartEntity>>chooseShippingCart(ChooseShippingCartParameters  chooseShippingCartParameters );
  Future<Either<Failure,UserDataEntity>>createOrder(CreateOrderParameters  createOrderParameters );


}