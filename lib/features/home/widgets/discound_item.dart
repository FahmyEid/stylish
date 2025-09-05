// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/core/utils/app_text_style.dart';
import 'package:stylish/core/utils/spaceing.dart';

// ignore: must_be_immutable
class DiscoundItem extends StatelessWidget {
   DiscoundItem({
    super.key,
    required this.color,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap
  });
final Color color;
final IconData icon;
final String title;
final String subtitle;
void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Container(
        height: 60,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          color:color,
        ),
        padding: EdgeInsets.only(left: 8.w, right: 12.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  title,
                  style: AppTextStyle.font16medium,
                ),
                Row(
                  children: [
                    Icon(
                     icon,
                      color: AppColors.whiteColor,
                      size: 16.sp,
                    ),
                    horizontalSpace(4),
                    Text(
                      subtitle,
                      style: AppTextStyle.font12regularWhite,
                    ),
                  ],
                ),
              ],
            ),
            InkWell(
              onTap: onTap,
              child: Container(
                height: 28.h,
                width: 89.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4.r),
                  border: Border.all(color: AppColors.whiteColor),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "View all",
                      style: AppTextStyle.font12SemiBoldWhite,
                    ),
                    Icon(
                      Icons.arrow_forward,
                      color: AppColors.whiteColor,
                      size: 16.sp,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
