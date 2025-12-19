import 'package:dartz/dartz.dart';
import 'package:giftly/core/base_use_case/base_use_case.dart';
import 'package:giftly/core/error/failure.dart';

import '../baserepository/home_base_repository.dart';
import '../entites/category_by_id_entity.dart';

class GetCategoryByIdUseCase extends BaseUseCase<CategoryByIdEntity,int>{
  final   HomeBaseRepository homeBaseRepository;
  GetCategoryByIdUseCase(this.homeBaseRepository);
  @override
  Future<Either<Failure,CategoryByIdEntity>> call(int parameters)async  {
    return await homeBaseRepository.getCategoryById(parameters);

  }
}