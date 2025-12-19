import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:giftly/core/base_use_case/base_use_case.dart';
import 'package:giftly/core/error/failure.dart';
import 'package:giftly/features/cart/domain/entites/cart_entity.dart';
import '../../../authentication/domain/entites/user_data_entity.dart';
import '../../../home/domain/baserepository/home_base_repository.dart';
import '../baserepository/cart_base_repository.dart';

class DeleteItemFromCartUseCase extends BaseUseCase<UserDataEntity, DeleteItemFromCartParameters> {
  final CartBaseRepository cartBaseRepository;
  DeleteItemFromCartUseCase(this.cartBaseRepository);

  @override
  Future<Either<Failure, UserDataEntity>> call(DeleteItemFromCartParameters parameters) async {
    return await cartBaseRepository.deleteItemFromCart(parameters);
  }
}


class DeleteItemFromCartParameters extends Equatable {
  final String ?cartId;

  final String? itemId;

  DeleteItemFromCartParameters({required this.cartId, required this.itemId});

  @override
  List<Object?> get props => [cartId, itemId];


}