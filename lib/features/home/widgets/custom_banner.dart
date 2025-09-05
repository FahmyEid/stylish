import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/core/utils/app_assets.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/core/utils/app_text_style.dart';
import 'package:stylish/core/utils/spaceing.dart';

class CustomBanner extends StatelessWidget {
  const CustomBanner({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
          ),
          height: 189.h,
          width: 343.w,
          child: Image.asset(AppAssets.banar, fit: BoxFit.cover),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 14.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              verticalSpace(40),
              Text("50-40% OFF", style: AppTextStyle.font20BoldWhite),
              verticalSpace(8),
              Text(
                "Now in (product)",
                style: AppTextStyle.font12regularWhite,
              ),
              verticalSpace(4),
              Text("All colours", style: AppTextStyle.font12regularWhite),
              verticalSpace(12),
              Container(
                height: 32.h,
                width: 100.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6.r),
                  border: Border.all(color: AppColors.whiteColor),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Shop Now",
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
            ],
          ),
        ),
      ],
    );
  }
}

