import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:giftly/core/error/failure.dart';
import 'package:giftly/features/home/domain/entites/product_entity.dart';

import '../../../authentication/domain/entites/user_data_entity.dart';
import '../../../cart/domain/entites/cart_entity.dart';
import '../entites/category_by_id_entity.dart';
import '../entites/color_size_entity.dart';
import '../entites/product_by_id_entity.dart';
import '../../../cart/domain/usescase/delete_item_from_cart_use_case.dart';

abstract class HomeBaseRepository{
  Future<Either<Failure,List<ProductEntity>>>getAllCategory();
  Future<Either<Failure,List<ProductEntity>>>filterSearch(Map<String,dynamic>body );
  Future<Either<Failure,List<ProductEntity>>>getAllProducts();
  Future<Either<Failure,CategoryByIdEntity>>getCategoryById(int id);
  Future<Either<Failure,ProductByIdEntity>>getProductById(int id);
  Future<Either<Failure,CategoryByIdEntity>>getUserWithHisProducts(String id);
  Future<Either<Failure,List<ProductEntity>>>searchByName(String ProductName);
  Future<Either<Failure,UserDataEntity>>addFavourite(int productId);
  Future<Either<Failure,UserDataEntity>>deleteFavourite(int productId);
  Future<Either<Failure,List<ProductEntity>>>getAllProductFavourites();
  Future<Either<Failure,List<ColorSizeEntity>>>getAllColors();
  Future<Either<Failure,List<ColorSizeEntity>>>getAllSizes();

}