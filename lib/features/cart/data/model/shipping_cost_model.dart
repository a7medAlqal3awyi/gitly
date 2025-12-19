import '../../domain/entites/shipping_cost_entity.dart';

class ShippingCostModel extends ShippingCostEntity {
  ShippingCostModel(
      {required super.id,
      required super.city,
      required super.shippingTime,
      required super.cost});
  factory ShippingCostModel.fromJson(Map<String, dynamic> Json) {
    return ShippingCostModel(
        id: Json['id'],
        city: Json['city'],
        shippingTime: Json['shippingTime'],
        cost: Json['cost']);
  }
}
