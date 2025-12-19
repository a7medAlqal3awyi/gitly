import 'package:dartz/dartz.dart';
import 'package:giftly/core/base_use_case/base_use_case.dart';
import 'package:giftly/core/error/failure.dart';
import 'package:giftly/features/home/domain/entites/product_entity.dart';

import '../baserepository/home_base_repository.dart';

class SearchByNameUseCase extends BaseUseCase<List<ProductEntity>,String >{
  final   HomeBaseRepository homeBaseRepository;
  SearchByNameUseCase(this.homeBaseRepository);
  @override
  Future<Either<Failure, List<ProductEntity>>> call(String parameters)async  {
    return await homeBaseRepository.searchByName(parameters);

  }
}