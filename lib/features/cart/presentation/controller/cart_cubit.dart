
import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:giftly/features/profile/domain/entites/order_entity.dart';
import 'package:giftly/features/cart/domain/usescase/create_order_use_case.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/base_use_case/base_use_case.dart';
import '../../domain/entites/cart_entity.dart';
import '../../domain/entites/shipping_cost_entity.dart';
import '../../domain/usescase/add_product_to_cart_use_case.dart';
import '../../domain/usescase/choose_shipping_cart_use_case.dart';
import '../../domain/usescase/decrease_item_in_cart_use_case.dart';
import '../../domain/usescase/delete_item_from_cart_use_case.dart';
import '../../../profile/domain/usescase/get_all_orders_use_case.dart';
import '../../domain/usescase/get_all_shipping_cost_use_case.dart';
import '../../domain/usescase/get_cart_use_case.dart';
import '../../domain/usescase/increase_item_in_cart_use_case.dart';

part 'cart_state.dart';




class CartCubit extends Cubit<CartState> {
  CartCubit(
      this.deleteItemFromCartUseCase,this.getAllShippingCostUseCase,
      this.addProductToCartUseCase,
      this.chooseShippingCartUseCase,
      this.createOrderUseCase,
      this.getCartUseCase,
      this.increaseItemInCartUseCase,
      this.decreaseItemInCartUseCase,
      ) : super(CartInitial());

  static CartCubit get(context) => BlocProvider.of(context);

  List<XFile>? imagePicker = [];
  File? filePicker;

  AddProductToCartUseCase addProductToCartUseCase;


  /// Upload images
  void uploadImage(List<XFile> images) {
    imagePicker = images;
    emit(UpLoadImagesProductState());
  }

  /// Pick multiple images
  Future<void> pickImages() async {
    imagePicker = await ImagePicker().pickMultiImage();

    if (imagePicker != null && imagePicker!.isNotEmpty) {
      emit(PickImageSuccessState());
    } else {
      emit(PickImageErrorState());
    }
  }

  /// Pick a single file
  Future<void> pickFile(BuildContext context) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx'],
    );

    if (result != null) {
      filePicker = File(result.files.first.path!);
      emit(PickFileSuccessState());
    } else {
      emit(PickFileErrorState());
    }
  }

  /// Add product to cart
  Future<void> addProductToCart({
    required int productId,
    required String type,
    String? color,
    String? text,
    String? size,
    String? date,
    required int quantity,
  }) async {
    emit(AddProductToCartLoadingState());

    FormData formData = FormData();

    // Add standard fields
    formData.fields.addAll([
      MapEntry('Quantity', quantity.toString()),
      if (date != null) MapEntry('Date', date),
      if (size != null) MapEntry('Size', size),
      if (color != null) MapEntry('Color', color),
      if (text != null) MapEntry('Text', text),
      MapEntry('ProductId', productId.toString()),
      MapEntry('Type', type),
    ]);

    // Add single file (PDF/Doc)
    if (filePicker != null) {
      formData.files.add(MapEntry(
        'FilePdf',
        MultipartFile.fromFileSync(
          filePicker!.path,
          filename: filePicker!.path.split('/').last,
        ),
      ));
    }

    // Add multiple images
    if (imagePicker != null && imagePicker!.isNotEmpty) {
      for (XFile image in imagePicker!) {
        formData.files.add(MapEntry(
          'Photos',
          await MultipartFile.fromFile(
            image.path,
            filename: image.path.split('/').last,
          ),
        ));
      }
    }

    // Send request
    final result = await addProductToCartUseCase(formData);
    result.fold(
          (failure) {
        print(failure);
        emit(AddProductToCartErrorState(failure.message));
      },
          (success) {
        emit(AddProductToCartSuccessState());
      },
    );
  }

  /// Prepare file for API upload
  Future<MultipartFile> prepareFile(File file) async {
    return MultipartFile.fromFile(
      file.path,
      filename: file.path.split('/').last,
    );
  }



  GetCartUseCase getCartUseCase;
  CartEntity ?cartEntity;
  FutureOr<void> getCart() async
  {
    emit(GetCartLoadingState());
    final data = await getCartUseCase(NoParameters());
    data.fold((l) {
      print(l);
      emit(GetCartErrorState(l.message));
    }, (r) {
      cartEntity = r;
      emit(GetCartSuccessState(r));
    });
  }

  DeleteItemFromCartUseCase deleteItemFromCartUseCase;
  FutureOr<void> deleteItemFromCart({ required String cartId,

    required String itemId}) async
  {
    emit(DeleteItemFromCartLoadingState());
    final data = await deleteItemFromCartUseCase(DeleteItemFromCartParameters(cartId: cartId,itemId:itemId ));
    data.fold((l) {
      print(l);
      emit(DeleteItemFromCartErrorState(l.message));
    }, (r) {
      emit(DeleteItemFromCartSuccessState());
    });
  }


  IncreaseItemInCartUseCase increaseItemInCartUseCase;
  FutureOr<void> increaseItemInCart({ required String cartId,

    required String itemId}) async
  {
    emit(IncreaseItemInCartLoadingState());
    final data = await increaseItemInCartUseCase(DeleteItemFromCartParameters(cartId: cartId,itemId:itemId ));
    data.fold((l) {
      print(l);
      emit(IncreaseItemInCartErrorState(l.message));
    }, (r) {
      emit(IncreaseItemInCartSuccessState());
    });
  }



  DecreaseItemInCartUseCase decreaseItemInCartUseCase;
  FutureOr<void> decreaseItemInCart({ required String cartId,

    required String itemId}) async
  {
    emit(DecreaseItemInCartLoadingState());
    final data = await decreaseItemInCartUseCase(DeleteItemFromCartParameters(cartId: cartId,itemId:itemId ));
    data.fold((l) {
      print(l);
      emit(DecreaseItemInCartErrorState(l.message));
    }, (r) {
      emit(DecreaseItemInCartSuccessState());
    });
  }




  GetAllShippingCostUseCase getAllShippingCostUseCase;
  List<ShippingCostEntity>ShippingCosts=[];

  FutureOr<void> getAllShippingCost() async
  {
    emit(GetAllShippingCostLoadingState());
    final data = await getAllShippingCostUseCase(NoParameters());
    data.fold((l) {
      print(l);
      emit(GetAllShippingCostErrorState(l.message));
    }, (r) {
      ShippingCosts=r;
      emit(GetAllShippingCostSuccessState());
    });
  }




  ChooseShippingCartUseCase chooseShippingCartUseCase;
  CartEntity ?chooseShippingCarts;
  FutureOr<void> chooseShippingCart({
    required String cartId,
    required int shippingId
  }) async
  {
    emit( ChooseShippingCartLoadingState());
    final data = await chooseShippingCartUseCase(ChooseShippingCartParameters(cartId: cartId, shippingId: shippingId));
    data.fold((l) {
      print(l);
      emit( ChooseShippingCartErrorState(l.message));
    }, (r) {
      chooseShippingCarts = r;
      emit( ChooseShippingCartSuccessState(r));
    });
  }


  String? selectedCityName;
  int? selectedCityId;

  void setSelectedCity(int id, String name) {
    selectedCityId = id;
    selectedCityName = name;
    emit(CartCitySelectedState()); // Emit state to notify the UI
  }








  CreateOrderUseCase createOrderUseCase;
  FutureOr<void> createOrder({
    required String cartId,
    required int shippingId,
    required int addressId,
  }) async
  {
    emit( CreateOrderLoadingState());
    final data = await createOrderUseCase(CreateOrderParameters(cartId: cartId, shippingId: shippingId,addressId: addressId));
    data.fold((l) {
      print(l);
      emit( CreateOrderErrorState(l.message));
    }, (r) {
      emit( CreateOrderSuccessState());
    });
  }









}
