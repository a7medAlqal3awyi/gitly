import '../../../authentication/data/model/user_data_model.dart';
import '../../domain/entites/product_by_id_entity.dart';

class ProductByIdModel extends ProductByIdEntity {

  ProductByIdModel(
      {required super.id,
      required super.name,
      required super.isActive,
      required super.description,
      required super.numOfPhotos,
      required super.normalMinDate,
      required super.normalMaxDate,
      required super.urgentMinDate,
      required super.urgentMaxDate,
      required super.totalPrice,
      required super.urgentPrice,
      required super.text,
      required super.date,
      required super.isFavorite,
      required super.user,
      required super.categoryName,
      required super.colors,
      required super.sizes,
      required super.photos,
      required super.priceAfterSale,
      required super.avgRating});


  factory ProductByIdModel.fromJson(Map<String, dynamic> Json) {
    return ProductByIdModel(isActive:Json['isActive'] ,
        isFavorite:Json['isFav'] ,
        id: Json['id'],
        name: Json['name'],
        description: Json['description'],
        numOfPhotos: Json['numOfPhotos'],
        normalMinDate: Json['normalMinDate'],
        normalMaxDate: Json['normalMaxDate'],
        urgentMinDate: Json['urgentMinDate'],
        urgentMaxDate: Json['urgentMaxDate'],
        totalPrice: Json['totalPrice'],
        urgentPrice: Json['urgentPrice'],
        text: Json['text'],
        date: Json['date'],
        user:
        Json['user'] != null && Json['user'] is Map<String, dynamic>
            ? UserDataModel.fromJson(Json['user'])
            : null       ,
        categoryName: Json['categoryName'],
        colors: Json["colors"] == null ? null : List<String>.from(
            Json["colors"]),
        sizes: Json["sizes"] == null ? null : List<String>.from(
            Json["sizes"]),
        photos: Json["photos"] == null ? null : List<String>.from(
            Json["photos"]),
        priceAfterSale: Json['priceAfterSale'],
        avgRating: Json['avgRating']
    );
  }
}
