part of 'cart_cubit.dart';

@immutable
abstract  class CartState {}

 class CartInitial extends CartState {}


class UpLoadImagesProductState extends CartState {}
class PickImageSuccessState extends CartState {}
class AddQuantityState extends CartState {}
class RemoveQuantityState extends CartState {}
class PickFileSuccessState extends CartState {}
class PickImageErrorState extends CartState {}
class PickFileErrorState extends CartState {}
class CartCitySelectedState extends CartState {}

class ChangeBottomNavState extends CartState {}
class ChangeUrgentState extends CartState {}
class AddProductToCartSuccessState extends CartState {
  AddProductToCartSuccessState();
}
class AddProductToCartLoadingState extends CartState {}
class AddProductToCartErrorState extends CartState {
  final String errorMessage;
  AddProductToCartErrorState(this.errorMessage);
}






class GetCartSuccessState extends CartState {
 final  CartEntity cartEntity;

  GetCartSuccessState(this.cartEntity);
}
class GetCartLoadingState extends CartState {}
class GetCartErrorState extends CartState {
  final String errorMessage;
  GetCartErrorState(this.errorMessage);
}

class DeleteItemFromCartSuccessState extends CartState {
  DeleteItemFromCartSuccessState();
}
class DeleteItemFromCartLoadingState extends CartState {}
class DeleteItemFromCartErrorState extends CartState {
  final String errorMessage;
  DeleteItemFromCartErrorState(this.errorMessage);
}


class  IncreaseItemInCartSuccessState extends CartState {
  IncreaseItemInCartSuccessState();
}
class IncreaseItemInCartLoadingState extends CartState {}
class IncreaseItemInCartErrorState extends CartState {
  final String errorMessage;
  IncreaseItemInCartErrorState(this.errorMessage);
}




class  DecreaseItemInCartSuccessState extends CartState {
  DecreaseItemInCartSuccessState();
}
class DecreaseItemInCartLoadingState extends CartState {}
class DecreaseItemInCartErrorState extends CartState {
  final String errorMessage;
  DecreaseItemInCartErrorState(this.errorMessage);
}


class  GetAllShippingCostSuccessState extends CartState {
  GetAllShippingCostSuccessState();
}
class GetAllShippingCostLoadingState extends CartState {}
class GetAllShippingCostErrorState extends CartState {
  final String errorMessage;
  GetAllShippingCostErrorState(this.errorMessage);
}


class  ChooseShippingCartSuccessState extends CartState {
final   CartEntity chooseShippingCarts;

  ChooseShippingCartSuccessState(this.chooseShippingCarts);
}
class  ChooseShippingCartLoadingState extends CartState {}
class  ChooseShippingCartErrorState extends CartState {
  final String errorMessage;
  ChooseShippingCartErrorState(this.errorMessage);
}




class  CreateOrderSuccessState extends CartState {
}
class  CreateOrderLoadingState extends CartState {}
class  CreateOrderErrorState extends CartState {
  final String errorMessage;
  CreateOrderErrorState(this.errorMessage);
}

