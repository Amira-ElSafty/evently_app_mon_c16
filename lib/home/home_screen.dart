import 'package:evently_mon_c16/home/tabs/favorite/favorite_tab.dart';
import 'package:evently_mon_c16/home/tabs/home/home_tab.dart';
import 'package:evently_mon_c16/home/tabs/map/map_tab.dart';
import 'package:evently_mon_c16/home/tabs/profile/profile_tab.dart';
import 'package:evently_mon_c16/utils/app_assets.dart';
import 'package:evently_mon_c16/utils/app_colors.dart';
import 'package:evently_mon_c16/utils/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  List<Widget> tabsList = [HomeTab(), MapTab(), FavoriteTab(), ProfileTab()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
          currentIndex: selectedIndex,
          onTap: (index) {
            selectedIndex = index;
            setState(() {});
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
          ]),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          //todo: navigate to add event screen
          Navigator.of(context).pushNamed(AppRoutes.addEventRouteName);
        },
        child: const Icon(
          Icons.add,
          color: AppColors.whiteColor,
          size: 30,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      body: tabsList[selectedIndex],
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
