import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/component_in_general.dart';
class PaymentMethodWidget extends StatefulWidget {
  @override
  _PaymentMethodWidgetState createState() => _PaymentMethodWidgetState();
}
class _PaymentMethodWidgetState extends State<PaymentMethodWidget> {
  int _selectedMethod = 0;

  final List<Map<String, dynamic>> _paymentMethods = [
    {
      'title': 'Credit Card',
      'icon': 'assets/images/Credit Card.svg',
    },
    {
      'title': 'My Wallet',
      'icon': 'assets/images/my wallet.svg',
    },
    {
      'title': 'Master Card',
      'icon': 'assets/images/Master Card.svg',
    },
    {
      'title': 'Paypal',
      'icon': 'assets/images/Paypal.svg',
    },
    {
      'title': 'Cash On Deliver',
      'icon': 'assets/images/cash on deliver.svg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           Text("طريقة الدفع",
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium!
                  .apply(
                fontSizeFactor: 1.sp,
                color: AppColors.blackColor,
              ).copyWith(fontWeight: FontWeight.bold,fontSize: 20)
          ),
          SizedBox(height: 20),
          ListView.builder(
            shrinkWrap: true, // Prevents ListView from taking infinite height
            itemCount: _paymentMethods.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedMethod = index; // Update selected method
                  });
                },
                child: PaymentMethodItem(
                  isSelected: _selectedMethod == index,
                  title: _paymentMethods[index]['title'],
                  iconPath: _paymentMethods[index]['icon'],
                  onChanged: () {
                    setState(() {
                      _selectedMethod = index; // Update selected method
                    });
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class PaymentMethodItem extends StatelessWidget {
  final bool isSelected;
  final String title;
  final String iconPath;
  final VoidCallback onChanged;

  const PaymentMethodItem({
    required this.isSelected,
    required this.title,
    required this.iconPath,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [

        Container(height: 44.h,width: 44.w,
            padding: EdgeInsets.all(13.w),
            child: SvgPicture.asset(
              iconPath,
              height: 30,
              width: 30,
            ),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                color: AppColors.colorF7F7F9)),SizedBox(width: 20.w,),
        Text(title,
            style: Theme.of(context)
                .textTheme
                .labelLarge!
                .apply(
              fontSizeFactor: 1.sp,
              color: AppColors.blackColor,
            )),Spacer()
        ,Radio(
          focusColor:AppColors.colorB16668,
          hoverColor:AppColors.colorB16668,
          value: isSelected,
          groupValue: true,
          onChanged: (value) {
            onChanged(); // Calls the function to select the radio button
          },
          activeColor: AppColors.colorB16668, // Your preferred color
        ),
      ],
    );
  }
}
