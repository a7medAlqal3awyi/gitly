import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:giftly/features/authentication/presentation/screens/welcome_screen.dart';
import 'package:giftly/features/profile/presentation/controller/profile_cubit.dart';
import '../../../../core/services/services_locator.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/component_in_general.dart';
import '../../../../core/utils/constant.dart';
import '../../../../core/utils/images_paths.dart';
import '../../../../core/utils/shared _pref.dart';
class LogoutWidget extends StatelessWidget {
  const LogoutWidget({super.key});
    @override
  Widget build(BuildContext context) {
    return   AlertDialog(
      backgroundColor: AppColors.whiteColor,
      content: Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(32.r),color:AppColors.whiteColor ),
        height: 300.h,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding:  EdgeInsets.only(left: 230.w),
              child: GestureDetector( onTap:(){Navigator.pop(context);},child: Icon(Icons.cancel_outlined,color:AppColors.blackColor,size: 25,)),
            ),
SvgPicture.asset(ImagesPath.logout_image,height:161.h,width: 180.w,fit:BoxFit.fill),
            Text(
              'هل تريد تسجيل الخروج؟' ,
              style: Theme.of(context).textTheme.labelLarge!.apply(
                fontSizeFactor: 1.sp,
                color: AppColors.blackColor,
              ).copyWith(fontSize: 17),
            ),
SizedBox(height: 23.h,),
            Row(
              children: [
                BlocProvider(
                  create: (context) => sl<ProfileCubit>(),
                  child: BlocConsumer<ProfileCubit, ProfileState>(
                    listener: (context, state) {
                      if(state is LogOutSuccessState){
                        token = PreferenceUtils.getString(SharedKeys.token);
                        print(token);
                        flutterToast(
                            context: context,
                            message:"تم تسجيل الخروج بنجاح",
                            success: true);
                        navigateAndRemove(context, const WelcomeScreen());

                      }
                      if(state is LogOutErrorState){
                        flutterToast(
                            context: context,
                            message: state.errorMessage,
                            success: true);
                      }
                      // TODO: implement listener
                    },
                    builder: (context, state) {
                      return  CustomButton(width:120.w,
                        onTap: () {
                          PreferenceUtils.removeData(SharedKeys.token);

                          ProfileCubit.get(context).logOut();
                        },
                        isLoading:  state is ChangePasswordLoadingState?false:true,
                        text: 'تسجيل خروج',
                        color: AppColors.primaryColor,
                      );
                    },
                  ),
                ),
                SizedBox(width: 12.h,),
                CustomButton(width:120.w ,
                  onTap: () {Navigator.pop(context);},
                  isColor: false,
                  text: ' الغاء',
                  color: AppColors.whiteColor,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}