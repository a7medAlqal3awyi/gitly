import '../../../cart/data/model/cart_model.dart';
import '../../../home/data/model/product_model.dart';
import '../../domain/entites/order_details.dart';
import 'order_model.dart';

class OrderDetailsModel extends OrderDetailsEntity {
  OrderDetailsModel(
      {required super.orderId,
      required super.status,
      required super.quantity,
      required super.orderItems,
      required super.shippingAddress,
      required super.orderSummary,
      required super.paymentId});

  factory OrderDetailsModel.fromJson(Map<String, dynamic> Json) {return OrderDetailsModel(
      orderId: Json['orderId'],
      status: Json['status'],
      quantity: Json['quantity'],
      orderItems:Json['orderItems']!=null? (Json['orderItems'] as List)
      .map((e) => ProductModel.fromJson(e))
      .toList():null,
      shippingAddress:  Json['shippingAddress'] != null && Json['shippingAddress'] is Map<String, dynamic> ? ShippingAddressModel.fromJson(Json['shippingAddress']) : null

    ,  orderSummary:    Json['orderSummary'] != null && Json['orderSummary'] is Map<String, dynamic> ? OrderSummaryModel.fromJson(Json['orderSummary']) : null
    ,
      paymentId: Json['paymentId']
  );}


  }

class ShippingAddressModel extends ShippingAddress {
  ShippingAddressModel(
      {required super.region,
      required super.city,
      required super.country,
      required super.addressDetails});

  factory ShippingAddressModel.fromJson(Map<String, dynamic> Json) {
    return ShippingAddressModel(
        region: Json['region'],
        city: Json['city'],
        country: Json['country'],
        addressDetails: Json['addressDetails']);
  }
}
