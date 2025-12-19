import 'package:dartz/dartz.dart';
import 'package:giftly/core/base_use_case/base_use_case.dart';
import 'package:giftly/core/error/failure.dart';

import '../../../authentication/domain/entites/user_data_entity.dart';
import '../baserepository/profile_base_repository.dart';


class GetUserUseCase extends BaseUseCase<UserDataEntity,NoParameters>{
  ProfileBaseRepository profileBaseRepository;
  GetUserUseCase (this.profileBaseRepository);
  @override
  Future<Either<Failure, UserDataEntity>> call( NoParameters parameters)async {
    return await profileBaseRepository.getUser();
  }
}