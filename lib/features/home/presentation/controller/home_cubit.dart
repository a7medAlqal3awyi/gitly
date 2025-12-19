import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:giftly/core/base_use_case/base_use_case.dart';
import 'package:giftly/features/authentication/presentation/screens/login_screen.dart';
import 'package:giftly/features/home/domain/entites/color_size_entity.dart';
import '../../../../core/utils/constant.dart';
import '../../domain/entites/category_by_id_entity.dart';
import '../../domain/entites/product_by_id_entity.dart';
import '../../domain/entites/product_entity.dart';
import '../../domain/usescase/add_favourite_use_case.dart';
import '../../domain/usescase/delete_favourite_use_case.dart';
import '../../domain/usescase/filter_search_use_case.dart';
import '../../domain/usescase/get_all_category_use_case.dart';
import '../../domain/usescase/get_all_colors_use_case.dart';
import '../../domain/usescase/get_all_product_favourites_use_case.dart';
import '../../domain/usescase/get_all_product_use_case.dart';
import '../../domain/usescase/get_all_sizes_use_case.dart';
import '../../domain/usescase/get_category_by_id_use_case.dart';
import '../../domain/usescase/get_product_by_id_use_case.dart';
import '../../domain/usescase/get_user_with_his_products_use_case.dart';
import '../../domain/usescase/search_by_name_use_case.dart';
import '../screens/favorites_screen.dart';
import '../screens/home_screen.dart';
import '../../../profile/presentation/screens/profile_screen.dart';
import '../../../cart/presentation/screens/shopping_cart_screen.dart';
part 'home_state.dart';
class HomeCubit extends Cubit<HomeState> {
  HomeCubit(
      this.getAllProductUseCase,
      this.getAllSizesUseCase,
      this.getAllColorsUseCase,
      this.filterSearchUseCase,
      this.deleteFavouriteUseCase,
      this.addFavouriteUseCase,
      this.getAllCategoryUseCase,
      this.getCategoryByIdUseCase,
      this.getProductByIdUseCase,
      this.getUserWithHisProductsUseCase,
      this.searchByNameUseCase,
      this.getAllProductFavouritesUseCase,)
      : super(HomeInitial());
  static HomeCubit get(context) => BlocProvider.of(context);
  int currentIndex = 0;
  List<Widget> screen = [
    HomeScreen(),
  token==''? LoginScreen():FavoritesScreen(),
    token==''? LoginScreen(): ShoppingCartScreen(),
    token==''? LoginScreen():  ProfileScreen()
  ];
  void changeBottom(int index) {

    currentIndex = index;
    emit(ChangeBottomNavState());

  }
  int urgentPriceIndex = 0;
  void changeUrgent(int index) {
    urgentPriceIndex = index;
    emit(ChangeUrgentState());
  }
  int currentQuantity = 1;
  void addQuantity() {
    this.currentQuantity = currentQuantity + 1;
    emit(AddQuantityState());
  }
  void removeQuantity() {
    if (currentQuantity > 1) {
      currentQuantity = currentQuantity - 1;
      emit(RemoveQuantityState());
    }
  }
  List<ProductEntity> categories = [];
  GetAllCategoryUseCase getAllCategoryUseCase;
  FutureOr<void> getAllCategory() async {
    emit(GetAllCategoryLoadingState());
    final data = await getAllCategoryUseCase(NoParameters());
    data.fold((l) {
      print(l);
      emit(GetAllCategoryErrorState(l.message));
    }, (r) {
      categories = r;
      emit(GetAllCategorySuccessState(r));
    });
  }
  CategoryByIdEntity? categoryByIdEntity;
  GetCategoryByIdUseCase getCategoryByIdUseCase;
  FutureOr<void> getCategoryById(int id) async {
    emit(GetCategoryByIdLoadingState());
    final data = await getCategoryByIdUseCase(id);
    data.fold((l) {
      print(l);
      emit(GetCategoryByIdErrorState(l.message));
    }, (r) {
      categoryByIdEntity = r;
      emit(GetCategoryByIdSuccessState(r));
    });
  }
  GetProductByIdUseCase getProductByIdUseCase;
  ProductByIdEntity? productByIdEntity;
  FutureOr<void> getProductById(int id) async {
    emit(GetProductByIdLoadingState());
    final data = await getProductByIdUseCase(id);
    data.fold((l) {
      print(l);
      emit(GetProductByIdErrorState(l.message));
    }, (r) {
      productByIdEntity = r;
      emit(GetProductByIdSuccessState(r));
    });
  }
  CategoryByIdEntity? getUserWithHisProductsEntity;
  GetUserWithHisProductsUseCase getUserWithHisProductsUseCase;
  FutureOr<void> getUserWithHisProducts(String id) async {
    emit(GetUserWithHisProductsLoadingState());
    final data = await getUserWithHisProductsUseCase(id);
    data.fold((l) {
      print(l);
      emit(GetUserWithHisProductsErrorState(l.message));
    }, (r) {
      getUserWithHisProductsEntity = r;
      emit(GetUserWithHisProductsSuccessState(r));
    });
  }
  List<ProductEntity>? searchList = [];
  SearchByNameUseCase searchByNameUseCase;
  FutureOr<void> searchByName(String ProductName) async
  {
    emit(SearchProductLoadingState());
    final data = await searchByNameUseCase(ProductName);
    data.fold((l) {
      print(l);
      emit(SearchProductErrorState(l.message));
    }, (r) {
      searchList = r;
      emit(SearchProductSuccessState(r));
    });
  }
  AddFavouriteUseCase addFavouriteUseCase;
  FutureOr<void> addFavourite({required  int productId,} ) async {
    emit(AddFavouriteLoadingState());
    final data = await addFavouriteUseCase(productId);
    data.fold((l) {
      print('jefgugfeu');
      print(l);
      emit(AddFavouriteErrorState(l.message));
    }, (r) {
      emit(AddFavouriteSuccessState());
    });
  }
  DeleteFavouriteUseCase deleteFavouriteUseCase;
  FutureOr<void> deleteFavourite({required int productId}) async {
    emit(DeleteFavouriteLoadingState());
    final data = await deleteFavouriteUseCase(productId);
    data.fold((l) {
      print(l);
      emit(DeleteFavouriteErrorState(l.message));
    }, (r) {
      emit(DeleteFavouriteSuccessState());
    });
  }

  List<ProductEntity> productsFavourites = [];
  GetAllProductFavouritesUseCase getAllProductFavouritesUseCase;
  FutureOr<void> getAllProductFavourites() async {
    emit(GetAllProductFavouritesLoadingState());
    final data = await getAllProductFavouritesUseCase(NoParameters());
    data.fold((l) {
      print(l);
      emit(GetAllProductFavouritesErrorState(l.message));
    }, (r) {
      productsFavourites = r;
      emit(GetAllProductFavouritesSuccessState(r));
    });
  }

  List<ProductEntity> products = [];
  GetAllProductUseCase getAllProductUseCase;
  FutureOr<void> getAllProducts() async {
    emit(GetAllProductsLoadingState());
    final data = await getAllProductUseCase(NoParameters());
    data.fold((l) {
      print(l);
      emit(GetAllProductsErrorState(l.message));
    }, (r) {
      products = r;
      emit(GetAllProductsSuccessState(r));
    });
  }

  List<ProductEntity> productsByCategory = [];
  FilterSearchUseCase filterSearchUseCase;
  FutureOr<void> filterSearch({  int?  id,  String? productName ,String? color ,int ? price,String? size }) async {
    emit(FilterSearchLoadingState());
    final data = await filterSearchUseCase({


      if(id!=null)  "CategoryId":id,
      if(productName!=null)   "ProName" :productName,
      if(color!=null)   "HexCode" :color,
      if(price!=null)   "price" :price,
      if(size!=null)   "size" :size,


    });
    data.fold((l) {
      print(l);
      emit(FilterSearchErrorState(l.message));
    }, (r) {
      print(r);
      productsByCategory = r;
      emit(FilterSearchSuccessState(r));
    });
  }


  List<ColorSizeEntity> colors = [];
  GetAllColorsUseCase getAllColorsUseCase;
  FutureOr<void> getAllColors() async {
    emit(GetAllColorsLoadingState());
    final data = await getAllColorsUseCase(NoParameters());
    data.fold((l) {
      print(l);
      emit(GetAllColorsErrorState(l.message));
    }, (r) {
      colors = r;
      emit(GetAllColorsSuccessState(r));
    });
  }

  List<ColorSizeEntity> sizes = [];
  GetAllSizesUseCase getAllSizesUseCase;
  FutureOr<void> getAllSizes() async {
    emit(GetAllSizesLoadingState());
    final data = await getAllSizesUseCase(NoParameters());
    data.fold((l) {
      print(l);
      emit(GetAllSizesErrorState(l.message));
    }, (r) {
      sizes = r;
      emit(GetAllSizesSuccessState(r));
    });
  }

  int? selectedCategoryIndex ;
  int ? selectedCategoryId ;
  void selectedCategory(int index,int id) {
    selectedCategoryIndex = index;
    selectedCategoryId = id;
    emit(SelectedCategoryState());
  }





  }