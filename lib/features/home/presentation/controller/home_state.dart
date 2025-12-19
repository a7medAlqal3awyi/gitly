part of 'home_cubit.dart';

@immutable
abstract class HomeState {}

class HomeInitial extends HomeState {}
class UpLoadImagesProductState extends HomeState {}
class PickImageSuccessState extends HomeState {}
class AddQuantityState extends HomeState {}
class RemoveQuantityState extends HomeState {}
class PickFileSuccessState extends HomeState {}
class PickImageErrorState extends HomeState {}
class PickFileErrorState extends HomeState {}

class ChangeBottomNavState extends HomeState {}
class ChangeUrgentState extends HomeState {}
class SelectedCategoryState extends HomeState {}
class GetAllCategorySuccessState extends HomeState {
final  List<ProductEntity> categories;
  GetAllCategorySuccessState(this.categories);
}
class GetAllCategoryLoadingState extends HomeState {}
class GetAllCategoryErrorState extends HomeState {
  final String errorMessage;
  GetAllCategoryErrorState(this.errorMessage);
}


class GetCategoryByIdSuccessState extends HomeState {
  final CategoryByIdEntity categoryByIdEntity;
  GetCategoryByIdSuccessState(this.categoryByIdEntity);
}
class GetCategoryByIdLoadingState extends HomeState {}
class GetCategoryByIdErrorState extends HomeState {
  final String errorMessage;
  GetCategoryByIdErrorState(this.errorMessage);
}

class GetUserWithHisProductsSuccessState extends HomeState {
  final CategoryByIdEntity categoryByIdEntity;
  GetUserWithHisProductsSuccessState(this.categoryByIdEntity);
}
class GetUserWithHisProductsLoadingState extends HomeState {}
class GetUserWithHisProductsErrorState extends HomeState {
  final String errorMessage;
  GetUserWithHisProductsErrorState(this.errorMessage);
}





class GetProductByIdSuccessState extends HomeState {
  final ProductByIdEntity productByIdEntity;
  GetProductByIdSuccessState(this.productByIdEntity);
}
class GetProductByIdLoadingState extends HomeState {}
class GetProductByIdErrorState extends HomeState {
  final String errorMessage;
  GetProductByIdErrorState(this.errorMessage);
}




class SearchProductSuccessState extends HomeState {
  final  List<ProductEntity> products;
  SearchProductSuccessState(this.products);
}
class SearchProductLoadingState extends HomeState {}
class SearchProductErrorState extends HomeState {
  final String errorMessage;
  SearchProductErrorState(this.errorMessage);
}


class AddFavouriteSuccessState extends HomeState {
  AddFavouriteSuccessState();
}
class AddFavouriteLoadingState extends HomeState {}
class AddFavouriteErrorState extends HomeState {
  final String errorMessage;
  AddFavouriteErrorState(this.errorMessage);
}




class DeleteFavouriteSuccessState extends HomeState {
  DeleteFavouriteSuccessState();
}
class DeleteFavouriteLoadingState extends HomeState {}
class DeleteFavouriteErrorState extends HomeState {
  final String errorMessage;
  DeleteFavouriteErrorState(this.errorMessage);
}


class GetAllProductFavouritesSuccessState extends HomeState {
  final  List<ProductEntity> productsFavourites;
  GetAllProductFavouritesSuccessState(this.productsFavourites);
}
class GetAllProductFavouritesLoadingState extends HomeState {}
class GetAllProductFavouritesErrorState extends HomeState {
  final String errorMessage;
  GetAllProductFavouritesErrorState(this.errorMessage);
}




class GetAllProductsSuccessState extends HomeState {
  final  List<ProductEntity> categories;
  GetAllProductsSuccessState(this.categories);
}
class GetAllProductsLoadingState extends HomeState {}
class GetAllProductsErrorState extends HomeState {
  final String errorMessage;
  GetAllProductsErrorState(this.errorMessage);
}


class FilterSearchSuccessState extends HomeState {
  final  List<ProductEntity> products;
  FilterSearchSuccessState(this.products);
}
class FilterSearchLoadingState extends HomeState {}
class FilterSearchErrorState extends HomeState {
  final String errorMessage;
  FilterSearchErrorState(this.errorMessage);
}






class GetAllColorsSuccessState extends HomeState {
  final  List<ColorSizeEntity> colors;
  GetAllColorsSuccessState(this.colors);
}
class GetAllColorsLoadingState extends HomeState {}
class GetAllColorsErrorState extends HomeState {
  final String errorMessage;
  GetAllColorsErrorState(this.errorMessage);
}


class GetAllSizesSuccessState extends HomeState {
  final  List<ColorSizeEntity> sizes;
  GetAllSizesSuccessState(this.sizes);
}
class GetAllSizesLoadingState extends HomeState {}
class GetAllSizesErrorState extends HomeState {
  final String errorMessage;
  GetAllSizesErrorState(this.errorMessage);
}