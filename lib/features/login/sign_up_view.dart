import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/core/utils/app_assets.dart';
import 'package:stylish/core/utils/app_text_style.dart';
import 'package:stylish/core/utils/spaceing.dart';
import 'package:stylish/features/login/custom_Material_buttom.dart';
import 'package:stylish/features/login/custom_text_form_field.dart';
import 'package:stylish/features/login/get_started_view.dart';
import 'package:stylish/features/login/login_view.dart';
import 'package:stylish/features/login/social_icon_item.dart';

class SignUpView extends StatefulWidget {
  const SignUpView({super.key});

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  bool isObscureText = true;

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
                child: Text("Create an ", style: AppTextStyle.font36ExtraBold),
              ),

              Align(
                alignment: AlignmentGeometry.centerLeft,
                child: Text("account", style: AppTextStyle.font36ExtraBold),
              ),
              verticalSpace(36),
              CustomTextFormField(
                hint: 'Username or Email',
                prefixIcon: AppAssets.personIcon,
                keyboardType: TextInputType.emailAddress,
              ),
              verticalSpace(31),
              CustomTextFormField(
                hint: 'Password',
                prefixIcon: AppAssets.passwordIcon,
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      isObscureText = !isObscureText;
                    });
                  },
                  icon: isObscureText
                      ? Icon(Icons.visibility_outlined)
                      : Icon(Icons.visibility_off_outlined),
                ),
                isObscureText: isObscureText,
                keyboardType: TextInputType.visiblePassword,
              ),
              verticalSpace(31),
              CustomTextFormField(
                hint: 'Confirm Password',
                prefixIcon: AppAssets.passwordIcon,
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      isObscureText = !isObscureText;
                    });
                  },
                  icon: isObscureText
                      ? Icon(Icons.visibility_outlined)
                      : Icon(Icons.visibility_off_outlined),
                ),
                isObscureText: isObscureText,
                keyboardType: TextInputType.visiblePassword,
              ),
              verticalSpace(19),
              Row(
                children: [
                  Text("By clicking the", style: AppTextStyle.font12regular),
                  Text(" Register", style: AppTextStyle.font12regularPrimary),
                  Text(
                    " button, you agree ",
                    style: AppTextStyle.font12regular,
                  ),
                ],
              ),
              Align(
                alignment: AlignmentGeometry.bottomLeft,
                child: Text(
                  "to the public offer",
                  style: AppTextStyle.font12regular,
                ),
              ),
              verticalSpace(38),
              CustomMaterialButtom(
                text: "Create Account",
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => GetStartedView()),
                  );
                },
              ),
              verticalSpace(40),
              Text("- OR Continue with -", style: AppTextStyle.font12medium),
              verticalSpace(20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SocialIconItem(image: AppAssets.googleLogo),
                  horizontalSpace(10),
                  SocialIconItem(image: AppAssets.appleLogo),
                  horizontalSpace(10),
                  SocialIconItem(image: AppAssets.facebookLogo),
                ],
              ),
              verticalSpace(29),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "I Already Have an Account",
                    style: AppTextStyle.font14SemiBoldLogin,
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => LoginView()),
                      );
                    },
                    child: Text(
                      " Login",
                      style: AppTextStyle.font14semiBoldprimary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
