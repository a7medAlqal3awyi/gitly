import '../../domain/entites/order_entity.dart';

class OrderModel extends OrderEntity {
  OrderModel(
      {required super.id,
      required super.quantity,
      required super.orderDate,
      required super.status,
      required super.total,
      required super.orderItemPhoto,
});

  factory OrderModel.fromJson(Map<String, dynamic> Json) {
    return OrderModel(
      id: Json['id'],
      quantity: Json['quantity'],
      orderDate: Json['orderDate'],
      status: Json['status'],
      total: Json['total'],
      orderItemPhoto: Json["orderItemPhoto"] == null
          ? null
          : List.from(Json['orderItemPhoto']),

    );
  }
}
