import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/core/utils/app_assets.dart';
import 'package:stylish/core/utils/app_text_style.dart';
import 'package:stylish/core/utils/spaceing.dart';
import 'package:stylish/features/home/home_view.dart';
import 'package:stylish/features/login/custom_Material_buttom.dart';

class GetStartedView extends StatelessWidget {
  const GetStartedView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox.expand(
            child: Image.asset(AppAssets.getStarted, fit: BoxFit.cover),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 55.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Spacer(flex: 1),
                Text(
                  "You want Authentic, here you go!",
                  maxLines: 5,
                  textAlign: TextAlign.center,
                  style: AppTextStyle.font34SemiBold,
                ),
                verticalSpace(14),
                Text(
                  "Find it here, buy it now!",
                  style: AppTextStyle.font14Regular,
                ),
                verticalSpace(44),
                CustomMaterialButtom(
                  text: "Get Started",
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => HomeView()),
                    );
                  },
                ),
                verticalSpace(34),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
