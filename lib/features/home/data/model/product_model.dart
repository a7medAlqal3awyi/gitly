import 'package:giftly/features/home/domain/entites/product_entity.dart';

class ProductModel extends ProductEntity {
  ProductModel(
      {required super.id,
      required super.description,
      required super.isActive,
      required super.isFavorite,
      required super.colors,
      required super.name,
      required super.totalPrice,
      required super.priceAfterSale,
      required super.photoUrl,
      required super.avgRating});

  factory ProductModel.fromJson(Map<String, dynamic> Json) {
    return ProductModel(isActive:Json['isActive'] ,isFavorite:Json['isFav'] ,
        id: Json['id']!=null?Json['id']:Json['productId'],
        description: Json['description'],
        colors:  Json["colors"] == null ? null : List<String>.from(
    Json["colors"]),
        name: Json['name'],
        totalPrice: Json['totalPrice']!=null?Json['totalPrice']:Json['price'],
        priceAfterSale: Json['priceAfterSale'],
        photoUrl:
        Json['photoURL'] != null ? Json['photoURL'] : Json['photoUrl']!= null?Json['photoUrl']:Json['photo'],
        avgRating: Json['avgRating']);
  }
}
