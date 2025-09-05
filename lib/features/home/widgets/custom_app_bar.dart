import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/core/utils/app_assets.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key, required this.actionIcon});

  void _showFilterDrawer(BuildContext context) {
    Scaffold.of(context).openDrawer();
  }
final Widget actionIcon;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        InkWell(
          onTap: () => _showFilterDrawer(context),
          child: Image.asset(AppAssets.leading),
        ),
        SizedBox(
          height: 31.h,
          width: 111.w,
          child: Image.asset(AppAssets.logo),
        ),
        CircleAvatar(child: actionIcon),
      ],
    );
  }
}
