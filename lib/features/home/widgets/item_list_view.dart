import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/core/utils/app_text_style.dart';
import 'package:stylish/core/utils/spaceing.dart';
import 'package:stylish/cubit/post_cubit.dart';
import 'package:stylish/cubit/post_state.dart';

class ItemListView extends StatefulWidget {
  const ItemListView({super.key});

  @override
  State<ItemListView> createState() => _ItemListViewState();
}

class _ItemListViewState extends State<ItemListView> {
    @override
      void initState() {
    context.read<PostCubit>().upLoadPost();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PostCubit, PostState>(
      builder: (context, state) {
        if (state is SucsessPostStatae) {
          return SizedBox(
            height: 241.h,
            child: ListView.separated(
              padding: EdgeInsets.only(left: 16.w),
              physics: BouncingScrollPhysics(),
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return Container(
                  height: 241.h,
                  width: 170.w,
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
                        width: 170.w,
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
                        ),
                      ),
                      verticalSpace(4),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        child: Text(
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          state.products[index]["description"],
                          style: AppTextStyle.font10regularBlack,
                        ),
                      ),
                      verticalSpace(4),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        child: Text(
                          "${state.products[index]["price"]}",
                          style: AppTextStyle.font12mediumBlack,
                        ),
                      ),
                    ],
                  ),
                );
              },
              separatorBuilder: (context, index) {
                return horizontalSpace(12);
              },
              itemCount: state.products.length,
            ),
          );
        }
         if (state is LoadingPostStatae) {
                return         Center(child: CircularProgressIndicator());}
                      
                      if (state is ErrorPostStatae) {
                      return   Center(child: Text(state.error));}
        return verticalSpace(0);
      }
      
    );
  }
}
