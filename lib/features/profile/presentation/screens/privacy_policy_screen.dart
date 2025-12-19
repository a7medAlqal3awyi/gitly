import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/component_in_general.dart';
class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
      leading: SizedBox(),
        title: "سياسة الخصوصية",
        context: context,
      ),body: Padding(
        padding:  EdgeInsets.all(18.0.w),
        child: ListView(children: [

          Text("نظرة عامة", style: Theme.of(context)
            .textTheme
            .labelLarge!
            .apply(
          fontSizeFactor: 1.sp,
          color: AppColors.blackColor,
        )),
          Text(
            'شكرًا على تخصيص جزء من وقتك لقراءة سياسة الخصوصية\n الخاصة بمتجر جيفتلي. توضح هذه الصفحة أنواع المعلومات \nالتي قد نحتاجها منك من أجل تقديم الخدمة المناسبة لك \nوكيف يتم استخدام المعلومات، وكيف يمكنك التواصل معنا\n بشأن أي شيء. نحترم خصوصيتك احترامًا كاملًا ونعمل جاهدين \nعلى الحفاظ على بياناتك آمنة وسرية طوال الوقت\n.يرجى العلم أنه عند الإشارة إلى “أنت” أو “المستخدم” أو إستخدام\n الضمير المخاطب يكون الكلام مخصص لك. أما عند الإشارة إلى\n “نحن” أو “الشركة” أو “الموقع” أو “المتجر” فإنه يقصد به السلة\n بعد قراءة هذه الصفحة إذا كان لديك أي استفسار لا تتردد في \nالتواصل معنا بشأن أي شيء، يمكنك الإفصاح عن مخاوفك\n في أي وقت\n.المعلومات التي نجمعها منك\n يتم جمع المعلومات منك أثناء تسجيل الدخول للموقع أو من\n خلال الاتصال بنا بشكل مباشر. من ضمن المعلومات التي\n نقوم بجمعها منك: الاسم و عنوان البريد الإلكتروني و كلمة\n المرور، وذلك من خلال التسجيل بشكل مباشر في نموذج \nالتسجيل في الموقع. أو من خلال الحصول على بياناتك عند\n تسجيل الدخول عن طريق وسائل التواصل الاجتماعي مثل الفيسبوك \nوتويتر وغيرها من القنوات التي نستخدمها\n لتساعدك على تسجيل الدخول في موقعنا. كذلك قد يطلب \nمنك معلومات حول البطاقة الائتمانية الخاصة بك من أجل\n الدفع مباشرة للمتجر\n لن ينشر السلة أو يبيع أو يؤجر معلوماتك الشخصية إلى أطراف \n ثالثة لأغراض التسويق الخاصة بهم. سيستخدم المتجر ',

            style: Theme.of(context)
                .textTheme
                .headlineLarge!
                .apply(
              fontSizeFactor: 1.sp,
              color: AppColors.blackColor,
            )
        ),
          SizedBox(height: 30.h,),
          Row(
            children: [
              Text("هل توافق علي سياسة خصوصية التطبيق", style: Theme.of(context)
                  .textTheme
                  .labelLarge!
                  .apply(
                fontSizeFactor: 1.sp,
                color: AppColors.blackColor,
              )),     Spacer()  ,   SizedBox(
                width: 20.w,
                height: 20.h,
                child: Checkbox(
                    activeColor: AppColors.blackColor,
                    splashRadius: 0,
                    value: true,
                    tristate: false,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                    side: BorderSide(
                        color: AppColors.greyColor,
                        width: 1,
                        style: BorderStyle.solid,
                        strokeAlign: BorderSide.strokeAlignInside
                    ),
                    onChanged: (value) {
                    }

// activeColor:
                ),
              ),

            ],
          ),

          SizedBox(height: 30.h,),


            ],),
      ),
    );
  }
}
