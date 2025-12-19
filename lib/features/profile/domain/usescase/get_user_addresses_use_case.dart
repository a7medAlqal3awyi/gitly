import 'package:dartz/dartz.dart';
import 'package:giftly/core/base_use_case/base_use_case.dart';
import 'package:giftly/core/error/failure.dart';
import '../baserepository/profile_base_repository.dart';
import '../entites/address_entity.dart';


class GetUserAddressesUseCase extends BaseUseCase<List<AddressEntity>,NoParameters>{
  ProfileBaseRepository profileBaseRepository;
  GetUserAddressesUseCase (this.profileBaseRepository);
  @override
  Future<Either<Failure, List<AddressEntity>>> call( NoParameters parameters)async {
    return await profileBaseRepository.getUserAddresses();
  }
}