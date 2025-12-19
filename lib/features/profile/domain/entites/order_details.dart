import 'package:equatable/equatable.dart';

import '../../../cart/domain/entites/cart_entity.dart';
import '../../../home/domain/entites/product_entity.dart';
import 'order_entity.dart';

class OrderDetailsEntity extends Equatable {
  final int? orderId;
  final String? status;
  final int? quantity;
  final List<ProductEntity>? orderItems;
  final ShippingAddress? shippingAddress;
  final OrderSummary? orderSummary;
  final String? paymentId;

  OrderDetailsEntity(
      {required this.orderId, required this.status, required this.quantity, required this.orderItems, required this.shippingAddress, required this.orderSummary, required this.paymentId});

  @override
  List<Object?> get props =>
      [
        orderId,
        status,
        quantity,
        orderItems,
        shippingAddress,
        orderSummary,
        paymentId,
      ];
}


class ShippingAddress extends Equatable {
  final String? region;
  final String? city;
  final String? country;
  final String? addressDetails;

  ShippingAddress(
      {required this.region, required this.city, required this.country, required this.addressDetails});

  @override
  List<Object?> get props => [region, city, country, addressDetails];

}


