import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:giftly/features/profile/presentation/controller/profile_cubit.dart';
import 'package:giftly/features/profile/presentation/screens/shipped_tabBar.dart';
import 'package:giftly/features/profile/presentation/screens/under_implementation_tabBar.dart';
import 'package:giftly/features/profile/presentation/screens/under_review_tabBar_screen.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/services/services_locator.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/component_in_general.dart';
import '../../domain/entites/order_entity.dart';
import '../../../cart/presentation/controller/cart_cubit.dart';
import '../widgets/order_tabBar_title_widget.dart';
import 'canceled_screen.dart';
import 'received_tabBar.dart';
import 'order_empty_screen.dart';

class MyOrderScreen extends StatefulWidget {
  const MyOrderScreen({
    super.key,
  });

  @override
  State<MyOrderScreen> createState() => _MyOrderScreenState();
}

class _MyOrderScreenState extends State<MyOrderScreen>
    with TickerProviderStateMixin {
  List<OrderEntity> underReviewList = [];

  List<OrderEntity> inProgressList = [];
  List<OrderEntity> shippedList = [];
  List<OrderEntity> receivedList = [];
  List<OrderEntity> cancelList = [];

  void categorizeServices(List<OrderEntity> orders) {
    underReviewList =
        orders.where((order) => order.status == "قيد المعاينة").toList();
    inProgressList =
        orders.where((order) => order.status == "قيد التنفيذ").toList();
    shippedList = orders.where((order) => order.status == "تم الشحن").toList();
    receivedList =
        orders.where((order) => order.status == "تم الاستلام").toList();
    cancelList = orders.where((order) => order.status == "تم الالغاء").toList();
  }

  @override
  Widget build(BuildContext context) {
    TabController? tabController = TabController(length: 5, vsync: this);

    List<String> tabLabels = [
      "قيد المعاينة",
      "قيد التنفيذ",
      "تم الشحن",
      "تم الاستلام",
      "تم الالغاء",
    ];
    return Scaffold(
        appBar: CustomAppBar(
          leading: SizedBox(),
          title: "طلباتي",
          context: context,
        ),
        body: BlocProvider(
          create: (context) => sl<ProfileCubit>()..getAllOrders(),
          child: BlocBuilder<ProfileCubit, ProfileState>(
            builder: (context, state) {
              var cubit = ProfileCubit.get(context);
              var orders = cubit.orders;
              if (orders.isNotEmpty) {
                categorizeServices(orders);
              }
              return state is GetAllOrdersLoadingState
                  ? Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primaryColor,
                      ),
                    )
                  :  state is GetAllOrdersErrorState
                  ?  Column(
                children: [
                  SizedBox(height: 200.h,),
                  Center(
                    child: Text(
                      state.errorMessage,
                      style: Theme.of(context).textTheme.labelLarge!.apply(
                        fontSizeFactor: 1.sp,
                        color: AppColors.color303030,
                      ),
                    ),
                  ),
                ],
              ):         Column(
                      children: [
                        OrderTabBarTitleWidget(
                          tabController: tabController,
                          tabLabels: tabLabels,
                        ),
                        Expanded(
                          child: TabBarView(
                            controller: tabController,
                            children: [
                              underReviewList.isEmpty
                                  ? OrderEmptyScreen(
                                      title: "قيد المعاينة",
                                    )
                                  : UnderReviewTabBar(
                                      underReviewList: underReviewList,
                                      cubit: cubit),
                              inProgressList.isEmpty
                                  ? OrderEmptyScreen(
                                      title: "قيد التنفيذ",
                                    )
                                  : UnderImplementationTabBar(
                                      inProgressList: inProgressList,
                                    ),
                              shippedList.isEmpty
                                  ? OrderEmptyScreen(title: "تم شحنها")
                                  : ShippedTabBar(
                                      shippedList: shippedList,
                                    ),
                              receivedList.isEmpty
                                  ? OrderEmptyScreen(title: "تم استلامها")
                                  : ReceivedTabBar(receivedList: receivedList),
                              cancelList.isEmpty
                                  ? OrderEmptyScreen(
                                      title: " تم إلغاؤه",
                                    )
                                  : CanceledScreen(
                                      cancelList: cancelList, cubit: cubit)
                            ],
                          ),
                        )
                      ],
                    );
            },
          ),
        ));
  }
}
