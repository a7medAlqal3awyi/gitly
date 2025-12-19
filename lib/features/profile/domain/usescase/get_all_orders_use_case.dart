import 'package:dartz/dartz.dart';
import 'package:giftly/core/base_use_case/base_use_case.dart';
import 'package:giftly/core/error/failure.dart';
import 'package:giftly/features/profile/domain/entites/order_entity.dart';
import '../../../cart/domain/baserepository/cart_base_repository.dart';
import '../baserepository/profile_base_repository.dart';
class GetAllOrdersUseCase extends BaseUseCase<List<OrderEntity>,NoParameters>{
  final   ProfileBaseRepository profileBaseRepository;
  GetAllOrdersUseCase(this.profileBaseRepository);
  @override
  Future<Either<Failure, List<OrderEntity>>> call(NoParameters parameters)async  {
    return await profileBaseRepository.getAllOrders();

  }
}