import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:giftly/features/home/presentation/screens/bottom_nav_screen.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shimmer/shimmer.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../core/services/services_locator.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/app_string.dart';
import '../../../../core/utils/component_in_general.dart';
import '../../../../core/utils/constant.dart';
import '../../../../core/utils/images_paths.dart';
import '../../../authentication/presentation/widgets/validation.dart';
import '../controller/profile_cubit.dart';
import '../widgets/change_password_widget.dart';

class AccountSettingsScreen extends StatefulWidget {
  const AccountSettingsScreen(
      {super.key,
      required this.email,
      required this.phoneNumber,
      required this.userName});
  final String email;
  final String phoneNumber;
  final String userName;

  @override
  State<AccountSettingsScreen> createState() => _AccountSettingsScreenState();
}

class _AccountSettingsScreenState extends State<AccountSettingsScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController userNameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();
    emailController.text = widget.email;
    userNameController.text = widget.userName;
    phoneController.text = widget.phoneNumber;
  }

  @override
  void dispose() {
    emailController.dispose();
    userNameController.dispose();
    phoneController.dispose();
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        appBar: CustomAppBar(
          leading: SizedBox(),
          title: "اعدادات الحساب",
          context: context,
        ),
        body: ListView.builder(
            itemCount: 1,
            itemBuilder: (context, state) {
              return Form(
                key: formkey,
                child: Column(
                  children: [
                    BlocProvider(
                        create: (context) => sl<ProfileCubit>()..getUser(),
                        child: BlocBuilder<ProfileCubit, ProfileState>(
                            builder: (context, state) {
                          return Skeletonizer(
                              enabled:
                                  ProfileCubit.get(context).userDataEntity ==
                                      null,
                              child: Column(children: [
                                Padding(
                                  padding: EdgeInsetsDirectional.symmetric(
                                      horizontal: 135.w),
                                  child: Stack(
                                    children: [
                                      ProfileCubit.get(context).imagepicker ==
                                              null
                                          ? ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(90.r),
                                              child: CachedNetworkImage(
                                                width: 100.w,
                                                height: 100.h,
                                                imageUrl: ProfileCubit.get(
                                                            context)
                                                        .userDataEntity
                                                        ?.image ??
                                                    "https://up.yimg.com/ib/th?id=OIP.IGNf7GuQaCqz_RPq5wCkPgHaLH&pid=Api&rs=1&c=1&qlt=95&w=78&h=118",
                                                imageBuilder:
                                                    (context, imageProvider) =>
                                                        Container(
                                                  decoration: BoxDecoration(
                                                    image: DecorationImage(
                                                      image: imageProvider,
                                                      fit: BoxFit.fill,
                                                    ),
                                                  ),
                                                ),
                                                placeholder: (context, url) =>
                                                    Shimmer.fromColors(
                                                  baseColor: AppColors
                                                      .colorB2B2B2, // Assuming these are your app colors
                                                  highlightColor: AppColors
                                                      .greyColor
                                                      .withOpacity(0.5),
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      color:
                                                          AppColors.whiteColor,
                                                      borderRadius: BorderRadius
                                                          .circular(14
                                                              .r), // Assuming you use screenUtil
                                                    ),
                                                  ),
                                                ),
                                                errorWidget:
                                                    (context, url, error) =>
                                                        const Icon(Icons.error),
                                              ),
                                            )
                                          : ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(90),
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
                                          child: BlocBuilder<ProfileCubit,
                                              ProfileState>(
                                            builder: (context, state) {
                                              return GestureDetector(
                                                onTap: () async {
                                                  final pickedImage =
                                                      await ImagePicker()
                                                          .pickImage(
                                                              source:
                                                                  ImageSource
                                                                      .gallery);

                                                  if (pickedImage != null) {
                                                    ProfileCubit.get(context)
                                                        .pickImage(pickedImage);

                                                    ProfileCubit.get(context)
                                                        .addProfilePhoto();
                                                  }
                                                },
                                                child: Container(
                                                  width: 35.h,
                                                  height: 35.h,
                                                  decoration: BoxDecoration(
                                                      color:
                                                          AppColors.whiteColor,
                                                      borderRadius:
                                                          BorderRadiusDirectional
                                                              .circular(90.r)),
                                                  child: SvgPicture.asset(
                                                    ImagesPath.camera,
                                                    width: 30.w,
                                                    height: 30.h,
                                                    fit: BoxFit.fill,
                                                  ),
                                                ),
                                              );
                                            },
                                          ))
                                    ],
                                  ),
                                ),
                                SizedBox(height: 10.h),
                                Text(
                                  ProfileCubit.get(context)
                                          .userDataEntity
                                          ?.userName ??
                                      "",
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleSmall!
                                      .apply(
                                        fontSizeFactor: 1.sp,
                                        color: AppColors.blackColor,
                                      )
                                      .copyWith(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600),
                                ),
                                Text(
                                  ProfileCubit.get(context)
                                          .userDataEntity
                                          ?.email ??
                                      "",
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleLarge!
                                      .apply(
                                        fontSizeFactor: 1.sp,
                                        color: AppColors.color919191,
                                      )
                                      .copyWith(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500),
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                              ]));
                        })),
                    Padding(
                      padding: EdgeInsetsDirectional.symmetric(
                          horizontal: 16.5.h, vertical: 30.h),
                      child: Column(
                        children: [
                          CustomTextFormField(
                            hintText: "اسم المستخدم",
                            controller: userNameController,
                            obscureText: false,
                            type: TextInputType.text,
                            validator: (value) {
                              String? error = usernameValidation(value);
                              return error;
                            },
                            customPrefix: Padding(
                              padding: const EdgeInsets.all(11.0),
                              child: SvgPicture.asset(ImagesPath.user,
                                  height: 24.h, width: 24.w),
                            ),
                          ),
                          SizedBox(
                            height: 16.h,
                          ),
                          CustomTextFormField(
                            hintText: "البريد الإلكتروني",
                            controller: emailController,
                            obscureText: false,
                            type: TextInputType.text,
                            validator: (value) {
                              String? error = emailValidation(value);
                              return error;
                            },
                            customPrefix: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: SvgPicture.asset(ImagesPath.email,
                                  height: 24.h, width: 24.w),
                            ),
                          ),
                          SizedBox(
                            height: 16.h,
                          ),
                          CustomTextFormField(

                            hintText: "********",
                            obscureText: false,
                            type: TextInputType.text,
                            readOnly: true,
                            customPrefix: Padding(
                              padding: EdgeInsets.all(12.0.r),
                              child: SvgPicture.asset(ImagesPath.lock,
                                  height: 24.h, width: 24.w),
                            ),
                            customSuffix: GestureDetector(
                              onTap: () {
                                showModalBottomSheet(
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(20.r)),
                                    barrierColor:
                                        Color.fromRGBO(33, 33, 33, 0.75),
                                    context: context,
                                    builder: (BuildContext context) {
                                      return ChangePasswordWidget();
                                    });
                              },
                              child: Padding(
                                padding: EdgeInsets.all(12.0.r),
                                child: SvgPicture.asset(ImagesPath.edit,
                                    height: 24.h, width: 24.w),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 16.h,
                          ),
                          CustomTextFormField(
                            hintText: "رقم الجوال",
                            controller: phoneController,
                            obscureText: false,
                            type: TextInputType.text,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return AppString.fieldCannotEmpty;
                              }
                              return null;
                            },
                            customPrefix: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Transform.rotate(
                                  angle: 90,
                                  child: SvgPicture.asset(ImagesPath.phone,
                                      height: 24.h, width: 24.w)),
                            ),
                          ),
                          SizedBox(
                            height: 100.h,
                          ),
                          BlocProvider(
                            create: (context) => sl<ProfileCubit>(),
                            child: BlocConsumer<ProfileCubit, ProfileState>(
                              listener: (context, state) {
                                if (state is UpdateUserSuccessState) {
                                  flutterToast(
                                      context: context,
                                      message: "تم تحديث بيانات الحساب بنجاح",
                                      success: true);
                                  navigateTo(context,
                                      BottomNavScreen(currentIndex: 3));
                                }
                                if (state is UpdateUserErrorState) {
                                  flutterToast(
                                      context: context,
                                      message: state.errorMessage,
                                      success: false);
                                }
                                // TODO: implement listener
                              },
                              builder: (context, state) {
                                return CustomButton(
                                  isLoading: state is UpdateUserLoadingState
                                      ? false
                                      : true,
                                  width: MediaQuery.sizeOf(context).width,
                                  text: "حفظ",
                                  color: AppColors.primaryColor,
                                  onTap: () {
                                    if (formkey.currentState!.validate()) {
                                      ProfileCubit.get(context).updateUser(
                                          email: emailController.text,
                                          phoneNumber: phoneController.text,
                                          userName: userNameController.text);
                                    }
                                  },
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              );
            }),
      ),
    );
  }
}
