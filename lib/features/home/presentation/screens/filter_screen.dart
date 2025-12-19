import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:giftly/core/utils/constant.dart';
import 'package:giftly/features/home/presentation/screens/result_screen.dart';

import '../../../../core/services/services_locator.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/component_in_general.dart';
import '../controller/home_cubit.dart';
import '../widgets/products_details_widgets.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  TextEditingController ColorController = TextEditingController();
  TextEditingController sizeController = TextEditingController();
  TextEditingController productName = TextEditingController();
  RangeValues _currentRangeValues = const RangeValues(1, 1000);
  Color sliderColor = AppColors.primaryColor;
  bool isMovie = false;

  @override
  void dispose() {
    ColorController.dispose();
    sizeController.dispose();
    productName.dispose();
    // TODO: implement dispose
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "فلترة",
        context: context,
      ),
      body: ListView.builder(itemCount: 1,
        itemBuilder: (context,index) {
          return Padding(
            padding: REdgeInsetsDirectional.only(start: 14.w),
            child: BlocProvider(
              create: (context) => sl<HomeCubit>()
                ..getAllCategory()
                ..getAllColors()
                ..getAllSizes(),
              child: BlocBuilder<HomeCubit, HomeState>(
                builder: (context, state) {
                  var cubit = HomeCubit.get(context);
                  return
                    Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: SizedBox(
                                width: 320.w,
                                child: CustomTextFormField(
                                  controller: productName,
                                    hintText: "اسم المنتج",
                                    hintTextColor: AppColors.color727272,
                                    obscureText: false,
                                    type: TextInputType.text),
                              ),
                            ),
                            SizedBox(
                              height: 24.h,
                            ),

                            title(context, title:"القسم"),

                            SizedBox(
                              height: 16.h,
                            ),
                            cubit.categories.isNotEmpty?     SizedBox(
                              height: 37.h,
                              child: ListView.separated(
                                physics: BouncingScrollPhysics(),
                                scrollDirection: Axis.horizontal,
                                itemBuilder: (context, index) {
                                  var data = cubit.categories[index].name;

                                  return GestureDetector(
                                    onTap: () {
                                      if (HomeCubit.get(context)
                                              .categories[index]
                                              .id !=
                                          null) {
                                        HomeCubit.get(context).selectedCategory(
                                            index,
                                            HomeCubit.get(context)
                                                .categories[index]
                                                .id!);
                                      }
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: HomeCubit.get(context)
                                                    .selectedCategoryIndex ==
                                                index
                                            ? Color.fromRGBO(216, 164, 154, 0.15)
                                            : AppColors
                                                .colorD1D1D1, // Default color
                                        borderRadius:
                                            BorderRadiusDirectional.circular(18.r),
                                        border:
                                            Border.all(color: AppColors.greyColor),
                                      ),
                                      child: Row(
                                        children: [
                                          Padding(
                                            padding: EdgeInsetsDirectional.only(
                                                end: 14.w, start: 14.w),
                                            child: Text(
                                              data!,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .labelMedium!
                                                  .apply(
                                                    fontSizeFactor: 1.sp,
                                                  )
                                                  .copyWith(
                                                    fontWeight: FontWeight.w400,
                                                    color: AppColors.blackColor,
                                                  ),
                                            ),
                                          ),
                                          Padding(
                                            padding: EdgeInsets.all(8.0.r),
                                            child: Icon(
                                              Icons.close,
                                              color: HomeCubit.get(context)
                                                          .selectedCategoryIndex ==
                                                      index
                                                  ? AppColors.blackColor
                                                  : AppColors.colorD1D1D1,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                                separatorBuilder: (context, index) =>
                                    SizedBox(width: 21.w),
                                itemCount: HomeCubit.get(context).categories.length,
                              ),
                            ):Center(
                              child: CircularProgressIndicator(
                                  color: AppColors.primaryColor),
                            ),
                            SizedBox(
                              height: 33.h,
                            ),
                            title(context, title:"اللون"),
                            SizedBox(
                              height: 33.h,
                            ),
                            cubit.colors.isNotEmpty  ? ColorPickerWidget(
                              onColorSelected: (int color) {
                                print(color);
                              },
                              colors: cubit.colors,
                              ColorController: ColorController,
                              isFilter: true,
                            ):Center(
                  child: CircularProgressIndicator(
                  color: AppColors.primaryColor),
                  ),
                            SizedBox(
                              height: 33.h,
                            ),
                            title(context, title:"السعر"),

                            SizedBox(
                              height: 33.h,
                            ),
                            SliderTheme(
                              data: SliderTheme.of(context).copyWith(
                                activeTrackColor: sliderColor,
                                inactiveTrackColor: Colors.grey,
                                thumbColor: sliderColor,
                                overlayColor: sliderColor.withOpacity(0.2),
                                valueIndicatorColor: sliderColor,
                                tickMarkShape: SliderTickMarkShape.noTickMark,
                                activeTickMarkColor: Colors.transparent,
                                inactiveTickMarkColor: Colors.transparent,
                                valueIndicatorTextStyle: TextStyle(
                                  color: Colors.white,
                                ),
                              ),
                              child: RangeSlider(
                                values: _currentRangeValues,
                                min: 1,
                                max: 1000,
                                divisions: 20,
                                labels: RangeLabels(
                                  '${_currentRangeValues.start.round()} جنيه',
                                  '${_currentRangeValues.end.round()} جنيه',
                                ),
                                onChanged: (RangeValues values) {
                                  setState(() {
                                    isMovie = true;
                                    _currentRangeValues = values;
                                  });
                                },
                              ),
                            ),
                            SizedBox(
                              height: 33.h,
                            ),                        title(context, title:"المقاس"),


                            SizedBox(
                              height: 20.h,
                            ),
                            cubit .sizes.isNotEmpty? SelectedSizeWidget(
                              isFilter: true,
                              sizeController: sizeController,
                              onColorSelected: (int color) {
                                print(color);
                              },
                              size: cubit.sizes,
                            ):Center(child: CircularProgressIndicator(color:AppColors.primaryColor),),
                            SizedBox(
                              height: 70.h,
                            ),
                            Padding(
                              padding: EdgeInsets.only(
                                right: 6.w,
                                left: 20.w,
                              ),
                              child:BlocConsumer<HomeCubit, HomeState>(
                  listener: (context, state) {
                    if(state is FilterSearchSuccessState ){
                      flutterToast(context: context, message: "نم الفلترة", success:  true);
                      navigateTo(context, ResultScreen(products: state.products, cubit: cubit,));

                    }

                    if(state is FilterSearchErrorState ){
                      flutterToast(context: context, message: state.errorMessage, success:  false);

                    }
                  },
            builder: (context, state) {
              return CustomButton(
                                width: MediaQuery.sizeOf(context).width,
                                text: "فلتر",
                                color: AppColors.primaryColor,
                                onTap: () {
                                  var minNumber =
                                  (_currentRangeValues.start) ;
                                  var maxNumber =
                                  (_currentRangeValues.end);



                                  var price=((maxNumber+minNumber)/2).toInt();


                                  print(price);
                                  print( productName.text);
                                  print( cubit.selectedCategoryId);
                                  print( ColorController.text);
                                  print( sizeController.text);
                                  isMovie? HomeCubit.get(context).filterSearch(
                                    price: price,
                                           productName: productName.text,
                                      id: cubit.selectedCategoryId,
                                    color: ColorController.text,
                                    size: sizeController.text,

                                  ): HomeCubit.get(context).filterSearch(
                                    productName: productName.text,
                                    id: cubit.selectedCategoryId,
                                    color: ColorController.text,
                                    size: sizeController.text,

                                  );


                                },
                              );
            },
          ),
                            ),
                            SizedBox(
                              height: 20.h,
                            ),
                          ],
                        )
                  ;
                },
              ),
            ),
          );
        }
      ),
    );
  }
  Widget title(BuildContext context , {required String title}){

    return    Row(
      children: [
        Text(title,
            style:
            Theme.of(context).textTheme.bodyMedium!.apply(
              fontSizeFactor: 1.sp,
              color: AppColors.blackColor,
            )),
      ],
    );

  }
}
