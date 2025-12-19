import 'package:dartz/dartz.dart';
import 'package:giftly/core/base_use_case/base_use_case.dart';
import 'package:giftly/core/error/failure.dart';

import '../baserepository/home_base_repository.dart';
import '../entites/product_by_id_entity.dart';

class GetProductByIdUseCase extends BaseUseCase<ProductByIdEntity,int>{
  final   HomeBaseRepository homeBaseRepository;
  GetProductByIdUseCase(this.homeBaseRepository);
  @override
  Future<Either<Failure,ProductByIdEntity>> call(int parameters)async  {
    return await homeBaseRepository.getProductById(parameters);

  }
}