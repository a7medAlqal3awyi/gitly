import 'package:equatable/equatable.dart';

class OrderEntity extends Equatable {
  final int? id;
  final int? quantity;
  final String? orderDate;
  final String? status;
  final dynamic? total;
  final List<String>? orderItemPhoto;
  OrderEntity(
      {required this.id,
      required this.quantity,
      required this.orderDate,
      required this.status,
      required this.total,
      required this.orderItemPhoto});

  @override
  List<Object?> get props => [
        id,
        quantity,
        orderDate,
        status,
        total,
        orderItemPhoto,
      ];
}
