import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/core/utils/app_assets.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/core/utils/app_text_style.dart';
import 'package:stylish/core/utils/spaceing.dart';
import 'package:stylish/features/wish_list.dart/wish_list.dart';
import 'package:stylish/features/home/widgets/category_list_view.dart';
import 'package:stylish/features/home/widgets/custom_app_bar.dart';
import 'package:stylish/features/home/widgets/custom_banner.dart';
import 'package:stylish/features/home/widgets/custom_row.dart';
import 'package:stylish/features/home/widgets/custom_search_bar.dart';
import 'package:stylish/features/home/widgets/discound_item.dart';
import 'package:stylish/features/home/widgets/item_list_view.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}
 final PageController controller = PageController();
 int current = 0;
class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: CustomAppBar(actionIcon: Image.asset(AppAssets.person),),
              ),
              verticalSpace(24),
              CustomSearchBar(),
              verticalSpace(16.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: CustomRow(text: "All Featured"),
              ),
              verticalSpace(24.h),
              CategaryListView(),
              verticalSpace(24.h),
              SizedBox(
                height: 189.h,
                child: PageView.builder(
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.only(left: 17.w),
                      child: CustomBanner(),
                    );
                  },
                  itemCount: 3,
                  onPageChanged: (index) {
                    setState(() {
                      current = index;
                    });
                  },
                  controller: controller,

                  scrollDirection: Axis.horizontal,
                ),
              ),
              verticalSpace(12),
              DotsIndicator(
                dotsCount: 3,
                position: current.toDouble(),
                onTap: (position) {
                  controller.animateToPage(
                    position.toInt(),
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },

                decorator: DotsDecorator(
                  color: AppColors.grayLightTextColor,
                  activeColor: AppColors.customPink,
                ),
              ),
              verticalSpace(16),
              DiscoundItem(
                color: AppColors.customblue,
                icon: Icons.alarm,
                title: "Deal of the Day",
                subtitle: "22h 55m 20s remaining ",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => WishListView()),
                  );
                },
              ),
              verticalSpace(16),

              ItemListView(),
              verticalSpace(16),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w),
                  width: double.infinity,
                  height: 84.h,
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                  child: Row(
                    children: [
                      Image.asset(AppAssets.specialOffers),
                      horizontalSpace(24),
                      SizedBox(
                        width: 171.w,
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Text(
                                  "Special Offers",
                                  style: AppTextStyle.font16mediumBlack,
                                ),
                                horizontalSpace(8),
                                Container(
                                  width: 20.w,
                                  height: 20.h,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: AppColors.grayLightTextColor,
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "😱",
                                      style: TextStyle(fontSize: 10.5.sp),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              "We make sure you get the offer you need at best prices",
                              style: AppTextStyle.font12LigthBlack,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              verticalSpace(16),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: SizedBox(
                  height: 172.h,
                  width: double.infinity,
                  child: Image.asset(AppAssets.flatAndHeel, fit: BoxFit.cover),
                ),
              ),
              verticalSpace(16),
              DiscoundItem(
                color: AppColors.customPink,
                icon: Icons.calendar_month_outlined,
                title: "Trending Products",
                subtitle: "Last Date 29/02/22",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => WishListView()),
                  );
                },
              ),
              verticalSpace(16),
              ItemListView(),
              verticalSpace(16),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.sp),
                child: Container(
                  height: 270,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 200.h,
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(8.r),
                            topRight: Radius.circular(8.r),
                          ),
                        ),
                        child: Image.asset(AppAssets.hotSummer),
                      ),
                      verticalSpace(8),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12.w),
                        child: Text(
                          "New Arrivals ",
                          style: AppTextStyle.font20medium,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12.w),
                        child: Row(
                          children: [
                            Text(
                              "Summer’ 25 Collections",
                              style: AppTextStyle.font16Regular,
                            ),
                            Spacer(),
                            Container(
                              height: 28.h,
                              width: 89.w,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4.r),
                                color: AppColors.customPink,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "View all",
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
                ),
              ),
              verticalSpace(16),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Container(
                  height: 374.h,
                  width: double.infinity,
                  color: AppColors.whiteColor,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      verticalSpace(8),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Text(
                          "Sponserd",
                          style: AppTextStyle.font20medium,
                        ),
                      ),
                      verticalSpace(12),
                      Container(
                        height: 292.h,
                        width: double.infinity,
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Image.asset(AppAssets.sponserd),
                      ),
                      verticalSpace(12),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "up to 50% Off",
                              style: AppTextStyle.font16Bold,
                            ),
                            Icon(Icons.arrow_forward, size: 20),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              verticalSpace(16),
            ],
          ),
        ),
      )
  ;
  }
}