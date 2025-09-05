// ignore: file_names
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/core/utils/app_text_style.dart';

class CustomMaterialButtom extends StatelessWidget {
  const CustomMaterialButtom({
    super.key, required this.text,  this.onTap,
  });
final String text;
final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      
      minWidth: double.infinity,
      height: 55.h,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4.r),
      ),
      onPressed:onTap,
      color: AppColors.primaryColor,
      child: Text(text, style: AppTextStyle.font20semiBold),
    );
  }
}
