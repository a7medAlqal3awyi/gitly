import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:giftly/core/base_use_case/base_use_case.dart';
import 'package:giftly/features/profile/domain/usescase/log_out_use_case.dart';
import 'package:image_picker/image_picker.dart';
import 'package:meta/meta.dart';
import '../../../authentication/domain/entites/user_data_entity.dart';
import '../../domain/entites/address_entity.dart';
import '../../domain/entites/order_details.dart';
import '../../domain/entites/order_entity.dart';
import '../../domain/usescase/add_address_use_case.dart';
import '../../domain/usescase/add_profile_photo_use_case.dart';
import '../../domain/usescase/cancel_order_use_case.dart';
import '../../domain/usescase/change_password_use_case.dart';
import '../../domain/usescase/edit_address_use_case.dart';
import '../../domain/usescase/get_address_use_ case.dart';
import '../../domain/usescase/get_all_orders_use_case.dart';
import '../../domain/usescase/get_specific_order_use_case.dart';
import '../../domain/usescase/get_user_addresses_use_case.dart';
import '../../domain/usescase/get_user_use_case.dart';
import '../../domain/usescase/reorder_use_case.dart';
import '../../domain/usescase/update_user_use_case.dart';
part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(
      this.getAllOrdersUseCase,
      this.getSpecificOrderUseCase,
      this.reOrderUseCase,
      this.cancelOrderUseCase,
      this.getUserAddressesUseCase,
      this.getAddressUseCase,
      this.editAddressUseCase,
      this.addAddressUseCase,
      this.changePasswordUseCase,
      this.logOutUseCase,
      this.getUserUseCase,
      this.updateUserUseCase,
      this.addProfilePhotoUseCase)
      : super(ProfileInitial());

  static ProfileCubit get(context) => BlocProvider.of(context);

  int? currentIndex;

  void selectAddress(
    int index,
  ) {
    currentIndex = index;

    emit(ProfileAddressSelected());
  }

  XFile? imagepicker;
  pickImage(XFile image) {
    imagepicker = image;
    emit(UploadImageState());
  }

  uploadimagetoapi(XFile image) {
    return MultipartFile.fromFile(image.path,
        filename: image.path.split('/').last);
  }

  ChangePasswordUseCase changePasswordUseCase;
  FutureOr<void> changePassword({
    required String newPassword,
    required String oldPassword,
    required String confirmPassword,
  }) async {
    emit(ChangePasswordLoadingState());
    final data = await changePasswordUseCase({
      "confirmPassword": confirmPassword,
      "newPassword": newPassword,
      "oldPassword": oldPassword
    });
    data.fold((l) {
      print(l);
      emit(ChangePasswordErrorState(l.message));
    }, (r) {
      emit(ChangePasswordSuccessState(r));
    });
  }

  LogOutUseCase logOutUseCase;
  FutureOr<void> logOut() async {
    emit(LogOutLoadingState());
    final data = await logOutUseCase(NoParameters());
    data.fold((l) {
      print(l);
      emit(LogOutErrorState(l.message));
    }, (r) {
      emit(LogOutSuccessState(r));
    });
  }

  GetUserUseCase getUserUseCase;
  UserDataEntity? userDataEntity;
  FutureOr<void> getUser() async {
    emit(GetUserLoadingState());
    final data = await getUserUseCase(NoParameters());
    data.fold((l) {
      emit(GetUserErrorState(l.message));
    }, (r) {
      userDataEntity = r;
      emit(GetUserSuccessState(r));
    });
  }

  UpdateUserUseCase updateUserUseCase;
  FutureOr<void> updateUser({
    required String email,
    required String phoneNumber,
    required String userName,
  }) async {
    emit(UpdateUserLoadingState());
    final data = await updateUserUseCase(
        {"email": email, "phoneNumber": phoneNumber, "userName": userName});
    data.fold((l) {
      print(l);
      emit(UpdateUserErrorState(l.message));
    }, (r) {
      emit(UpdateUserSuccessState(r));
    });
  }

  AddProfilePhotoUseCase addProfilePhotoUseCase;
  FutureOr<void> addProfilePhoto() async {
    emit(AddProfilePhotoLoadingState());

    FormData formData = FormData.fromMap({
      'Image': [await uploadimagetoapi(imagepicker!)],
    });
    final data = await addProfilePhotoUseCase(formData);
    data.fold((l) {
      print(l);
      emit(AddProfilePhotoErrorState(l.message));
    }, (r) {
      emit(AddProfilePhotoSuccessState(r));
    });
  }

  AddAddressUseCase addAddressUseCase;
  FutureOr<void> addAddress({
    required String city,
    required String country,
    required String fullName,
    required String phoneNumber,
    required String region,
    required String addressDetails,
    required int cityId,
  }) async {
    emit(AddAddressLoadingState());
    final data = await addAddressUseCase({
      "CityId": cityId,
      "city": city,
      "country": country,
      "fullName": fullName,
      "phoneNumber": phoneNumber,
      "region": region,
      "addressDetails": addressDetails
    });
    data.fold((l) {
      print(l);
      emit(AddAddressErrorState(l.message));
    }, (r) {
      emit(AddAddressSuccessState());
    });
  }

  EditAddressUseCase editAddressUseCase;
  FutureOr<void> editAddress({
    required String city,
    required String country,
    required String fullName,
    required String phoneNumber,
    required String region,
    required String addressDetails,
    required int id,
    required int cityId,
  }) async {
    emit(EditAddressLoadingState());
    final data = await editAddressUseCase({
      "CityId": cityId,
      "id": id,
      "city": city,
      "country": country,
      "fullName": fullName,
      "phoneNumber": phoneNumber,
      "region": region,
      "addressDetails": addressDetails
    });
    data.fold((l) {
      print(l);
      emit(EditAddressErrorState(l.message));
    }, (r) {
      emit(EditAddressSuccessState());
    });
  }

  GetAddressUseCase getAddressUseCase;
  AddressEntity? addressEntity;
  FutureOr<void> getAddress({required int id}) async {
    emit(GetAddressLoadingState());
    final data = await getAddressUseCase(id);
    data.fold((l) {
      emit(GetAddressErrorState(l.message));
    }, (r) {
      addressEntity = r;
      emit(GetAddressSuccessState(r));
    });
  }

  GetUserAddressesUseCase getUserAddressesUseCase;
  List<AddressEntity> addresses = [];
  FutureOr<void> getUserAddresses() async {
    emit(GetUserAddressesLoadingState());
    final data = await getUserAddressesUseCase(NoParameters());
    data.fold((l) {
      emit(GetUserAddressesErrorState(l.message));
    }, (r) {
      addresses = r;
      emit(GetUserAddressesSuccessState(r));
    });
  }

  GetAllOrdersUseCase getAllOrdersUseCase;
  List<OrderEntity> orders = [];

  FutureOr<void> getAllOrders() async {
    emit(GetAllOrdersLoadingState());
    final data = await getAllOrdersUseCase(NoParameters());
    data.fold((l) {
      print(l);
      emit(GetAllOrdersErrorState(l.message));
    }, (r) {
      orders = r;
      emit(GetAllOrdersSuccessState());
    });
  }

  CancelOrderUseCase cancelOrderUseCase;

  FutureOr<void> cancelOrder({required int id}) async {
    emit(CancelOrderLoadingState());
    final data = await cancelOrderUseCase(id);
    data.fold((l) {
      print(l);
      emit(CancelOrderErrorState(l.message));
    }, (r) {
      emit(CancelOrderSuccessState());
    });
  }

  ReOrderUseCase reOrderUseCase;

  FutureOr<void> reOrder({required int id}) async {
    emit(ReOrderLoadingState());
    final data = await reOrderUseCase(id);
    data.fold((l) {
      print(l);
      emit(ReOrderErrorState(l.message));
    }, (r) {
      emit(ReOrderSuccessState());
    });
  }


  GetSpecificOrderUseCase getSpecificOrderUseCase;
  OrderDetailsEntity ?orderDetailsEntity;
  FutureOr<void> getSpecificOrder({required int id}) async {
    emit(GetSpecificOrderLoadingState());
    final data = await getSpecificOrderUseCase(id);
    data.fold((l) {
      print(l);
      emit(GetSpecificOrderErrorState(l.message));
    }, (r) {
      orderDetailsEntity=r;
      emit(GetSpecificOrderSuccessState(r));
    });
  }
}
