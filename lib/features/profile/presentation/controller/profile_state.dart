part of 'profile_cubit.dart';

@immutable
abstract class ProfileState {}

 class ProfileInitial extends ProfileState {}
 class ProfileAddressSelected extends ProfileState {

  ProfileAddressSelected();
 }


class  UploadImageState extends ProfileState {}
class  ChangePasswordLoadingState extends ProfileState {}
class ChangePasswordErrorState extends ProfileState {
  final String errorMessage;

  ChangePasswordErrorState(this.errorMessage);
}
class ChangePasswordSuccessState extends ProfileState {
  final   UserDataEntity userDataEntity;
  ChangePasswordSuccessState(this.userDataEntity);
}

class  LogOutLoadingState extends ProfileState {}
class LogOutErrorState extends ProfileState {
  final String errorMessage;

  LogOutErrorState(this.errorMessage);
}
class LogOutSuccessState extends ProfileState {
  final   UserDataEntity userDataEntity;
  LogOutSuccessState(this.userDataEntity);
}



class  GetUserLoadingState extends ProfileState {}
class GetUserErrorState extends ProfileState {
  final String errorMessage;

  GetUserErrorState(this.errorMessage);
}
class GetUserSuccessState extends ProfileState {
  final   UserDataEntity userDataEntity;
  GetUserSuccessState(this.userDataEntity);
}




class  UpdateUserLoadingState extends ProfileState {}
class UpdateUserErrorState extends ProfileState {
  final String errorMessage;

  UpdateUserErrorState(this.errorMessage);
}
class UpdateUserSuccessState extends ProfileState {
  final   UserDataEntity userDataEntity;
  UpdateUserSuccessState(this.userDataEntity);
}


class  AddProfilePhotoLoadingState extends ProfileState {}
class AddProfilePhotoErrorState extends ProfileState {
  final String errorMessage;

  AddProfilePhotoErrorState(this.errorMessage);
}
class AddProfilePhotoSuccessState extends ProfileState {
  final   UserDataEntity userDataEntity;
  AddProfilePhotoSuccessState(this.userDataEntity);
}


class  AddAddressLoadingState extends ProfileState {}
class AddAddressErrorState extends ProfileState {
  final String errorMessage;

  AddAddressErrorState(this.errorMessage);
}
class AddAddressSuccessState extends ProfileState {

}



class  EditAddressLoadingState extends ProfileState {}
class EditAddressErrorState extends ProfileState {
  final String errorMessage;

  EditAddressErrorState(this.errorMessage);
}
class EditAddressSuccessState extends ProfileState {

}

class  GetUserAddressesLoadingState extends ProfileState {}
class GetUserAddressesErrorState extends ProfileState {
  final String errorMessage;

  GetUserAddressesErrorState(this.errorMessage);
}
class GetUserAddressesSuccessState extends ProfileState {
 final  List<AddressEntity>address;
  GetUserAddressesSuccessState(this.address);
}


class  GetAddressLoadingState extends ProfileState {}
class GetAddressErrorState extends ProfileState {
  final String errorMessage;

  GetAddressErrorState(this.errorMessage);
}
class GetAddressSuccessState extends ProfileState {
  final  AddressEntity addressEntity;
  GetAddressSuccessState(this.addressEntity);
}

class  GetAllOrdersSuccessState extends ProfileState {
}
class  GetAllOrdersLoadingState extends ProfileState {}
class  GetAllOrdersErrorState extends ProfileState {
  final String errorMessage;
  GetAllOrdersErrorState(this.errorMessage);
}

class  CancelOrderSuccessState extends ProfileState {
}
class  CancelOrderLoadingState extends ProfileState {}
class CancelOrderErrorState extends ProfileState {
  final String errorMessage;
  CancelOrderErrorState(this.errorMessage);
}




class  ReOrderSuccessState extends ProfileState {
}
class  ReOrderLoadingState extends ProfileState {}
class ReOrderErrorState extends ProfileState {
  final String errorMessage;
  ReOrderErrorState(this.errorMessage);
}


class  GetSpecificOrderSuccessState extends ProfileState {
final  OrderDetailsEntity orderDetailsEntity;

  GetSpecificOrderSuccessState(this.orderDetailsEntity);

}
class  GetSpecificOrderLoadingState extends ProfileState {}
class GetSpecificOrderErrorState extends ProfileState {
  final String errorMessage;
  GetSpecificOrderErrorState(this.errorMessage);
}
