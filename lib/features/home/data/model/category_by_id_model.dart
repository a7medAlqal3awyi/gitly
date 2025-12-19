import 'package:giftly/features/home/data/model/product_model.dart';

import '../../domain/entites/category_by_id_entity.dart';

class CategoryByIdModel extends CategoryByIdEntity{
  CategoryByIdModel({required super.id, required super.name, required super.description, required super.products, required super.userName, required super.filePath, required super.productsCount, required super.orders, required super.userAvgRating});



  factory CategoryByIdModel.fromJson(Map<String, dynamic> Json) {
    return CategoryByIdModel(
        id: Json['id'],
        description: Json['description'],
        name: Json['name'],
        products:  (Json['products'] as List)
            .map((e) => ProductModel.fromJson(e))
            .toList(), userName: Json['userName'], filePath: Json['filePath'], productsCount: Json['productsCount'],
      orders: Json['orders'],
        userAvgRating:Json['userAvgRating']

      
      


    );
  }


}