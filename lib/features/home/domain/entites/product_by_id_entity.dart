import 'package:equatable/equatable.dart';
import '../../../authentication/domain/entites/user_data_entity.dart';
class ProductByIdEntity extends Equatable {
  final int? id;
  final String? name;
  final String? description;
  final int? numOfPhotos;
  final int? normalMinDate;
  final int? normalMaxDate;
  final int? urgentMinDate;
  final int? urgentMaxDate;
  final dynamic totalPrice;
  final dynamic urgentPrice;
  final bool? text;
  final bool? date;
  final UserDataEntity? user;
  final String? categoryName;
  final List<String>? colors;
  final List<String>? sizes;
  final List<String>? photos;
  final dynamic priceAfterSale;
  final dynamic avgRating;
  final bool ?isFavorite;
  final bool ?isActive;

  ProductByIdEntity(
      {required this.id,required this.isFavorite,
        required this.name,
        required this.isActive,
      required this.description,
      required this.numOfPhotos,
      required this.normalMinDate,
      required this.normalMaxDate,
      required this.urgentMinDate,
      required this.urgentMaxDate,
      required this.totalPrice,
      required this.urgentPrice,
      required this.text,
      required this.date,
      required this.user,
      required this.categoryName,
      required this.colors,
      required this.sizes,
      required this.photos,
      required this.priceAfterSale,
      required this.avgRating});

  @override
  List<Object?> get props => [
    isActive,
        id,
        name,
        description,
        numOfPhotos,
        normalMinDate,
        normalMaxDate,
        urgentMinDate,
        urgentMaxDate,
        totalPrice,
        urgentPrice,
        text,
        date,
        user,
        categoryName,
        colors,
        sizes,
        photos,
        priceAfterSale,
        avgRating,
      ];
}
