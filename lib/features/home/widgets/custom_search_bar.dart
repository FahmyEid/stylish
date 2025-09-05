import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/core/utils/app_text_style.dart';

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: TextField(
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(6.r),
          ),
          prefixIcon: Icon(Icons.search, color: AppColors.searchHome),
          hintText: "Search any Product..",
          hintStyle: AppTextStyle.font14RegularSearchHOme,
          filled: true,
          fillColor: AppColors.whiteColor,
          suffixIcon: Icon(
            Icons.mic_none_outlined,
            color: AppColors.searchHome,
          ),
        ),
      ),
    );
  }
}
