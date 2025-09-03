import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/core/utils/app_assets.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/core/utils/app_text_style.dart';
import 'package:stylish/core/utils/spaceing.dart';
import 'package:stylish/features/home/categary_model.dart';
import 'package:stylish/features/home/category_item.dart';

class HomeView extends StatelessWidget {
  HomeView({super.key});
  final List<CategaryModel> categaryModel = [
    CategaryModel(title: "Beauty", image: AppAssets.beauty),
    CategaryModel(title: "Fashion", image: AppAssets.fashion),
    CategaryModel(title: "Kids", image: AppAssets.kids),
    CategaryModel(title: "Mens", image: AppAssets.mens),
    CategaryModel(title: "Womens", image: AppAssets.womens),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {},
          icon: Image.asset(AppAssets.leading),
        ),
        centerTitle: true,
        title: SizedBox(
          height: 31.h,
          width: 111.w,
          child: Image.asset(AppAssets.logo),
        ),
        elevation: 0,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 12.w),
            child: CircleAvatar(child: Image.asset(AppAssets.person)),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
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
          ),
          verticalSpace(16.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Row(
              children: [
                Text("All Featured", style: AppTextStyle.font18SemiBold),

                Card(
                  child: Row(children: [Text("data"), Icon(Icons.swap_vert)]),
                ),
              ],
            ),
          ),
          verticalSpace(16.h),
          SizedBox(
            height: 71.h,
            child: ListView.separated(
              padding: EdgeInsets.only(left: 16.w),
              scrollDirection: Axis.horizontal,
              itemCount: categaryModel.length,
              itemBuilder: (context, index) {
                return CategaryItem(categaryModel: categaryModel[index]);
              },
              separatorBuilder: (context, index) {
                return horizontalSpace(16);
              },
            ),
          ),
          Stack(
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
          ),
          DotsIndicator(
            dotsCount: 3,
            position: 1,
            decorator: DotsDecorator(
              color: AppColors.grayLightTextColor,
              activeColor: AppColors.primaryColor,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Container(
              height: 60,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
                color: AppColors.customblue,
              ),
              child: Row(children: [Column(children: [])]),
            ),
          ),
        ],
      ),
    );
  }
}
