import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:giftly/core/utils/constant.dart';
import 'package:giftly/core/utils/images_paths.dart';
import 'package:giftly/features/profile/presentation/screens/my_order_screen.dart';
import 'package:giftly/features/profile/presentation/screens/notifications_screen.dart';
import 'package:giftly/features/profile/presentation/screens/privacy_policy_screen.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shimmer/shimmer.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../core/services/services_locator.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/component_in_general.dart';
import '../../../authentication/presentation/controller/auth_cubit.dart';
import '../controller/profile_cubit.dart';
import '../widgets/logout_widget.dart';
import 'account_settings_screen.dart';
import 'delivery_address_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  void signout() {
    showDialog(
        barrierColor: AppColors.blackColor.withOpacity(0.6),
        context: context,
        builder: (BuildContext context) {
          return const LogoutWidget();
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: CustomAppBar(
          actions: SizedBox(),
          leading: SizedBox(),
          title: "الصفحة الشخصية",
          context: context,
        ),
        body: SingleChildScrollView(
          child: BlocProvider(
            create: (context) => sl<ProfileCubit>()..getUser(),
            child: BlocBuilder<ProfileCubit, ProfileState>(
              builder: (context, state) {
                return Skeletonizer(
                  enabled: ProfileCubit.get(context).userDataEntity == null,
                  child: Column(
                    children: [
                      Padding(
                        padding:
                        EdgeInsetsDirectional.symmetric(horizontal: 135.w),
                        child: Stack(
                        children: [
                          ProfileCubit.get(context).imagepicker == null
                            ? ClipRRect(
                                            borderRadius: BorderRadius.circular(90.r),
                                            child: CachedNetworkImage(
                        width: 100.w,
                        height: 100.h,
                        imageUrl: ProfileCubit.get(context)
                            .userDataEntity
                            ?.image ??
                            "https://up.yimg.com/ib/th?id=OIP.IGNf7GuQaCqz_RPq5wCkPgHaLH&pid=Api&rs=1&c=1&qlt=95&w=78&h=118",
                        imageBuilder: (context, imageProvider) =>
                            Container(
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: imageProvider,
                                  fit: BoxFit.fill,
                                ),
                              ),
                            ),
                        placeholder: (context, url) => Shimmer.fromColors(
                          baseColor: AppColors
                              .colorB2B2B2, // Assuming these are your app colors
                          highlightColor:
                          AppColors.greyColor.withOpacity(0.5),
                          child: Container(
                            decoration: BoxDecoration(
                              color: AppColors.whiteColor,
                              borderRadius: BorderRadius.circular(
                                  14.r), // Assuming you use screenUtil
                            ),
                          ),
                        ),
                        errorWidget: (context, url, error) =>
                        const Icon(Icons.error),
                                            ),
                                          )
                            : ClipRRect(
                          borderRadius: BorderRadius.circular(90),
                          child: Image.file(
                              fit: BoxFit.fill,
                              width: 108,
                              height: 108,
                              File(ProfileCubit.get(context)
                                  .imagepicker!
                                  .path)),
                        ),
                        Positioned(
                          right: 3.w,
                          bottom: -8.h,
                          child:   BlocBuilder<ProfileCubit, ProfileState>(
  builder: (context, state) {
    return GestureDetector(
      onTap: () async {
        final pickedImage = await ImagePicker().pickImage(source: ImageSource.gallery);

        if (pickedImage != null) {
          ProfileCubit.get(context).pickImage(pickedImage);

          ProfileCubit.get(context).addProfilePhoto();
        }
      },
                            child: Container(
                              width: 35.h,
                              height: 35.h,
                              decoration: BoxDecoration(
                                  color: AppColors.whiteColor,
                                  borderRadius:
                                  BorderRadiusDirectional.circular(90.r)),
                              child: SvgPicture.asset(
                                ImagesPath.camera,
                                width: 30.w,
                                height: 30.h,
                                fit: BoxFit.fill,
                              ),
                            ),
                          );
  },
)
                        )

                          ],
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Text(
                        ProfileCubit.get(context).userDataEntity?.userName ??
                            "",
                        style: Theme.of(context)
                            .textTheme
                            .titleSmall!
                            .apply(
                              fontSizeFactor: 1.sp,
                              color: AppColors.blackColor,
                            )
                            .copyWith(
                                fontSize: 14, fontWeight: FontWeight.w600),
                      ),
                      Text(
                        ProfileCubit.get(context).userDataEntity?.email ?? "",
                        style: Theme.of(context)
                            .textTheme
                            .titleLarge!
                            .apply(
                              fontSizeFactor: 1.sp,
                              color: AppColors.color919191,
                            )
                            .copyWith(
                                fontSize: 14, fontWeight: FontWeight.w500),
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.symmetric(
                            horizontal: 16.w, vertical: 10.h),
                        child: Container(
                          padding: EdgeInsetsDirectional.all(20.h),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20.r),
                              color: AppColors.whiteColor,
                              border: Border.all(
                                  color: AppColors.primaryColor, width: 1.5.w)),
                          child: Column(
                            children: [
                              profileItem(
                                  onTap: () {
                                    navigateTo(
                                        context,
                                        AccountSettingsScreen(
                                          email: ProfileCubit.get(context)
                                                  .userDataEntity
                                                  ?.email ??
                                              "",
                                          phoneNumber: ProfileCubit.get(context)
                                                  .userDataEntity
                                                  ?.phoneNumber ??
                                              "",
                                          userName: ProfileCubit.get(context)
                                                  .userDataEntity
                                                  ?.userName ??
                                              "",
                                        ));
                                  },
                                  imagePath: ImagesPath.setting,
                                  title: "اعدادات الحساب",
                                  widget: SizedBox()),
                              SizedBox(
                                height: 20.h,
                              ),
                              profileItem(
                                onTap: () {
                                  navigateTo(context, NotificationsScreen());
                                },
                                imagePath: ImagesPath.notification,
                                title: "الاشعارات",
                                widget: Switch(
                                    value: true,
                                    onChanged: (h) {},
                                    activeColor: AppColors.primaryColor),
                                isArrow: false,
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.symmetric(
                            horizontal: 16.w, vertical: 27.h),
                        child: Container(
                          padding: EdgeInsetsDirectional.all(20.h),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20.r),
                              color: AppColors.whiteColor,
                              border: Border.all(
                                  color: AppColors.primaryColor, width: 1.5.w)),
                          child: Column(
                            children: [
                              profileItem(
                                  onTap: () {
                                    navigateTo(context, PrivacyPolicyScreen());
                                  },
                                  imagePath: ImagesPath.setting,
                                  title: "سياسة الخصوصية",
                                  widget: SizedBox()),
                              SizedBox(
                                height: 20.h,
                              ),
                              profileItem(
                                imagePath: ImagesPath.message,
                                title: "تواصل معنا",
                                widget: SizedBox(),
                              ),
                              SizedBox(
                                height: 20.h,
                              ),
                              profileItem(
                                onTap: () {
                                  navigateTo(context, MyOrderScreen());
                                },
                                imagePath: ImagesPath.requests,
                                title: "طلباتي",
                                widget: SizedBox(),
                              ),
                              SizedBox(
                                height: 20.h,
                              ),
                              profileItem(
                                onTap: () {
                                  navigateTo(context, DeliveryAddressScreen());
                                },
                                imagePath: ImagesPath.Location,
                                title: "عنوان التوصيل",
                                widget: SizedBox(),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.symmetric(
                          horizontal: 16.w,
                        ),
                        child: Container(
                          padding: EdgeInsetsDirectional.all(20.h),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20.r),
                              color: AppColors.whiteColor,
                              border: Border.all(
                                  color: AppColors.primaryColor, width: 1.5.w)),
                          child: Column(
                            children: [

                              profileItem(
                                  onTap: signout,
                                  imagePath: ImagesPath.logout,
                                  title: "تسجيل الخروج",
                                  widget: SizedBox(),
                                  isArrow: false,
                                  isRed: false),
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                );
              },
            ),
          ),
        ));
  }
}

class profileItem extends StatelessWidget {
  const profileItem({
    super.key,
    this.onTap,
    required this.imagePath,
    required this.title,
    this.isArrow = true,
    this.isRed = true,
    required this.widget,
  });
  final String imagePath;
  final String title;
  final bool isArrow;
  final bool isRed;
  final Widget widget;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          SvgPicture.asset(
            imagePath,
            width: 30.w,
            height: 30.h,
            fit: BoxFit.fill,
            color: isRed ? AppColors.primaryColor : AppColors.redColor,
          ),
          SizedBox(
            width: 10.w,
          ),
          Text(
            title,
            style: Theme.of(context)
                .textTheme
                .titleSmall!
                .apply(
                  fontSizeFactor: 1.sp,
                  color: AppColors.blackColor,
                )
                .copyWith(fontSize: 14, fontWeight: FontWeight.w400),
          ),
          Spacer(),
          isArrow
              ? Icon(Icons.arrow_forward_ios,
                  size: 20, color: AppColors.primaryColor)
              : widget,
        ],
      ),
    );
  }
}
