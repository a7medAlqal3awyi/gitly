import 'package:dartz/dartz.dart';
import 'package:giftly/core/base_use_case/base_use_case.dart';
import 'package:giftly/core/error/failure.dart';

import '../baserepository/home_base_repository.dart';
import '../entites/category_by_id_entity.dart';

class GetUserWithHisProductsUseCase extends BaseUseCase<CategoryByIdEntity,String>{
  final   HomeBaseRepository homeBaseRepository;
  GetUserWithHisProductsUseCase(this.homeBaseRepository);
  @override
  Future<Either<Failure,CategoryByIdEntity>> call(String  parameters)async  {
    return await homeBaseRepository.getUserWithHisProducts(parameters);

  }
}