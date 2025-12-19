import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:giftly/core/base_use_case/base_use_case.dart';
import 'package:giftly/core/error/failure.dart';
import 'package:giftly/features/cart/domain/entites/cart_entity.dart';
import '../baserepository/cart_base_repository.dart';

class ChooseShippingCartUseCase extends BaseUseCase<CartEntity,ChooseShippingCartParameters>{
  final CartBaseRepository cartBaseRepository;
  ChooseShippingCartUseCase(this.cartBaseRepository);
  @override
  Future<Either<Failure,CartEntity>> call(ChooseShippingCartParameters parameters)async  {
    return await cartBaseRepository.chooseShippingCart(parameters);

  }
}

class ChooseShippingCartParameters extends Equatable {
  final String ?cartId;

  final int? shippingId;

  ChooseShippingCartParameters({required this.cartId, required this.shippingId});

  @override
  List<Object?> get props => [cartId, shippingId];


}