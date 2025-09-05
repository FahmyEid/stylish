import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/core/utils/app_text_style.dart';
import 'package:stylish/core/utils/spaceing.dart';
import 'package:stylish/cubit/post_cubit.dart';
import 'package:stylish/cubit/post_state.dart';
import 'package:stylish/features/wish_list.dart/product_details.dart';

class ItemGridView extends StatefulWidget {
  const ItemGridView({super.key});

  @override
  State<ItemGridView> createState() => _ItemGridViewState();
}

class _ItemGridViewState extends State<ItemGridView> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PostCubit, PostState>(
      builder: (context, state) {
        if (state is SucsessPostStatae) {
          return GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12.w,
              mainAxisSpacing: 12.h,
              childAspectRatio: 170 / 241,
            ),
            itemCount: state.products.length,
            itemBuilder: (context, index) {
              

              return InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          ProductDetails(                image: state.products[index]["thumbnail"],
                title: state.products[index]["title"],
                subTitle: state.products[index]["description"],
                price: state.products[index]["price"],
              ),
                    ),
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        clipBehavior: Clip.antiAlias,
                        height: 124.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                        child: Image.network(
                          state.products[index]["thumbnail"],
                          fit: BoxFit.cover,
                        ),
                      ),
                      verticalSpace(8),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        child: Text(
                          state.products[index]["title"],
                          style: AppTextStyle.font12mediumBlack,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      verticalSpace(4),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        child: Text(
                          state.products[index]["description"],
                          style: AppTextStyle.font10regularBlack,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      verticalSpace(4),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        child: Text(
                          "\$${state.products[index]["price"]}",
                          style: AppTextStyle.font12mediumBlack,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        } else if (state is LoadingPostStatae) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is ErrorPostStatae) {
          return Center(child: Text(state.error));
        } else {
          return verticalSpace(0);
        }
      },
    );
  }
}
