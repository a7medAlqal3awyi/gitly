import 'package:dartz/dartz.dart';
import 'package:giftly/core/base_use_case/base_use_case.dart';
import 'package:giftly/core/error/failure.dart';
import 'package:giftly/features/cart/domain/entites/cart_entity.dart';

import '../../../home/domain/baserepository/home_base_repository.dart';
import '../../../home/domain/entites/product_by_id_entity.dart';
import '../baserepository/cart_base_repository.dart';

class GetCartUseCase extends BaseUseCase<CartEntity,NoParameters>{
  final CartBaseRepository cartBaseRepository;  GetCartUseCase(this.cartBaseRepository);
  @override
  Future<Either<Failure,CartEntity>> call(NoParameters parameters)async  {
    return await cartBaseRepository.getCart();

  }
}