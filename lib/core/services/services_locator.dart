
import 'package:get_it/get_it.dart';
import 'package:giftly/features/cart/domain/usescase/delete_item_from_cart_use_case.dart';
import 'package:giftly/features/profile/presentation/controller/profile_cubit.dart';

import '../../features/authentication/data/datasource/auth_data_source.dart';
import '../../features/authentication/data/repository/auth_repository.dart';
import '../../features/authentication/domain/base_repository/auth_base_repository.dart';
import '../../features/authentication/domain/usecase/forget_password_use_case.dart';
import '../../features/authentication/domain/usecase/login_use_case.dart';
import '../../features/authentication/domain/usecase/register_use_case.dart';
import '../../features/authentication/domain/usecase/resend_code_use_case.dart';
import '../../features/authentication/domain/usecase/reset_password_use_case.dart';
import '../../features/authentication/domain/usecase/verifyCode_use_case.dart';
import '../../features/authentication/presentation/controller/auth_cubit.dart';
import '../../features/cart/data/datasource/cart_data_source.dart';
import '../../features/cart/data/repository/cart_repository.dart';
import '../../features/cart/domain/baserepository/cart_base_repository.dart';
import '../../features/cart/domain/usescase/choose_shipping_cart_use_case.dart';
import '../../features/cart/domain/usescase/create_order_use_case.dart';
import '../../features/home/domain/usescase/filter_search_use_case.dart';
import '../../features/home/domain/usescase/get_all_colors_use_case.dart';
import '../../features/home/domain/usescase/get_all_product_use_case.dart';
import '../../features/home/domain/usescase/get_all_sizes_use_case.dart';
import '../../features/profile/domain/usescase/cancel_order_use_case.dart';
import '../../features/profile/domain/usescase/get_all_orders_use_case.dart';
import '../../features/cart/domain/usescase/get_all_shipping_cost_use_case.dart';
import '../../features/cart/presentation/controller/cart_cubit.dart';
import '../../features/home/data/datasource/home_data_source.dart';
import '../../features/home/data/repository/home_repository.dart';
import '../../features/home/domain/baserepository/home_base_repository.dart';
import '../../features/cart/domain/usescase/add_product_to_cart_use_case.dart';
import '../../features/cart/domain/usescase/decrease_item_in_cart_use_case.dart';
import '../../features/home/domain/usescase/add_favourite_use_case.dart';
import '../../features/home/domain/usescase/delete_favourite_use_case.dart';
import '../../features/home/domain/usescase/get_all_category_use_case.dart';
import '../../features/cart/domain/usescase/get_cart_use_case.dart';
import '../../features/home/domain/usescase/get_all_product_favourites_use_case.dart';
import '../../features/home/domain/usescase/get_category_by_id_use_case.dart';
import '../../features/home/domain/usescase/get_product_by_id_use_case.dart';
import '../../features/home/domain/usescase/get_user_with_his_products_use_case.dart';
import '../../features/cart/domain/usescase/increase_item_in_cart_use_case.dart';
import '../../features/home/domain/usescase/search_by_name_use_case.dart';
import '../../features/home/presentation/controller/home_cubit.dart';
import '../../features/profile/data/datasource/profile_data_source.dart';
import '../../features/profile/data/repository/profile_repository.dart';
import '../../features/profile/domain/baserepository/profile_base_repository.dart';
import '../../features/profile/domain/usescase/add_address_use_case.dart';
import '../../features/profile/domain/usescase/add_profile_photo_use_case.dart';
import '../../features/profile/domain/usescase/change_password_use_case.dart';
import '../../features/profile/domain/usescase/edit_address_use_case.dart';
import '../../features/profile/domain/usescase/get_address_use_ case.dart';
import '../../features/profile/domain/usescase/get_specific_order_use_case.dart';
import '../../features/profile/domain/usescase/get_user_addresses_use_case.dart';
import '../../features/profile/domain/usescase/get_user_use_case.dart';
import '../../features/profile/domain/usescase/log_out_use_case.dart';
import '../../features/profile/domain/usescase/reorder_use_case.dart';
import '../../features/profile/domain/usescase/update_user_use_case.dart';
final sl=GetIt.instance;
class ServicesLocator
{
  void init() {
    // ToDo: Cubit
    sl.registerFactory(() => AuthCubit(sl(),sl(),sl(),sl(),sl(),sl()));
    sl.registerFactory(() => HomeCubit(sl(),sl(),sl(),sl(),sl(),sl(),sl(),sl(),sl(),sl(),sl(),sl()));
    sl.registerFactory(() => CartCubit(sl(),sl(),sl(),sl(),sl(),sl(),sl(),sl()));
    sl.registerFactory(() => ProfileCubit(sl(),sl(),sl(),sl(),sl(),sl(),sl(),sl(),sl(),sl(),sl(),sl(),sl()));

    // // ToDo: Use Cases
    sl.registerLazySingleton(() => LoginUseCase(sl()));
    sl.registerLazySingleton(() => RegisterUseCase(sl()));
    sl.registerLazySingleton(() => ForgetPasswordUseCase(sl()));
    sl.registerLazySingleton(() => VerifyCodeUseCase(sl()));
    sl.registerLazySingleton(() => ResendCodeUseCase(sl()));
    sl.registerLazySingleton(() => ResetPasswordUseCase(sl()));
    sl.registerLazySingleton(() => ChangePasswordUseCase(sl()));
    sl.registerLazySingleton(() => LogOutUseCase(sl()));
    sl.registerLazySingleton(() => GetUserUseCase(sl()));
    sl.registerLazySingleton(() => UpdateUserUseCase(sl()));
    sl.registerLazySingleton(() => AddProfilePhotoUseCase(sl()));
    sl.registerLazySingleton(() => AddAddressUseCase(sl()));
    sl.registerLazySingleton(() => EditAddressUseCase(sl()));
    sl.registerLazySingleton(() => GetUserAddressesUseCase(sl()));
    sl.registerLazySingleton(() => GetAddressUseCase(sl()));
    sl.registerLazySingleton(() => GetAllCategoryUseCase(sl()));
    sl.registerLazySingleton(() => GetCategoryByIdUseCase(sl()));
    sl.registerLazySingleton(() => GetProductByIdUseCase(sl()));
    sl.registerLazySingleton(() => GetUserWithHisProductsUseCase(sl()));
    sl.registerLazySingleton(() => SearchByNameUseCase(sl()));
    sl.registerLazySingleton(() => AddProductToCartUseCase(sl()));
    sl.registerLazySingleton(() => GetCartUseCase(sl()));
    sl.registerLazySingleton(() => DeleteItemFromCartUseCase(sl()));
    sl.registerLazySingleton(() => DecreaseItemInCartUseCase(sl()));
    sl.registerLazySingleton(() => IncreaseItemInCartUseCase(sl()));
    sl.registerLazySingleton(() => GetAllShippingCostUseCase(sl()));
    sl.registerLazySingleton(() => ChooseShippingCartUseCase(sl()));
    sl.registerLazySingleton(() => AddFavouriteUseCase(sl()));
    sl.registerLazySingleton(() => DeleteFavouriteUseCase(sl()));
    sl.registerLazySingleton(() => GetAllProductFavouritesUseCase(sl()));
    sl.registerLazySingleton(() => CreateOrderUseCase(sl()));
    sl.registerLazySingleton(() => GetAllOrdersUseCase(sl()));
    sl.registerLazySingleton(() => CancelOrderUseCase(sl()));
    sl.registerLazySingleton(() => ReOrderUseCase(sl()));
    sl.registerLazySingleton(() => GetSpecificOrderUseCase(sl()));
    sl.registerLazySingleton(() => GetAllProductUseCase(sl()));
    sl.registerLazySingleton(() => FilterSearchUseCase(sl()));
    sl.registerLazySingleton(() => GetAllColorsUseCase(sl()));
    sl.registerLazySingleton(() => GetAllSizesUseCase(sl()));

    // // ToDo: Repository
    sl.registerLazySingleton<AuthBaseRepository>(() => AuthRepository(sl()));
    sl.registerLazySingleton<CartBaseRepository>(() => CartRepository(sl()));
    sl.registerLazySingleton<ProfileBaseRepository>(() => ProfileRepository(sl()));
    sl.registerLazySingleton<HomeBaseRepository>(() => HomeRepository(sl()));
    // // ToDo: Data source
    sl.registerLazySingleton<AuthBaseRemoteDataSource>(() => AuthRemoteDataSource());
    sl.registerLazySingleton<CartBaseRemoteDataSource>(() => CartRemoteDataSource());
    sl.registerLazySingleton<ProfileBaseRemoteDataSource>(() => ProfileRemoteDataSource());
    sl.registerLazySingleton<HomeBaseRemoteDataSource>(() => HomeRemoteDataSource());
    }
}