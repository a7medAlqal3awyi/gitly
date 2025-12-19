import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/app_color.dart';

class OrderTabBarTitleWidget extends StatelessWidget {
  const OrderTabBarTitleWidget({
    super.key,
    required this.tabController,
    required this.tabLabels,
  });


  final TabController? tabController;
  final List<String> tabLabels;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: tabController!,
      builder: (context, child) {
        return TabBar(
          indicatorSize: TabBarIndicatorSize.label,
          isScrollable: true,
          indicatorColor: AppColors.primaryColor,
          indicatorWeight: 2,
          controller: tabController,
          tabs: [
            for (int i = 0; i < tabLabels.length; i++)
              Padding(
                padding: EdgeInsetsDirectional.only(
                    bottom: 8.0.h, start: 10.w, end: 10.w),
                child: Text(
                  tabLabels[i],
                  style: Theme.of(context).textTheme.displayLarge!.apply(
                    fontSizeFactor: 1.sp,
                    // Change color based on whether the tab is active or not
                    color: tabController?.index == i
                        ? AppColors.primaryColor // Active tab color
                        : Colors.grey, // Inactive tab color
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
          ],
        );
      },
    );
  }
}



// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:giftly/features/home/presentation/screens/under_review_tabBar_screen.dart';
// import 'package:shimmer/shimmer.dart';
//
// import '../../../../core/utils/app_color.dart';
// import '../../../../core/utils/component_in_general.dart';
//
// class OrderTabBarTitleWidget extends StatelessWidget {
//   const OrderTabBarTitleWidget({
//     super.key,
//     required this.tabController,
//     required this.tabLabels,
//   });
//
//   final TabController? tabController;
//   final List<String> tabLabels;
//
//   @override
//   Widget build(BuildContext context) {
//     return TabBar(
//       indicatorSize: TabBarIndicatorSize.label,
//       isScrollable: true,
//       indicatorColor: AppColors.primaryColor,
//       indicatorWeight: 2,
//       controller: tabController,
//       tabs: [
//         for (int i = 0; i < tabLabels.length; i++)
//           Padding(
//             padding: EdgeInsetsDirectional.only(bottom: 8.0.h,start: 10.w,end: 10.w),
//             child: Text(
//               tabLabels[i],
//               style: Theme.of(context).textTheme.headlineSmall!.apply(
//                 fontSizeFactor: 1.sp,
//                 // Change color based on whether the tab is active or not
//                 color: tabController?.index == i
//                     ? AppColors.primaryColor  // Active tab color
//                     : Colors.grey,            // Inactive tab color
//               ),
//               textAlign: TextAlign.center,
//             ),
//           ),
//       ],
//     );
//   }
// }
