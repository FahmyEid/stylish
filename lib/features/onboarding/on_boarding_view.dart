import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/core/utils/app_assets.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/core/utils/app_text_style.dart';
import 'package:stylish/core/utils/spaceing.dart';
import 'package:stylish/features/login/login_View.dart';
import 'package:stylish/features/onboarding/on_boarding_model.dart';
import 'package:stylish/features/onboarding/on_page_item.dart';

// ignore: must_be_immutable
class OnBoardingView extends StatefulWidget {
  const OnBoardingView({super.key});

  @override
  State<OnBoardingView> createState() => _OnBoardingViewState();
}

class _OnBoardingViewState extends State<OnBoardingView> {
  int current = 0;

  final PageController controller = PageController();

  final List<OnBoardingModel> onBoardingModel = [
    OnBoardingModel(
      image: AppAssets.onboarding1,
      title: "Choose Products",
    ),
    OnBoardingModel(
      image: AppAssets.onboarding2,
      title: "Make Payment",
    ),
    OnBoardingModel(
      image: AppAssets.onboarding3,
      title: "Get Your Order",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 17.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text(
                        "${current + 1}",
                        style: AppTextStyle.font18SemiBold
                      ),
                      Text(
                        "/${onBoardingModel.length}",
                        style: AppTextStyle.font18SemiBoldGray
                      ),
                    ],
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => LoginView()),
                        (Route<dynamic> route) => false,
                      );
                    },
                    child: Text(
                      "Skip",
                      style: AppTextStyle.font18SemiBold
                    ),
                  ),
                ],
              ),
            ),
         verticalSpace(110),
            Expanded(
              child: PageView.builder(
                onPageChanged: (index) {
                  setState(() {
                    current = index;
                  });
                },
                controller: controller,
                itemCount: onBoardingModel.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return PageItem(onBoardingModel: onBoardingModel[index]);
                },
              ),
            ),

            verticalSpace(160),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 17.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      if (current != 0) {
                       controller.previousPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      }
                    },
                    child: Text(
                      "Prev",
                      style: current == 0 ? TextStyle(
                       color:  Colors.transparent 
                      ):AppTextStyle.font18SemiBoldGrayLight,
                    ),
                  ),
                  DotsIndicator(
                    dotsCount: onBoardingModel.length,
                    position: current.toDouble(),
                    onTap: (position) {
                      controller.animateToPage(
                        position.toInt(),
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    },

                    decorator: DotsDecorator(
                      size: const Size.square(9.0),
                      activeColor:AppColors.dotsIndicatorColor,
                      activeSize: Size(40.0, 8.0),
                      activeShape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      setState(() {
                        current == 2
                            ? Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => LoginView(),
                                ),
                                (Route<dynamic> route) => false,
                              )
                            : controller.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      });
                    },
                    child: Text(
                      current == 2 ? "Get Started" : "Next",
                      style:AppTextStyle.font18SemiBoldPrimary,
                    ),
                  ),
                ],
              ),
            ),
           verticalSpace(24),
          ],
        ),
      ),
    );
  }
}
