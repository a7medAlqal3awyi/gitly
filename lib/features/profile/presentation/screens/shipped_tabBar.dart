import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/component_in_general.dart';
import '../../domain/entites/order_entity.dart';
import '../widgets/custom_order.dart';

class ShippedTabBar extends StatelessWidget {
  const ShippedTabBar({super.key, required this.shippedList});

  final   List<OrderEntity> shippedList ;

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Column(children: [

        Expanded(child: ListView.builder(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 25.w),

            itemCount: shippedList.length,itemBuilder: (context,index){return CustomOrder(
          orderEntity: shippedList[index],); })),



      ],),
    );
  }
}
