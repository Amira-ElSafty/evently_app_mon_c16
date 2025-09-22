import 'package:evently_mon_c16/home/tabs/home/widget/event_item.dart';
import 'package:evently_mon_c16/home/widgets/custom_text_form_field.dart';
import 'package:evently_mon_c16/utils/app_assets.dart';
import 'package:evently_mon_c16/utils/app_colors.dart';
import 'package:evently_mon_c16/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class FavoriteTab extends StatelessWidget {
  FavoriteTab({super.key});

  TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.04),
        child: Column(
          children: [
            CustomTextFormField(
              borderSideColor: AppColors.primaryLight,
              hintText: AppLocalizations.of(context)!.search_event,
              hintStyle: AppStyles.bold14Primary,
              controller: searchController,
              prefixIcon: Image.asset(AppAssets.iconSearch),
            ),
            Expanded(
                child: ListView.separated(
                    padding: EdgeInsets.only(top: height * 0.02),
                    itemBuilder: (context, index) {
                      return EventItem();
                    },
                    separatorBuilder: (context, index) {
                      return SizedBox(
                        height: height * 0.02,
                      );
                    },
                    itemCount: 20))
          ],
        ),
      ),
    );
  }
}
