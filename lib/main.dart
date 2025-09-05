import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stylish/cubit/add_to_cart_cubit.dart';
import 'package:stylish/cubit/post_cubit.dart';
import 'package:stylish/features/onboarding/on_boarding_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MultiBlocProvider(
        providers: [
       BlocProvider<PostCubit>(
              create: (BuildContext context) => PostCubit(),
            ),
            BlocProvider<AddToCartCubit>(
              create: (BuildContext context) => AddToCartCubit(),
            ),
        ],
        
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          home: OnBoardingView(),
        ),
      ),
    );
  }
}
