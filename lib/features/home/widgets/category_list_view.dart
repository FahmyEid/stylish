import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/core/utils/app_assets.dart';
import 'package:stylish/core/utils/spaceing.dart';
import 'package:stylish/features/home/categary_model.dart';
import 'package:stylish/features/home/widgets/category_item.dart';

class CategaryListView extends StatelessWidget {
   CategaryListView({
    super.key,

  });

  final List<CategaryModel> categaryModel = [
    CategaryModel(title: "Beauty", image: AppAssets.beauty),
    CategaryModel(title: "Fashion", image: AppAssets.fashion),
    CategaryModel(title: "Kids", image: AppAssets.kids),
    CategaryModel(title: "Mens", image: AppAssets.mens),
    CategaryModel(title: "Womens", image: AppAssets.womens),
     CategaryModel(title: "Kids", image: AppAssets.kids),
    CategaryModel(title: "Mens", image: AppAssets.mens),
    CategaryModel(title: "Womens", image: AppAssets.womens),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 75.h,
      child: ListView.separated(
        padding: EdgeInsets.only(left: 16.w),
        physics: BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemCount: categaryModel.length,
        itemBuilder: (context, index) {
          return CategaryItem(categaryModel: categaryModel[index]);
        },
        separatorBuilder: (context, index) {
          return horizontalSpace(16);
        },
      ),
    );
  }
}

