import 'package:evently_mon_c16/firebase_utils.dart';
import 'package:evently_mon_c16/home/add_event/widget/date_or_time_widget.dart';
import 'package:evently_mon_c16/home/tabs/home/widget/event_tab_item.dart';
import 'package:evently_mon_c16/home/widgets/custom_elevated_button.dart';
import 'package:evently_mon_c16/home/widgets/custom_text_form_field.dart';
import 'package:evently_mon_c16/model/event.dart';
import 'package:evently_mon_c16/utils/app_assets.dart';
import 'package:evently_mon_c16/utils/app_colors.dart';
import 'package:evently_mon_c16/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:intl/intl.dart';

class AddEvent extends StatefulWidget {
  AddEvent({super.key});

  @override
  State<AddEvent> createState() => _AddEventState();
}

class _AddEventState extends State<AddEvent> {
  int selectedIndex = 0;

  String selectedEventImage = '';
  String selectedEventName = '';
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  var formKey = GlobalKey<FormState>();
  DateTime? selectedDate;

  String formatDate = '';
  TimeOfDay? selectedTime;

  String formatTime = '';

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    List<String> eventsNameList = [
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
    List<String> eventImagesList = [
      AppAssets.sportImage,
      AppAssets.birthdayImage,
      AppAssets.meetingImage,
      AppAssets.gamingImage,
      AppAssets.workshopImage,
      AppAssets.bookClubImage,
      AppAssets.exhibitionImage,
      AppAssets.holidayImage,
      AppAssets.eatingImage,
    ];
    selectedEventImage = eventImagesList[selectedIndex]; //todo: selected image
    selectedEventName = eventsNameList[selectedIndex]; // todo: selected event

    // Map<String,String> eventMapList = {
    //   AppLocalizations.of(context)!.sport : AppAssets.sportImage,
    //   AppLocalizations.of(context)!.birthday : AppAssets.birthdayImage,
    //   AppLocalizations.of(context)!.meeting : AppAssets.meetingImage,
    //   AppLocalizations.of(context)!.gaming : AppAssets.gamingImage,
    //   AppLocalizations.of(context)!.workshop : AppAssets.workshopImage,
    //   AppLocalizations.of(context)!.book_club : AppAssets.bookClubImage,
    //   AppLocalizations.of(context)!.exhibition : AppAssets.exhibitionImage,
    //   AppLocalizations.of(context)!.holiday : AppAssets.holidayImage,
    //   AppLocalizations.of(context)!.eating : AppAssets.eatingImage,
    // };
    // eventMapList[selectedEventName]

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.transparentColor,
        title: Text(
          AppLocalizations.of(context)!.create_event,
          style: AppStyles.medium20Primary,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.04),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(selectedEventImage),
                ),
                // Container(
                //   clipBehavior: Clip.antiAlias,
                //   decoration: BoxDecoration(
                //     borderRadius: BorderRadius.circular(16),
                //   ),
                //   child: Image.asset(AppAssets.birthdayImage),
                // ),
                SizedBox(
                  height: height * 0.09,
                  child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () {
                            selectedIndex = index;
                            setState(() {});
                          },
                          child: EventTabItem(
                              selectedBgColor: AppColors.primaryLight,
                              selectedTextStyle:
                                  Theme.of(context).textTheme.titleMedium!,
                              unselectedTextStyle: AppStyles.bold16Primary,
                              borderColor: AppColors.primaryLight,
                              eventName: eventsNameList[index],
                              isSelected: selectedIndex == index),
                        );
                      },
                      separatorBuilder: (context, index) {
                        return SizedBox(
                          width: width * 0.02,
                        );
                      },
                      itemCount: eventsNameList.length),
                ),
                Text(
                  AppLocalizations.of(context)!.title,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                SizedBox(
                  height: height * 0.01,
                ),
                CustomTextFormField(
                  controller: titleController,
                  prefixIcon: Image.asset(
                    AppAssets.iconEdit,
                    color: Theme.of(context).indicatorColor,
                  ),
                  hintText: AppLocalizations.of(context)!.event_title,
                  hintStyle: Theme.of(context).textTheme.bodyLarge,
                  borderSideColor: Theme.of(context).splashColor,
                  validator: (text) {
                    if (text == null || text.trim().isEmpty) {
                      return 'Please enter title';
                    }
                    return null;
                  },
                ),
                SizedBox(
                  height: height * 0.02,
                ),
                Text(
                  AppLocalizations.of(context)!.description,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                SizedBox(
                  height: height * 0.01,
                ),
                CustomTextFormField(
                  controller: descriptionController,
                  hintText: AppLocalizations.of(context)!.event_description,
                  hintStyle: Theme.of(context).textTheme.bodyLarge,
                  borderSideColor: Theme.of(context).splashColor,
                  maxLines: 4,
                  validator: (text) {
                    if (text == null || text.trim().isEmpty) {
                      return 'Please enter description';
                    }
                    return null;
                  },
                ),
                SizedBox(
                  height: height * 0.01,
                ),
                DateOrTimeWidget(
                  iconName: AppAssets.iconDate,
                  eventDateOrTime: AppLocalizations.of(context)!.event_date,
                  chooseDateOrTime: selectedDate == null
                      ? AppLocalizations.of(context)!.choose_date
                      : formatDate,
                  // '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}'
                  onChooseEventOrDate: chooseDate,
                ),
                DateOrTimeWidget(
                  iconName: AppAssets.iconTime,
                  eventDateOrTime: AppLocalizations.of(context)!.event_time,
                  chooseDateOrTime: selectedTime == null
                      ? AppLocalizations.of(context)!.choose_time
                      : formatTime,
                  onChooseEventOrDate: chooseTime,
                ),
                SizedBox(
                  height: height * 0.01,
                ),
                Text(
                  AppLocalizations.of(context)!.location,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                SizedBox(
                  height: height * 0.01,
                ),
                CustomElevatedButton(
                  onPressed: () {
                    //todo: choose location
                  },
                  backgroundColor: AppColors.transparentColor,
                  borderColor: AppColors.primaryLight,
                  hasIcon: true,
                  childIconWidget: Row(
                    children: [
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: width * 0.04),
                        padding: EdgeInsets.symmetric(
                            horizontal: width * 0.04, vertical: height * 0.02),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: AppColors.primaryLight),
                        child: Image.asset(
                          AppAssets.iconLocation,
                          color: Theme.of(context).dividerColor,
                        ),
                      ),
                      Text(
                        AppLocalizations.of(context)!.choose_event_location,
                        style: AppStyles.medium16Primary,
                      ),
                      const Spacer(),
                      Padding(
                        padding: EdgeInsetsDirectional.only(end: width * 0.02),
                        child: const Icon(
                          Icons.arrow_forward_ios_outlined,
                          color: AppColors.primaryLight,
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(
                  height: height * 0.02,
                ),
                CustomElevatedButton(
                  onPressed: addEvent,
                  text: AppLocalizations.of(context)!.add_event,
                ),
                SizedBox(
                  height: height * 0.04,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void chooseDate() async {
    var chooseDate = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime.now(),
        lastDate: DateTime.now().add(const Duration(days: 365)));
    selectedDate = chooseDate;
    if (selectedDate != null) {
      formatDate = DateFormat('dd/MM/yyyy').format(selectedDate!);
    }
    setState(() {});
  }

  void chooseTime() async {
    var chooseTime =
        await showTimePicker(context: context, initialTime: TimeOfDay.now());
    selectedTime = chooseTime;
    if (selectedTime != null) {
      formatTime = selectedTime!.format(context);
    }
    setState(() {});
  }

  void addEvent() {
    if (formKey.currentState?.validate() == true) {
      //todo: add event in fireStore
      Event event = Event(
          title: titleController.text,
          description: descriptionController.text,
          eventImage: selectedEventImage,
          eventName: selectedEventName,
          eventDateTime: selectedDate!,
          eventTime: formatTime);
      FirebaseUtils.addEventToFireStore(event).timeout(
        Duration(seconds: 1),
        onTimeout: () {
          //todo: alert dialog - toast - snack bar
          print('Event added successfully.');
          Navigator.pop(context);
        },
      );
    }
  }
}
