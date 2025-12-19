import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/app_color.dart';

class HistorySearch extends StatelessWidget {
  const HistorySearch({super.key});

  @override
  Widget build(BuildContext context) {
    return           Row(children: [
      Icon(Icons.access_time_rounded,color:AppColors.colorAAAAAA),SizedBox(width: 12.w,),
      Text("مج حراري ",
          style: Theme.of(context)
              .textTheme
              .displayLarge!
              .apply(
            fontSizeFactor: 1.sp,
            color: AppColors.colorAAAAAA,
          ).copyWith(fontWeight: FontWeight.bold)),Spacer(),
      Icon(Icons.close,color:AppColors.colorAAAAAA),

    ],);

  }
}