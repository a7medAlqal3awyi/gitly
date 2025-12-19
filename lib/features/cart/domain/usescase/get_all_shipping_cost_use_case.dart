import 'package:dartz/dartz.dart';
import 'package:giftly/core/base_use_case/base_use_case.dart';
import 'package:giftly/core/error/failure.dart';
import '../baserepository/cart_base_repository.dart';
import '../entites/shipping_cost_entity.dart';
class GetAllShippingCostUseCase extends BaseUseCase<List<ShippingCostEntity>,NoParameters>{
  final   CartBaseRepository cartBaseRepository;
  GetAllShippingCostUseCase(this.cartBaseRepository);
  @override
  Future<Either<Failure, List<ShippingCostEntity>>> call(NoParameters parameters)async  {
    return await cartBaseRepository.getAllShippingCost();

  }
}