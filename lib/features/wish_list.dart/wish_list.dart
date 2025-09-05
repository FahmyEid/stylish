import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/core/utils/spaceing.dart';
import 'package:stylish/features/home/widgets/custom_app_bar.dart';
import 'package:stylish/features/home/widgets/custom_row.dart';
import 'package:stylish/features/home/widgets/custom_search_bar.dart';
import 'package:stylish/features/wish_list.dart/item_grid_view.dart';
import 'package:stylish/features/wish_list.dart/product_details.dart';

class WishListView extends StatelessWidget {
  const WishListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: CustomAppBar(
                  actionIcon: IconButton(
                    onPressed: () {
                     
                      // Navigator.push(
                      //   context,
                      //   MaterialPageRoute(
                      //     builder: (context) => ProductDetails(productModel: ,),
                      //   ),
                      // );
                    },
                    icon: Icon(Icons.shopping_cart_outlined),
                  ),
                ),
              ),
              verticalSpace(24),
              CustomSearchBar(),
              verticalSpace(16.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: CustomRow(text: '52,082+ Iteams '),
              ),
              verticalSpace(24.h),
              ItemGridView(),
            ],
          ),
        ),
      ),
    );
  }
}
