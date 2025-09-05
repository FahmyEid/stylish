import 'package:flutter/material.dart';
import 'package:stylish/core/utils/app_colors.dart';
import 'package:stylish/core/utils/spaceing.dart';
import 'package:stylish/features/wish_list.dart/wish_list.dart';
import 'package:stylish/features/home/widgets/home_page.dart';
import 'package:stylish/features/search/search_view.dart';
import 'package:stylish/features/setting/setting_view.dart';
import 'package:stylish/features/cart/cart_view.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int currentNavigation = 0;
  Color cart = AppColors.blackColor;
  Color backgroundFloatingActionButton = AppColors.whiteColor;
  List<Widget> pages = [
    HomePage(),
    WishListView(),
    CartView(),
    SearchView(),
    SettingView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            currentNavigation = 2;
            cart = AppColors.whiteColor;
            backgroundFloatingActionButton = AppColors.customPink;
          });
        },
        shape: CircleBorder(),
        backgroundColor: currentNavigation == 2
            ? AppColors.customPink
            : AppColors.whiteColor,
        child: Icon(
          Icons.shopping_cart_outlined,
          color: currentNavigation == 2
              ? AppColors.whiteColor
              : AppColors.blackColor,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentNavigation,
        onTap: (index) {
          setState(() {
            currentNavigation = index;
            cart = AppColors.blackColor;
            backgroundFloatingActionButton = AppColors.whiteColor;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: "Wishlist",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.import_contacts, color: Colors.transparent),
            label: "",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            label: "Setting",
          ),
        ],
        selectedItemColor: AppColors.customPink,
        unselectedItemColor: AppColors.blackColor,
        showUnselectedLabels: true,
      ),
      body: pages[currentNavigation],
    );
  }
}
