import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:giftly/core/utils/app_color.dart';
import 'package:giftly/core/utils/component_in_general.dart';
import 'package:giftly/core/utils/constant.dart';
import 'package:giftly/features/home/presentation/screens/products_category_screen.dart';
import 'package:giftly/features/home/presentation/screens/search_screen.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../../core/services/services_locator.dart';
import '../../../../core/utils/images_paths.dart';
import '../../../authentication/presentation/screens/login_screen.dart';
import '../controller/home_cubit.dart';
import '../widgets/home_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> sliderImages = [
    "https://t3.ftcdn.net/jpg/02/83/12/22/240_F_283122277_Rqwa1dgunEwuYxmc1YJzPpolPSXsNV1e.jpg",
    "https://t3.ftcdn.net/jpg/02/83/12/22/240_F_283122277_Rqwa1dgunEwuYxmc1YJzPpolPSXsNV1e.jpg"
  ];
  int activeIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: '',
        context: context,
        actions: Padding(
          padding:
              EdgeInsetsDirectional.symmetric(horizontal: 10.w, vertical: 10.h),
          child: Image.asset(ImagesPath.logo,
              height: 30.h, width: 30.w, fit: BoxFit.fill),
        ),
      ),
      body: ListView.builder(
        physics: BouncingScrollPhysics(),
        itemCount: 1,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 12.w),
            child: Column(
              children: [
                SizedBox(
                  height: 20.h,
                ),
                SizedBox(
                  height: 31.h,
                ),
                CarouselSliderWidget(
                  width: 341.w,
                  height: 186.h,
                  onPageChanged: (index) {
                    setState(() {
                      activeIndex = index;
                    });
                  },
                  sliderImages: sliderImages,
                ),
                SizedBox(
                  height: 11.h,
                ),
                Padding(
                  padding: EdgeInsets.only(bottom: 2.0.h),
                  child: AnimatedSmoothIndicator(
                    effect: ExpandingDotsEffect(
                      dotColor: Color(0xffD2EBE8),
                      dotHeight: 10
                          .w, // Keep height and width equal for circular shape
                      expansionFactor: 1.5,
                      dotWidth: 10.w,
                      spacing: 2.w,
                      activeDotColor: AppColors.primaryColor,
                    ),
                    count: 2,
                    activeIndex: activeIndex,
                  ),
                ),
                SizedBox(
                  height: 24.h,
                ),
                SearchWidget(onTap: (){
                      navigateTo(context, token==''? LoginScreen():  SearchScreen());


                  },readOnly:true),
                SizedBox(
                  height: 29.h,
                ),
                BlocProvider(
                  create: (context) => sl<HomeCubit>()..getAllCategory(),
                  child: BlocBuilder<HomeCubit, HomeState>(
                    builder: (context, state) {
                      var cubit = HomeCubit.get(context).categories;
                      return state is GetAllCategoryLoadingState
                          ? Center(
                              child: CircularProgressIndicator(
                                  color: AppColors.primaryColor),
                            )
                          : cubit.isNotEmpty
                              ? ListView.separated(
                                  physics: NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  scrollDirection: Axis.vertical,
                                  itemBuilder: (context, index) {
                                    return TypesOfPrinting(
                                      onTap: () {
                                        navigateTo(
                                            context,
                                            token==''? LoginScreen():  ProductsCategoryScreen(
                                              id: cubit[index].id ?? 0,
                                            ));
                                      },
                                      productEntity: cubit[index],
                                    );
                                  },
                                  separatorBuilder: (context, index) {
                                    return SizedBox(
                                      height: 19.h,
                                    );
                                  },
                                  itemCount: cubit.length)
                              : Center(child: Text('No Data'));
                    },
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
