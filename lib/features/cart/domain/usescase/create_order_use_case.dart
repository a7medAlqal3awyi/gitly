import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:giftly/core/base_use_case/base_use_case.dart';
import 'package:giftly/core/error/failure.dart';
import 'package:giftly/features/cart/domain/entites/cart_entity.dart';
import '../../../authentication/domain/entites/user_data_entity.dart';
import '../baserepository/cart_base_repository.dart';

class CreateOrderUseCase extends BaseUseCase<UserDataEntity,CreateOrderParameters>{
  final CartBaseRepository cartBaseRepository;
  CreateOrderUseCase(this.cartBaseRepository);
  @override
  Future<Either<Failure,UserDataEntity>> call(CreateOrderParameters parameters)async  {
    return await cartBaseRepository.createOrder(parameters);

  }
}

class CreateOrderParameters extends Equatable {
  final String ?cartId;

  final int? shippingId;
  final int? addressId;

  CreateOrderParameters( {required this.addressId,required this.cartId, required this.shippingId});

  @override
  List<Object?> get props => [cartId, shippingId,addressId,];


}