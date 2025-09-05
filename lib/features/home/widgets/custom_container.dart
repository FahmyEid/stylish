import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/core/utils/app_text_style.dart';
import 'package:stylish/core/utils/spaceing.dart';

class CustomContainer extends StatelessWidget {
  const CustomContainer({
    super.key, required this.text, required this.icon,
  });
final String text;
final IconData icon;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 24.h,
      width: 67.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6.r),
        color: AppColors.whiteColor,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(text,style: AppTextStyle.font12regularBlack,),
          horizontalSpace(4),
          Icon(icon, size: 16.sp),
        ],
      ),
    );
  }
}

