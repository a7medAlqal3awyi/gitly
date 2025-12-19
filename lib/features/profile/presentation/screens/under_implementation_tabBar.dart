import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/component_in_general.dart';
import '../../domain/entites/order_entity.dart';
import '../widgets/custom_order.dart';

class UnderImplementationTabBar extends StatelessWidget {
  const UnderImplementationTabBar({super.key, required this.inProgressList});

final   List<OrderEntity> inProgressList;

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Column(children: [

        Expanded(child: ListView.builder(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 25.w),
            itemCount: inProgressList.length,itemBuilder: (context,index){
              return CustomOrder(
          orderEntity: inProgressList[index],); })),



      ],),
    );
  }
}
