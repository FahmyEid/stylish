// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.hint,
    required this.prefixIcon,
    this.suffixIcon,
    this.keyboardType, this.isObscureText,
  });
  final String hint;
  final String prefixIcon;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final bool? isObscureText;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: keyboardType,
      obscureText: isObscureText??false,
      decoration: InputDecoration(
        prefixIcon: Padding(
          padding: EdgeInsets.only(top: 16.h, bottom: 16.h, left: 15.w),
          child: SvgPicture.asset(prefixIcon, height: 24.h, width: 24.w),
        ),
        
        suffixIcon: suffixIcon,
        prefixIconConstraints: BoxConstraints(minWidth: 5.w),
        hintText: hint,
        filled: true,
        fillColor: Color(0xffF3F3F3),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10.r)),
      ),
    );
  }
}
