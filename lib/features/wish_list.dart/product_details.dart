import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/core/utils/spaceing.dart';
import 'package:stylish/cubit/add_to_cart_cubit.dart';
import 'package:stylish/features/home/widgets/product_modell.dart';
import 'package:stylish/features/login/custom_Material_buttom.dart';

class ProductDetails extends StatelessWidget {
   ProductDetails({super.key, required this.image, required this.title, required this.subTitle, required this.price, });
  
  final String image;
  final String title;
  final String subTitle;
  final double price;
  ProductModel get productModel => ProductModel(
    image: image,
    title: title,
    subTitle: subTitle,
    price: price,
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("ProductDetails")),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              clipBehavior: Clip.antiAlias,

              height: 241.h,
              width: 171.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Image.network(productModel.image, fit: BoxFit.cover),
            ),
            Text(productModel.title),
            Text(productModel.subTitle),
            Text("${productModel.price}"),
            Spacer(flex: 1),
            CustomMaterialButtom(
              onTap: () {
                context.read<AddToCartCubit>().addItem(productModel);
              },
              text: 'Add To Cart',
            ),
            verticalSpace(20)
          ],
        ),
      ),
    );
  }
}
