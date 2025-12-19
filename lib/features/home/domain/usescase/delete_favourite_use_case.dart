import 'package:dartz/dartz.dart';
import 'package:giftly/core/base_use_case/base_use_case.dart';
import 'package:giftly/core/error/failure.dart';

import '../../../authentication/domain/entites/user_data_entity.dart';
import '../baserepository/home_base_repository.dart';
import '../entites/category_by_id_entity.dart';

class DeleteFavouriteUseCase extends BaseUseCase<UserDataEntity,int>{
  final   HomeBaseRepository homeBaseRepository;
  DeleteFavouriteUseCase(this.homeBaseRepository);
  @override
  Future<Either<Failure,UserDataEntity>> call(int parameters)async  {
    return await homeBaseRepository.deleteFavourite(parameters);

  }
}