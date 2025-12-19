import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:giftly/core/utils/constant.dart';
import 'package:giftly/features/home/presentation/controller/home_cubit.dart';
import 'package:giftly/features/home/presentation/screens/merchant_screen.dart';
import 'package:intl/intl.dart';
import '../../../../core/services/services_locator.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/component_in_general.dart';
import '../../../authentication/presentation/widgets/validation.dart';
import '../../../cart/presentation/controller/cart_cubit.dart';
import '../widgets/products_details_widgets.dart';

class ProductsDetailsScreen extends StatefulWidget {
  const ProductsDetailsScreen({super.key, required this.id, required this.isActive});
  final int id;
  final bool isActive;
  @override
  State<ProductsDetailsScreen> createState() => _ProductsDetailsScreenState();
}

class _ProductsDetailsScreenState extends State<ProductsDetailsScreen> {
  int activeIndex = 0;
  final  TextEditingController ColorController=TextEditingController();
  final TextEditingController noteController=TextEditingController();
  final  TextEditingController sizeController=TextEditingController();
final GlobalKey<FormState>formkey=GlobalKey();

  final TextEditingController dateController = TextEditingController();
  DateTime? selectedDate;

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
        dateController.text = DateFormat('yyyy-MM-dd').format(picked);
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: AppColors.primaryColor,
        statusBarBrightness: Brightness.light,
        statusBarIconBrightness: Brightness.dark,
      ),
    );
    return Scaffold(
      body: BlocProvider(
        create: (context) => sl<HomeCubit>()..getProductById(widget.id),
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            var cubit=    HomeCubit.get(context);
            var data = cubit.productByIdEntity;
            return  state is GetProductByIdLoadingState ?Center( child: CircularProgressIndicator(color:AppColors.primaryColor),):BlocProvider(
              create: (context) => sl<CartCubit>(),
  child: BlocBuilder<CartCubit, CartState>(
  builder: (context, state) {
    var cartCubit=CartCubit.get(context);
    return Column(
              children: [
                Expanded(
                  child: ListView.builder(
                      itemCount: 1,
                      itemBuilder: (context, index) {

                        String fileName = cartCubit.filePicker?.path?.split('/').last ?? 'No file selected';
                        String extension = fileName.split('.').last.toLowerCase();

                        IconData fileIcon;
                        if (extension == 'pdf') {
                          fileIcon = Icons.picture_as_pdf;
                        } else if (extension == 'jpg' || extension == 'jpeg' || extension == 'png') {
                          fileIcon = Icons.image;
                        } else if (extension == 'mp3') {
                          fileIcon = Icons.audiotrack;
                        } else {
                          fileIcon = Icons.insert_drive_file;
                        }

                        return Column(
                          children: [
                            ProductImageStack(
                              activeIndex: activeIndex,
                              onPageChanged: (index) {
                                setState(() {
                                  activeIndex = index;
                                });
                              },
                              sliderImages: data?.photos ?? [],
                            ),
                            Transform.translate(
                              offset: Offset(0, -14.h),
                              child: Container(
                                padding: EdgeInsetsDirectional.symmetric(
                                    horizontal: 21.w, vertical: 20.h),
                                decoration: BoxDecoration(
                                    color: AppColors.whiteColor,
                                    borderRadius:
                                        BorderRadius.circular(20.r)),
                                child: BlocBuilder<HomeCubit, HomeState>(
                                  builder: (context, state) {
                                    return Row(
                                      children: [
                                        CustomButton(
                                          width: 135.5.w,
                                          onTap: () {
                                            HomeCubit.get(context)
                                                .changeUrgent(0);
                                          },
                                          text: 'مستعجل',
                                          isColor: HomeCubit.get(context)
                                                      .urgentPriceIndex ==
                                                  0
                                              ? true
                                              : false,
                                          color: HomeCubit.get(context)
                                                      .urgentPriceIndex ==
                                                  0
                                              ? AppColors.primaryColor
                                              : AppColors.whiteColor,
                                          isColor1: HomeCubit.get(context)
                                                      .urgentPriceIndex ==
                                                  0
                                              ? false
                                              : true,
                                        ),
                                        Spacer(),
                                        CustomButton(
                                          width: 135.5.w,
                                          onTap: () {
                                            HomeCubit.get(context)
                                                .changeUrgent(1);
                                            print(HomeCubit.get(context)
                                                .urgentPriceIndex);
                                          },
                                          text: 'عادي',
                                          isColor: HomeCubit.get(context)
                                                      .urgentPriceIndex ==
                                                  0
                                              ? false
                                              : true,
                                          color: HomeCubit.get(context)
                                                      .urgentPriceIndex ==
                                                  0
                                              ? AppColors.whiteColor
                                              : AppColors.primaryColor,
                                          isColor1: HomeCubit.get(context)
                                                      .urgentPriceIndex ==
                                                  0
                                              ? true
                                              : false,
                                        ),
                                      ],
                                    );
                                  },
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.symmetric(
                                  horizontal: 21.w),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        data?.name ?? "khkihg",
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleSmall!
                                            .apply(
                                              fontSizeFactor: 1.sp,
                                              color: AppColors.blackColor,
                                            )
                                            .copyWith(
                                                color: AppColors.blackColor,
                                                fontSize: 18.sp,
                                                fontWeight: FontWeight.bold),
                                      ),
                                      SizedBox(
                                        width: 35.w,
                                      ),
                                      Text(
                                        data?.categoryName ?? '',
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleSmall!
                                            .apply(
                                              fontSizeFactor: 1.sp,
                                              color: AppColors.colorB16668,
                                            )
                                            .copyWith(
                                                fontSize: 18.sp,
                                                fontWeight: FontWeight.w400),
                                      ),
                                    ],
                                  ),
                                  Container(
                                    width: 50.w,
                                    height: 5.h,
                                    decoration: BoxDecoration(
                                        color: AppColors.secondaryColor,
                                        borderRadius:
                                            BorderRadius.circular(16.r)),
                                  ),
                                  SizedBox(
                                    height: 10.h,
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      navigateTo(context, MerchantScreen(id: data?.user?.id.toString(),));
                                    },
                                    child: Row(
                                      children: [
                                        ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(90.r),
                                          child: CustomCashedNetworkImage(
                                            width: 30.w,
                                            height: 30.h,
                                            imageUrl:
                                                data?.user?.filePath ?? "",
                                            boxFit: BoxFit.fill,

                                          ),
                                        ),
                                        SizedBox(
                                          width: 10.w,
                                        ),
                                        Text(
                                          data?.user?.userName ?? "nkh",
                                          style: Theme.of(context)
                                              .textTheme
                                              .displayLarge!
                                              .apply(
                                                fontSizeFactor: 1.sp,
                                                color: AppColors.blackColor,
                                              )
                                              .copyWith(
                                                  fontSize: 14,
                                                  fontWeight:
                                                      FontWeight.w400),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    height: 8.h,
                                  ),
                                  divider(),
                                  Row(
                                    children: [
                                      Text(
                                          HomeCubit.get(context)
                                                      .urgentPriceIndex ==
                                                  0
                                              ? "${data?.urgentPrice}"
                                                  .split(".")
                                                  .first
                                              : "${data?.priceAfterSale}"
                                                  .split(".")
                                                  .first,

                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium!
                                              .apply(
                                                fontSizeFactor: 1.sp,
                                                color: AppColors.blackColor,
                                              )),
                                      SizedBox(
                                        width: 6.w,
                                      ),
                                      Text("جنيه",

                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium!
                                              .apply(
                                                fontSizeFactor: 1.sp,
                                                color: AppColors.blackColor,
                                              )),
                                      SizedBox(
                                        width: 15.w,
                                      ),
                                      HomeCubit.get(context)
                                                  .urgentPriceIndex ==
                                              0
                                          ? SizedBox()
                                          : Text(
                                              "${data?.totalPrice}"
                                                  .split(".")
                                                  .first,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyMedium!
                                                  .apply(
                                                    decoration: TextDecoration
                                                        .lineThrough,
                                                    fontSizeFactor: 1.sp,
                                                    color: AppColors
                                                        .primaryColor,
                                                  )),
                                      Spacer(),
                                      GestureDetector(onTap:(){cubit.addQuantity();},
                                        child: Container(
                                            margin: EdgeInsets.all(8.h),
                                            padding: EdgeInsets.all(8.h),
                                            child: Icon(
                                              Icons.add,
                                              color: AppColors.primaryColor,
                                              size: 25.h,
                                            ),
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(12.r),
                                                color: AppColors.colorFAFAFA)),
                                      ),
                                      Text(
                                        cubit.currentQuantity.toString(),
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleSmall!
                                            .apply(
                                              fontSizeFactor: 1.sp,
                                              color: AppColors.blackColor,
                                            )
                                            .copyWith(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w400),
                                      ),
                                      GestureDetector(onTap:(){cubit.removeQuantity();},
                                        child: Container(
                                            margin: EdgeInsets.all(8.h),
                                            padding: EdgeInsets.only(
                                                bottom: 10.h,
                                                right: 10.w,
                                                left: 10.w,
                                                top: 5.h),
                                            child: Icon(
                                              Icons.minimize_rounded,
                                              color: AppColors.primaryColor,
                                              size: 25.h,
                                            ),
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(12.r),
                                                color: AppColors.colorFAFAFA)),
                                      )
                                    ],
                                  ),
                                  SizedBox(
                                    height: 10.h,
                                  ),
                                  Row(
                                    children: [
                                      Text("مدة التسليم:   من ",
                                          style: Theme.of(context)
                                              .textTheme
                                              .headlineMedium!
                                              .apply(
                                                fontSizeFactor: 1.sp,
                                                color: AppColors.primaryColor,
                                              )),
                                      SizedBox(
                                        width: 5.w,
                                      ),
                                      Text(
                                          HomeCubit.get(context)
                                                      .urgentPriceIndex ==
                                                  0
                                              ? "${data?.urgentMinDate}"
                                              : "${data?.normalMinDate}",
                                          style: Theme.of(context)
                                              .textTheme
                                              .headlineMedium!
                                              .apply(
                                                fontSizeFactor: 1.sp,
                                                color: AppColors.primaryColor,
                                              )),
                                      SizedBox(
                                        width: 5.w,
                                      ),
                                      Text("الي ",
                                          style: Theme.of(context)
                                              .textTheme
                                              .headlineMedium!
                                              .apply(
                                                fontSizeFactor: 1.sp,
                                                color: AppColors.primaryColor,
                                              )),
                                      SizedBox(
                                        width: 5.w,
                                      ),
                                      Text(
                                          HomeCubit.get(
                                                          context)
                                                      .urgentPriceIndex ==
                                                  0
                                              ? "${data?.urgentMaxDate}"
                                                  "     ايام"
                                              : "${data?.normalMaxDate}"
                                                  "    ايام",
                                          style: Theme.of(context)
                                              .textTheme
                                              .headlineMedium!
                                              .apply(
                                                fontSizeFactor: 1.sp,
                                                color: AppColors.primaryColor,
                                              )),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 8.h,
                                  ),
                                  Divider(
                                      thickness: 0.5,
                                      color: AppColors.colorF7D7DA),
                                  SizedBox(
                                    height: 13.h,
                                  ),
                                  TextTitle(
                                    title: "متطلبات المنتج",
                                  ),
                                  SizedBox(
                                    height: 8.h,
                                  ),
                                  Text(data?.description ?? "",
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelLarge!
                                          .apply(
                                            fontSizeFactor: 1.sp,
                                            color: AppColors.primaryColor,
                                          )
                                          .copyWith(
                                              fontWeight: FontWeight.w400)),

                                  SizedBox(
                                    height: 20.h,
                                  ),
                        data?.colors?.length!=0?   Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                                  TextTitle(
                                    title: "اختر اللون المناسب",
                                  ),
                                  SizedBox(
                                    height: 15.h,
                                  ),
                                  ColorPickerWidget(
                                    onColorSelected: (int color) {
                                      print(color);
                                    },
                                    colors: data?.colors ?? [], ColorController: ColorController, isFilter: false,
                                  ),
                                  divider(),
                                  SizedBox(
                                    height: 13.h,
                                  ),
            ]):SizedBox(),
                                  data?.sizes?.length!=0?   Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,

                                    children: [

                                    TextTitle(
                                      title: "الحجم",
                                    ),
                                    SizedBox(
                                      height: 20.h,
                                    ),
                                    SelectedSizeWidget(
                                      
                                      sizeController:sizeController,
                                      onColorSelected: (int color) {
                                        print(color);
                                      }, size:data?.sizes??[], isFilter: false,),
                                    SizedBox(
                                      height: 22.h,
                                    ),
                                    divider(),
                                    SizedBox(
                                      height: 33.h,
                                    ),
                                  ],):SizedBox(),

                                data?.date==true?  Column(
                                  children: [
                                    GestureDetector(onTap:()=>_selectDate(context),
                                      child: CustomSelected(
                                          title: "اختر التاريخ",
                                          icon: Icons.calendar_month_outlined,
                                        ),
                                    ), SizedBox(
                                      height: 27.h,
                                    ), divider(),

                                  ],
                                ):SizedBox(),


                                  GestureDetector(
                                    onTap:(){
                                      cartCubit.pickFile(context);
                                  },

                                    child: CustomSelected(
                                      icon: Icons.download,
                                      title: "حمل ملف PDF لطباعته",
                                    ),
                                  ),
                                  cartCubit.filePicker!=null?ListTile(
                        leading: Icon(fileIcon),  // Display file icon
                        title: Text(fileName),    // Display file name

                        ):SizedBox(),

                                  SizedBox(
                                    height: 20.h,
                                  ),
                                  divider(),
                                  SizedBox(
                                    height: 20.h,
                                  ),
                                  GestureDetector(onTap:(){

                                    cartCubit.pickImages();
                                  }
            ,                                      child: CustomSelected(
                                      icon: Icons.photo_library,
                                      title: "حمل الصور الان",
                                    ),
                                  ),

            SizedBox(height: 20.h,),
                                  cartCubit.imagePicker==null?SizedBox(height: 0.h,):    SizedBox(
                                    height: 80.h,
                                    child: ListView.builder(
                                        scrollDirection: Axis.horizontal,
                                        itemCount: cartCubit.imagePicker!
                                            .length,
                                        itemBuilder: (context, index) {
                                          var path = cartCubit.imagePicker![index]
                                              .path;
                                          return Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: ClipRRect(
                                                borderRadius:
                                                BorderRadius.circular(16.r),
                                                child: Image.file(
                                                    width: 80,
                                                    height:80,
                                                    fit: BoxFit.fill,
                                                    File(path))),
                                          );
                                        }),
                                  ),

                            data?.text==true?      Form(key:formkey,
                              child: Column(
                                children: [
                                  divider(),

                                  CustomTextFormField(controller: noteController,
                                          hintTextColor: AppColors.blackColor,
                                          obscureText: false,
                                          type: TextInputType.text, validator: (value) {
                                      String? error = noteValidation(value);
                                      return error;
                                    } ,
                                          maxLines: 8,
                                          hintText:
                                          "اكتب ملاحظاتك عن المنتج هنا ....",
                                        ),
                                ],
                              ),
                            ):SizedBox(),
                                  SizedBox(
                                    height: 24.h,
                                  ),

                                ],
                              ),
                            )
                          ],
                        );
                      }),
                ),
                BlocConsumer<CartCubit, CartState>(
                            listener: (context, state) {
                              if(state is AddProductToCartSuccessState){
                                flutterToast(context: context, message: "add success", success: true);
                              }
                
                              if(state is AddProductToCartErrorState){
                                flutterToast(context: context, message:state.errorMessage, success: false);
                              }
                              // TODO: implement listener
                            },
                            builder: (context, state) {
                              return Padding(
                                padding:  EdgeInsets.only(bottom: 24.0.h,top: 10.h),
                                child: CustomPaymentButton(onTapCart: (){
if(data?.isActive==null ?widget.isActive:data?.isActive==true){

                                                          CartCubit.get(context).addProductToCart(
                                                    text:   data?.text==true? noteController.text:null,
                                                      color :data?.colors?.length!=0?ColorController.text:null,
                                                      size :data?.sizes?.length!=0?sizeController.text:null,
                                                      date: data?.date==true? dateController.text:null,
                                                      productId: widget.id,
                                                      type: cubit.urgentPriceIndex == 0?"مستعجل":"عادي",
                                                      quantity: cubit.currentQuantity,

                                                  );}
else{

  flutterToast(context: context, message: "هذا المنتج غير متوفر الان", success: false);



}







},isLoading: state is AddProductToCartLoadingState?false:true, favorite: data?.isFavorite??false, id: widget.id ,
                                  cubit:cubit ,



                                  ),
                              );
                            },
                          )
              ],
            );
  },
),
);
          },
        ),
      ),
    );
  }

  Widget divider() => Divider(thickness: 0.5, color: AppColors.colorF7D7DA);
}
