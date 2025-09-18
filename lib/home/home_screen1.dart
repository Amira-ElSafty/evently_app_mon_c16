import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:evently_mon_c16/utils/app_colors.dart';
import 'package:flutter/material.dart';

class HomeScreen1 extends StatefulWidget {
  HomeScreen1({super.key});

  @override
  State<HomeScreen1> createState() => _HomeScreen1State();
}

class _HomeScreen1State extends State<HomeScreen1> {
  int selectedIndex = 0;

  final List<IconData> unselectedIcons = [
    Icons.home_outlined,
    Icons.map_outlined,
    Icons.favorite_border,
    Icons.info_outline,
  ];

  final List<IconData> selectedIcons = [
    Icons.home,
    Icons.map,
    Icons.favorite,
    Icons.info,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: AnimatedBottomNavigationBar(
        backgroundColor: Theme.of(context).primaryColor,
        activeColor: AppColors.whiteColor,
        inactiveColor: AppColors.whiteColor,
        icons: List.generate(
          selectedIcons.length,
          (index) => index == selectedIndex
              ? selectedIcons[index]
              : unselectedIcons[index],
        ),
        activeIndex: selectedIndex,
        gapLocation: GapLocation.center,
        notchSmoothness: NotchSmoothness.sharpEdge,
        onTap: (index) => setState(() => selectedIndex = index),
        //other params
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          //todo: navigate to add event screen
        },
        child: const Icon(
          Icons.add,
          color: AppColors.whiteColor,
          size: 30,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  BottomNavigationBarItem builtBottomNavBarItem(
      {required String selectedIconName,
      required int index,
      required String unSelectedItConName,
      required String label}) {
    return BottomNavigationBarItem(
        icon: ImageIcon(AssetImage(
            selectedIndex == index ? selectedIconName : unSelectedItConName)),
        label: label);
  }
}
/*
bottomNavigationBar: BottomAppBar(
        color: Theme.of(context).primaryColor,
        shape: CircularNotchedRectangle(),
        notchMargin: 8,
        child: BottomNavigationBar(
        backgroundColor: AppColors.transparentColor,
      elevation: 0,
          currentIndex: selectedIndex,
            onTap: (index){
            selectedIndex = index ;
            setState(() {

            });
            },
            items: [
            builtBottomNavBarItem(
              index: 0,
                selectedIconName: AppAssets.iconHomeSelected,
                unSelectedItConName: AppAssets.iconHome,
                label: AppLocalizations.of(context)!.home),
              builtBottomNavBarItem(
                  index: 1,
                  selectedIconName: AppAssets.iconMapSelected,
                  unSelectedItConName: AppAssets.iconMap,
                label: AppLocalizations.of(context)!.map),
              builtBottomNavBarItem(
                  index: 2,
                  selectedIconName: AppAssets.iconFavoriteSelected,
                  unSelectedItConName: AppAssets.iconFavorite,
                label: AppLocalizations.of(context)!.favorite),
              builtBottomNavBarItem(
                  index: 3,
                  selectedIconName: AppAssets.iconProfileSelected,
                  unSelectedItConName: AppAssets.iconProfile,
                label: AppLocalizations.of(context)!.profile),
            ]
        ),
      )
 */
