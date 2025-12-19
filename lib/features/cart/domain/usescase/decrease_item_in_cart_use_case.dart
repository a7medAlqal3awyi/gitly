import 'package:dartz/dartz.dart';
import 'package:giftly/core/base_use_case/base_use_case.dart';
import 'package:giftly/core/error/failure.dart';
import '../../../authentication/domain/entites/user_data_entity.dart';
import '../../../home/domain/baserepository/home_base_repository.dart';
import '../baserepository/cart_base_repository.dart';
import 'delete_item_from_cart_use_case.dart';

class DecreaseItemInCartUseCase extends BaseUseCase<UserDataEntity, DeleteItemFromCartParameters> {
  final CartBaseRepository cartBaseRepository;

  DecreaseItemInCartUseCase(this.cartBaseRepository);

  @override
  Future<Either<Failure, UserDataEntity>> call(DeleteItemFromCartParameters parameters) async {
    return await cartBaseRepository.decreaseItemInCart(parameters);
  }
}