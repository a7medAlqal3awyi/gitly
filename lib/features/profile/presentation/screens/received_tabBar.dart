import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/component_in_general.dart';
import '../../domain/entites/order_entity.dart';
import '../widgets/custom_order.dart';
import 'my_order_screen.dart';
class ReceivedTabBar extends StatelessWidget {
  const ReceivedTabBar({super.key, required this.receivedList});
 final  List<OrderEntity> receivedList ;

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: ListView.builder(
          padding: EdgeInsetsDirectional.symmetric(horizontal: 25.w),

          itemCount: receivedList.length,itemBuilder: (context,index){return CustomOrder(orderEntity: receivedList[index],); }),
    );
  }
}
