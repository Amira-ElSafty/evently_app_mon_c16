import 'package:evently_mon_c16/utils/app_assets.dart';
import 'package:evently_mon_c16/utils/app_colors.dart';
import 'package:evently_mon_c16/utils/app_styles.dart';
import 'package:flutter/material.dart';

class EventItem extends StatelessWidget {
  const EventItem({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      height: height * 0.25,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          image: const DecorationImage(
              fit: BoxFit.fill, image: AssetImage(AppAssets.birthdayImage)),
          border: Border.all(color: AppColors.primaryLight, width: 2)),
      child: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: width * 0.02, vertical: height * 0.01),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: width * 0.02),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Theme.of(context).dividerColor),
              child: Column(
                children: [
                  Text(
                    '22',
                    style: AppStyles.bold20Primary,
                  ),
                  Text(
                    'Nov',
                    style: AppStyles.bold14Primary,
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(
                  horizontal: width * 0.02, vertical: height * 0.01),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Theme.of(context).dividerColor),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'This is a Birthday Party',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ),
                  Image.asset(
                    AppAssets.iconFavorite,
                    color: AppColors.primaryLight,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
