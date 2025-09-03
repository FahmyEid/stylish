import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/core/utils/app_assets.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/core/utils/app_text_style.dart';
import 'package:stylish/core/utils/spaceing.dart';
import 'package:stylish/features/login/custom_Material_buttom.dart';
import 'package:stylish/features/login/custom_text_form_field.dart';
import 'package:stylish/features/login/forget_password_view.dart';
import 'package:stylish/features/login/get_started_view.dart';
import 'package:stylish/features/login/sign_up_view.dart';
import 'package:stylish/features/login/social_icon_item.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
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
                child: Text("Welcome", style: AppTextStyle.font36ExtraBold),
              ),

              Align(
                alignment: AlignmentGeometry.centerLeft,
                child: Text("Back!", style: AppTextStyle.font36ExtraBold),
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
              Align(
                alignment: AlignmentGeometry.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ForgetPasswordView(),
                      ),
                    );
                  },
                  child: Text(
                    "Forgot Password?",
                    style: TextStyle(color: AppColors.primaryColor),
                  ),
                ),
              ),
              verticalSpace(52),
              CustomMaterialButtom(
                text: 'Login',
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => GetStartedView()),
                  );
                },
              ),
              verticalSpace(75),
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
                    "Create An Account",
                    style: AppTextStyle.font14SemiBoldLogin,
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => SignUpView()),
                      );
                    },
                    child: Text(
                      " Sign Up",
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
