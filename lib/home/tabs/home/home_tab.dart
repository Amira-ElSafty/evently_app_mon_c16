import 'package:evently_mon_c16/home/tabs/home/widget/event_item.dart';
import 'package:evently_mon_c16/home/tabs/home/widget/event_tab_item.dart';
import 'package:evently_mon_c16/utils/app_assets.dart';
import 'package:evently_mon_c16/utils/app_colors.dart';
import 'package:evently_mon_c16/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class HomeTab extends StatefulWidget {
  HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    List<String> eventsNameList = [
      AppLocalizations.of(context)!.all,
      AppLocalizations.of(context)!.sport,
      AppLocalizations.of(context)!.birthday,
      AppLocalizations.of(context)!.meeting,
      AppLocalizations.of(context)!.gaming,
      AppLocalizations.of(context)!.workshop,
      AppLocalizations.of(context)!.book_club,
      AppLocalizations.of(context)!.exhibition,
      AppLocalizations.of(context)!.holiday,
      AppLocalizations.of(context)!.eating,
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        title: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppLocalizations.of(context)!.welcome_back,
                  style: AppStyles.regular14White,
                ),
                Text(
                  'Route Academy',
                  style: AppStyles.bold24White,
                ),
              ],
            ),
            const Spacer(),
            Image.asset(AppAssets.iconTheme),
            Container(
              padding: EdgeInsets.symmetric(
                  horizontal: width * 0.02, vertical: height * 0.01),
              margin: EdgeInsetsDirectional.only(start: width * 0.02),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: AppColors.whiteColor,
              ),
              child: Text(
                'EN',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Container(
            height: height * 0.17,
            padding: EdgeInsets.symmetric(
                horizontal: width * 0.04, vertical: height * 0.02),
            decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30)),
                color: Theme.of(context).primaryColor),
            child: Column(
              children: [
                Row(
                  children: [
                    Image.asset(AppAssets.iconMap),
                    SizedBox(
                      width: width * 0.02,
                    ),
                    Text(
                      'Cairo , Egypt',
                      style: AppStyles.medium14White,
                    )
                  ],
                ),
                DefaultTabController(
                    length: eventsNameList.length,
                    child: TabBar(
                        isScrollable: true,
                        labelPadding: EdgeInsets.zero,
                        tabAlignment: TabAlignment.start,
                        indicatorColor: AppColors.transparentColor,
                        dividerColor: AppColors.transparentColor,
                        onTap: (index) {
                          selectedIndex = index;
                          setState(() {});
                        },
                        tabs: eventsNameList
                            .map(
                              (eventName) => EventTabItem(
                                  selectedBgColor: Theme.of(context).focusColor,
                                  borderColor: Theme.of(context).focusColor,
                                  selectedTextStyle: Theme.of(context)
                                      .textTheme
                                      .headlineMedium!,
                                  unselectedTextStyle: AppStyles.medium16White,
                                  eventName: eventName,
                                  isSelected: selectedIndex ==
                                      eventsNameList.indexOf(eventName)),
                            )
                            .toList()))
              ],
            ),
          ),
          Expanded(
              child: ListView.separated(
                  padding: EdgeInsets.only(top: height * 0.02),
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: width * 0.04),
                      child: EventItem(),
                    );
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(
                      height: height * 0.02,
                    );
                  },
                  itemCount: 20))
        ],
      ),
    );
  }
}
