import'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/component_in_general.dart';
class EntryScreen extends StatefulWidget {
  const EntryScreen({super.key});
  @override
  State<EntryScreen> createState() => _EntryScreenState();
}
class _EntryScreenState extends State<EntryScreen> {
  int _rating = 0;
  void _setRating(int rating) {
    setState(() {
      _rating = rating;
    });
  }
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: CustomAppBar(
        title: "اترك تقييم",
        leading: SizedBox(),
        context: context,
      ),body: Padding(
        padding: EdgeInsetsDirectional.symmetric(horizontal: 24.w),
        child: Column(

        crossAxisAlignment: CrossAxisAlignment.start,
        children:
        [
        Row(children: [
          CustomButton(isColor:false,
            width: 91.w,
            text: "نشر",
            color: AppColors.whiteColor,
            onTap: () {
            },
          ),
        Spacer(),
          Text(
            "الغاء",
            style: Theme.of(context)
          .textTheme
          .bodyMedium!
          .apply(fontSizeFactor: 1.sp,color:AppColors.primaryColor).copyWith(fontSize: 15)

          ),
        ],),SizedBox(height: 30.h,),    Text("كيف كان طلبك ؟",
            style: Theme.of(context)
                .textTheme
                .bodyMedium!
                .apply(
              fontSizeFactor: 1.sp,
              color: AppColors.blackColor,
            ).copyWith(fontWeight: FontWeight.bold,fontSize: 20)
        ),

          SizedBox(height: 14.h,),
          Text("تقييمك",
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium!
                  .apply(
                fontSizeFactor: 1.sp,
                color: AppColors.blackColor,
              ).copyWith(fontWeight: FontWeight.w400,fontSize: 14)
          ),          SizedBox(height: 14.h,),

          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: List.generate(5, (index) {
              return GestureDetector(
                onTap: () => _setRating(index + 1),
                child: Icon(
                  index < _rating ? Icons.star : Icons.star_border,
                  size: 27,
                  color: Colors.yellow,
                ),
              );
            }),
          ),
          SizedBox(height: 28.h,),

          Divider(thickness: 1.5, color: AppColors.colorF7D7DA),
          SizedBox(height: 28.h,),

      CustomTextFormField(
      hintTextColor: AppColors.blackColor,
      obscureText: false,
      type: TextInputType.text,
      maxLines: 8,
      hintText: "اكتب تقييمك",
    ),

          SizedBox(height: 28.h,),
                  Divider(thickness: 1.5, color: AppColors.colorF7D7DA,),
SizedBox(height: 50.h,),

Row(
  children: [
    Image.asset("assets/images/image 3.png",height: 100.h,width: 100.w,fit: BoxFit.fill,),Spacer(),
  CustomButton(isColor:false,isColor1:true,
    width: 152.w,
    text: "اضف صورة",
    color: AppColors.whiteColor,
    onTap: () {
    },
  ),
],)
        ],),
      ),);
  }
}
