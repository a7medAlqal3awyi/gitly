import 'package:equatable/equatable.dart';
class ProductEntity extends Equatable {
  final int ? id;
  final String? name;
  final dynamic ?totalPrice;
  final dynamic ?priceAfterSale;
  final String ?photoUrl;
  final String ?description;
  final dynamic ?avgRating;
  final List<String>? colors;
  final bool? isActive;
  final bool ?isFavorite;

  const ProductEntity(
      {required this.id,
      required this.isFavorite,
      required this.isActive,
      required this.description,
      required this.colors,
      required this.name,
      required this.totalPrice,
      required this.priceAfterSale,
      required this.photoUrl,
      required this.avgRating});

  @override
  List<Object?> get props => [
    isActive,isFavorite,
        id,
        name,
        totalPrice,
        priceAfterSale,
        photoUrl,
        avgRating,
        colors,
        description
      ];
}
