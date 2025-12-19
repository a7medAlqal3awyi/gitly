import 'package:equatable/equatable.dart';

class ShippingCostEntity extends Equatable {
  final int ?id;
  final String ?city;
  final String ?shippingTime;
  final dynamic? cost;

  ShippingCostEntity(
      {required this.id, required this.city, required this.shippingTime, required this.cost});
  @override
  List<Object?> get props => [id, city, shippingTime, cost];
}