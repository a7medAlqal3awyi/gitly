import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../domain/entites/order_entity.dart';
import '../controller/profile_cubit.dart';
import '../widgets/custom_order.dart';
class CanceledScreen extends StatelessWidget {
  const CanceledScreen({super.key, required this.cancelList, this.cubit});
  final List<OrderEntity> cancelList ;
  final ProfileCubit ?cubit;

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: ListView.builder(
          padding: EdgeInsetsDirectional.symmetric(horizontal: 25.w),

          itemCount: cancelList.length,itemBuilder: (context,index){return CustomOrder(cubit: cubit,isReorder: true,orderEntity: cancelList[index],); }),
    );
  }
}
