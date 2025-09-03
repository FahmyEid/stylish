import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:stylish/core/utils/app_text_style.dart';
import 'package:stylish/core/utils/spaceing.dart';
import 'package:stylish/features/onboarding/on_boarding_model.dart';

class PageItem extends StatelessWidget {
  const PageItem({
    super.key, required this.onBoardingModel,
  });
final OnBoardingModel onBoardingModel;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 300.h,
          width: 300.w,
          child: SvgPicture.asset(onBoardingModel.image),
        ),
       verticalSpace(15),
        Text(
          onBoardingModel.title,
          style: AppTextStyle.font24ExtraBold
        ),
       verticalSpace(10),
        Padding(
 padding: EdgeInsets.symmetric(horizontal: 17.w),
          child: Text(
            onBoardingModel.subTitle,
            textAlign: TextAlign.center,
            
                style: AppTextStyle.font14SemiBold  ),
        ),
      ],
    );
  }
}
