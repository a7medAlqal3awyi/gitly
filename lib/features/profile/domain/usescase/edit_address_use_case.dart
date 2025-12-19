import 'package:dartz/dartz.dart';
import 'package:giftly/core/base_use_case/base_use_case.dart';
import 'package:giftly/core/error/failure.dart';

import '../../../authentication/domain/entites/user_data_entity.dart';
import '../baserepository/profile_base_repository.dart';
import '../entites/address_entity.dart';


class EditAddressUseCase extends BaseUseCase<AddressEntity,Map<String,dynamic>>{
  ProfileBaseRepository profileBaseRepository;
  EditAddressUseCase (this.profileBaseRepository);
  @override
  Future<Either<Failure, AddressEntity>> call(Map<String, dynamic> parameters)async {
    return await profileBaseRepository.editAddress(parameters);
  }

}