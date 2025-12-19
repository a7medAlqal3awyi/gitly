import 'package:dartz/dartz.dart';
import 'package:giftly/core/base_use_case/base_use_case.dart';
import 'package:giftly/core/error/failure.dart';
import 'package:giftly/features/home/domain/entites/product_entity.dart';

import '../baserepository/home_base_repository.dart';

class FilterSearchUseCase extends BaseUseCase<List<ProductEntity>,Map<String ,dynamic>>{
  final   HomeBaseRepository homeBaseRepository;
  FilterSearchUseCase(this.homeBaseRepository);
  @override
  Future<Either<Failure, List<ProductEntity>>> call(Map<String ,dynamic> parameters)async  {
    return await homeBaseRepository.filterSearch(parameters);

  }
}