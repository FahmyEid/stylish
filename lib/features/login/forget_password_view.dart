import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/core/utils/app_assets.dart';
import 'package:stylish/core/utils/app_text_style.dart';
import 'package:stylish/core/utils/spaceing.dart';
import 'package:stylish/features/login/custom_Material_buttom.dart';
import 'package:stylish/features/login/custom_text_form_field.dart';
import 'package:stylish/features/login/get_started_view.dart';

class ForgetPasswordView extends StatefulWidget {
  const ForgetPasswordView({super.key});

  @override
  State<ForgetPasswordView> createState() => _ForgetPasswordViewState();
}

class _ForgetPasswordViewState extends State<ForgetPasswordView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 29.w),
        child: SingleChildScrollView(
          child: Column(
            children: [
              verticalSpace(63),
              Align(
                alignment: AlignmentGeometry.centerLeft,
                child: Text("Forgot", style: AppTextStyle.font36ExtraBold),
              ),

              Align(
                alignment: AlignmentGeometry.centerLeft,
                child: Text("Password?", style: AppTextStyle.font36ExtraBold),
              ),
              verticalSpace(36),
              CustomTextFormField(
                hint: 'Enter your email address',
                prefixIcon: AppAssets.emailIcon,
                keyboardType: TextInputType.emailAddress,
              ),

              verticalSpace(26),
              Row(
                children: [
                  Text("*", style: AppTextStyle.font12regularPrimary),
                  Text(
                    " We will send you a message to set or reset ",
                    style: AppTextStyle.font12regular,
                  ),
                ],
              ),
              Align(
                alignment: AlignmentGeometry.bottomLeft,
                child: Text(
                  "your new password",
                  style: AppTextStyle.font12regular,
                ),
              ),
              verticalSpace(36),
              CustomMaterialButtom(
                text: "Submit",
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => GetStartedView()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
