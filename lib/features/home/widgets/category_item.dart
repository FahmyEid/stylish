import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/core/utils/app_text_style.dart';
import 'package:stylish/core/utils/spaceing.dart';
import 'package:stylish/features/home/categary_model.dart';

class CategaryItem extends StatelessWidget {
  const CategaryItem({super.key, required this.categaryModel});

  final CategaryModel categaryModel;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(radius: 28.r, child: Image.asset(categaryModel.image)),
        verticalSpace(4),
        Text(categaryModel.title, style: AppTextStyle.font12regularBlack),
      ],
    );
  }
}
