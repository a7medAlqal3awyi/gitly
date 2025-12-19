import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/component_in_general.dart';
import '../../domain/entites/order_entity.dart';
import '../controller/profile_cubit.dart';
import '../widgets/custom_order.dart';
class UnderReviewTabBar extends StatelessWidget {
  const UnderReviewTabBar({super.key, required this.underReviewList, this.cubit});

final   List<OrderEntity> underReviewList ;
  final ProfileCubit ?cubit;

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Column(children: [

        Expanded(child: ListView.builder(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 25.w),

            itemCount: underReviewList.length,itemBuilder: (context,index){return CustomOrder(cubit: cubit,
          isCancel: true,
          orderEntity: underReviewList[index],); })),



      ],),
    );
  }
}
