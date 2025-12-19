import 'package:dartz/dartz.dart';
import 'package:giftly/core/base_use_case/base_use_case.dart';
import 'package:giftly/core/error/failure.dart';
import 'package:giftly/features/home/domain/entites/product_entity.dart';

import '../baserepository/home_base_repository.dart';

class GetAllProductFavouritesUseCase extends BaseUseCase<List<ProductEntity>,NoParameters>{
  final   HomeBaseRepository homeBaseRepository;
  GetAllProductFavouritesUseCase(this.homeBaseRepository);
  @override
  Future<Either<Failure, List<ProductEntity>>> call(NoParameters parameters)async  {
    return await homeBaseRepository.getAllProductFavourites();

  }
}