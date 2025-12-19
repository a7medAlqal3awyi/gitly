import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:giftly/core/base_use_case/base_use_case.dart';
import 'package:giftly/core/error/failure.dart';
import 'package:giftly/features/home/domain/entites/product_entity.dart';

import '../../../home/domain/baserepository/home_base_repository.dart';
import '../../../home/domain/entites/category_by_id_entity.dart';
import '../baserepository/cart_base_repository.dart';

class AddProductToCartUseCase extends BaseUseCase<ProductEntity,FormData>{
  final CartBaseRepository cartBaseRepository;
  AddProductToCartUseCase(this.cartBaseRepository);
  @override
  Future<Either<Failure,ProductEntity>> call(FormData parameters)async  {
    return await cartBaseRepository.addProductToCart(parameters);

  }
}