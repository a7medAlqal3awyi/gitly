import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:giftly/core/base_use_case/base_use_case.dart';
import 'package:giftly/core/error/failure.dart';

import '../../../authentication/domain/entites/user_data_entity.dart';
import '../baserepository/profile_base_repository.dart';


class AddProfilePhotoUseCase extends BaseUseCase<UserDataEntity,FormData>{
  ProfileBaseRepository profileBaseRepository;
  AddProfilePhotoUseCase (this.profileBaseRepository);
  @override
  Future<Either<Failure, UserDataEntity>> call(FormData parameters)async {
    return await profileBaseRepository.addProfilePhoto(parameters);
  }

}