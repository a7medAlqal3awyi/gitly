import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:giftly/core/base_use_case/base_use_case.dart';
import 'package:giftly/core/error/failure.dart';
import 'package:giftly/features/authentication/domain/entites/user_data_entity.dart';
import '../baserepository/profile_base_repository.dart';
import '../entites/address_entity.dart';
import '../entites/order_details.dart';
class GetSpecificOrderUseCase extends BaseUseCase<OrderDetailsEntity,int>{
  ProfileBaseRepository profileBaseRepository;
  GetSpecificOrderUseCase (this.profileBaseRepository);
  @override
  Future<Either<Failure, OrderDetailsEntity>> call( int  parameters)async {
    return await profileBaseRepository.getSpecificOrder(parameters);
  }
}
