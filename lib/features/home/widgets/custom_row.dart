import 'package:flutter/material.dart';
import 'package:stylish/core/utils/app_text_style.dart';
import 'package:stylish/core/utils/spaceing.dart';
import 'package:stylish/features/home/widgets/custom_container.dart';

class CustomRow extends StatelessWidget {
  const CustomRow({super.key, required this.text});
final String text;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(text, style: AppTextStyle.font18SemiBold),
        Spacer(flex: 1),
        Row(
          children: [
            CustomContainer(text: 'Sort', icon: Icons.swap_vert),
            horizontalSpace(12),
            CustomContainer(text: 'Filter', icon: Icons.filter_alt_outlined),
          ],
        ),
      ],
    );
  }
}
