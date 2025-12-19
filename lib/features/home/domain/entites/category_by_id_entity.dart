import 'package:equatable/equatable.dart';
import 'package:giftly/features/home/domain/entites/product_entity.dart';

class CategoryByIdEntity extends Equatable {
  final dynamic ? id;
  final String? name;
  final String ?description;
  final List<ProductEntity>?products;
  final String ?userName;

  final String ?filePath;

  final int ?productsCount;

  final int ?orders;

  final dynamic ?userAvgRating;

  CategoryByIdEntity(
      {required this.id, required this.name, required this.description, required this.products, required this.userName, required this.filePath, required this.productsCount, required this.orders, required this.userAvgRating});


  @override
  List<Object?> get props =>
      [
        id,
        name,
        description,
        products,
        userName,
        filePath,
        productsCount,
        orders,
        userAvgRating,
      ];

}