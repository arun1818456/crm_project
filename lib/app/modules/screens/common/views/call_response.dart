import 'package:crm_project/app/modules/screens/common/controllers/call_response_controller.dart';
import 'package:flutter/cupertino.dart';

import '../../../../../exports.dart';
import '../../../../data/server/utilities_apis.dart';
import '../../../../values/list_values.dart';

class CallResponse extends StatefulWidget {
  const CallResponse({super.key});

  @override
  State<CallResponse> createState() => _CallResponseState();
}

class _CallResponseState extends State<CallResponse> {
  var controller = Get.put(CallResponseController());
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: CallResponseController(),
      builder: (controller) {
        return Scaffold(
          body: body(),
        );
      },
    );
  }

  void _openReminderBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // Allows full height adjustment
      builder: (BuildContext context) {
        return SizedBox(
          height: 400, // Set a fixed height
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                child: const Text(
                  'Select Reminder',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              const Divider(),
              Expanded(
                child: ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: reminders.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text(reminders[index]),
                      onTap: () {
                        if (reminders[index] == "Custom") {
                          Navigator.pop(context);
                          _openDatePicker(context, "date_time");
                        } else {
                          controller.onSelectedReminder(reminders[index]);
                          Navigator.pop(context);
                        }
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget body() {
    var calling = Get.put(CallingScreenController());
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          gap(height: 40),
          TextButton(
              onPressed: () {
                Get.back();
              },
              child: Text(
                "Preview",
                style: w_600.copyWith(fontSize: 18, color: AppColors.blueColor),
              )),
          const Divider(),
          Container(
              margin: const EdgeInsets.only(top: 20),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all()),
              child: Column(
                children: [
                  TextFormField(
                    controller: controller.textController,
                    textInputAction: TextInputAction.done,
                    maxLines: 4,
                    decoration: InputDecoration(
                        hintMaxLines: 2,
                        hintStyle: TextStyle(
                          fontFamily: "Proximanova",
                          color: AppColors.blackColor.withOpacity(0.4),
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          letterSpacing: .5,
                        ),
                        hintText:
                            "Write the last response to help with the next call..",
                        border: const OutlineInputBorder(
                            borderSide: BorderSide.none)),
                  ),
                  const Divider(
                    height: 0,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "  ${calling.leadsDetailsModel.name}",
                          style: w_600,
                        ),
                        GestureDetector(
                          onTap: () async {
                            blockCustomDialog(
                                data: calling.leadsDetailsModel,
                                userid:
                                    controller.callController.userData.uid!);
                          },
                          child: Container(
                            padding: const EdgeInsets.all(3),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                border:
                                    Border.all(color: AppColors.blackColor)),
                            child: Text(
                              " Block him/her ",
                              style:
                                  w_500.copyWith(color: AppColors.blackColor),
                            ),
                          ),
                        )
                      ],
                    ),
                  )
                ],
              )),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 20),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20), border: Border.all()),
            child: ListView.separated(
              padding: const EdgeInsets.only(top: 0),
              shrinkWrap: true,
              itemCount: 3,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () async {
                    keyBoardOff();
                    if (index == 0) {
                      openCalender();
                    } else if (index == 1) {
                      _openDatePicker(context, "time");
                    } else {
                      _openReminderBottomSheet(context);
                    }
                    // controller.onTapSelectedValue(data[index]);
                  },
                  child: rowWidget(
                      text: callResponseList[index]["text"],
                      icon: callResponseList[index]["icon"],
                      data: index == 0
                          ? controller.selectedDate != null
                              ? changeDate(controller.selectedDate.toString())
                              : ""
                          : index == 1
                              ? controller.selectedTime != ""
                                  ? convertToAmPm(controller.selectedTime)
                                  : ""
                              :controller.selectedReminder!=""? reminderShow(controller.selectedReminder):"" ),
                );
              },
              separatorBuilder: (context, index) {
                return const Divider(
                  height: 0,
                );
              },
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: CustomButton(
              topPadding: 30,
              width: Get.width / 3 + 20,
              onPressed: () {
                controller.onTapSaveButton();
              },
              borderColor: AppColors.blueColor,
              text: controller.isStage == true ? "Next" : "Save",
              color: AppColors.blueColor,
              textColor: AppColors.whiteColor,
            ),
          ),
        ],
      ),
    );
  }

  String convertToAmPm(String time24) {
    List<String> parts = time24.split(':');
    int hours = int.parse(parts[0]);
    String minutes = parts[1];
    String period = hours >= 12 ? 'PM' : 'AM';
    hours = hours % 12;
    hours = hours == 0 ? 12 : hours;
    String formattedHours = hours < 10 ? '0$hours' : '$hours';
    String formattedMinutes = int.parse(minutes) < 10 ? '0$minutes' : minutes;
    return '$formattedHours:$formattedMinutes $period';
  }

  changeTime(dateTimeString) {
    if (dateTimeString != "") {
      // Parse the string into a DateTime object
      DateTime dateTime = DateTime.parse(dateTimeString);

      // Extract hour and minute
      int hour = dateTime.hour;
      int minute = dateTime.minute;

      // Convert to 12-hour format
      String amPm = hour >= 12 ? 'PM' : 'AM';
      int formattedHour = hour % 12;
      formattedHour =
          formattedHour == 0 ? 12 : formattedHour; // Handle midnight and noon

      // Format the time string
      return "$formattedHour:${minute.toString().padLeft(2, '0')} $amPm";
    }
    return "";
  }

  void blockCustomDialog({
    required LeadsDetailsModel data,
    required String userid,
  }) {
    showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.blueColor,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
          actionsAlignment: MainAxisAlignment.spaceBetween,
          alignment: Alignment.center,
          actionsPadding: EdgeInsets.zero,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Alert",
                style: w_500.copyWith(
                  fontSize: 25,
                  color: AppColors.whiteColor.withOpacity(0.5),
                ),
              ),
            ],
          ),
          content: SizedBox(
            height: 150,
            child: Column(
              children: [
                Text(
                  "Are You sure want to Block this lead",
                  style: w_500.copyWith(
                    fontSize: 25,
                    color: AppColors.whiteColor,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(
                  height: 20,
                ),
                Divider(
                  height: 0,
                  color: AppColors.greyColor,
                ),
                Row(
                  children: [
                    Expanded(
                        child: Center(
                      child: TextButton(
                        child: Text('Yes',
                            style: w_700.copyWith(color: AppColors.whiteColor)),
                        onPressed: () async {
                          await createBlockLead(
                            uid: userid,
                            data: data,
                          );
                          Get.back();
                          Get.back();
                          Get.back();
                        },
                      ),
                    )),
                    Container(
                      height: 50,
                      width: 1,
                      color: AppColors.greyColor,
                    ),
                    Expanded(
                        child: Center(
                      child: TextButton(
                        child: Text('No',
                            style: w_700.copyWith(color: AppColors.whiteColor)),
                        onPressed: () {
                          Get.back();
                        },
                      ),
                    )),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }

  openCalender() async {
    var controller = Get.put(CallResponseController());
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: controller.selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 1000)),
    );
    if (picked != null && picked != controller.selectedDate) {
      controller.onSelectedDate(picked);
    }
  }

  Widget rowWidget({required String icon, required String text, String? data}) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Row(
        children: [
          Image.asset(
            icon,
            height: 36,
            width: 36,
          ),
          gap(width: 10),
          Text(
            text,
            style: w_600,
          ),
          const Spacer(),
          Text(data ?? ""),
        ],
      ),
    );
  }

  changeDate(dateTimeString) {
    if (dateTimeString != null) {
      DateTime dateTime = DateTime.parse(dateTimeString);
      String day = dateTime.day.toString().padLeft(2, '0');
      String month = dateTime.month.toString().padLeft(2, '0');
      String year = dateTime.year.toString();

      return "$day/$month/$year";
    }
    return "";
  }

  void _openDatePicker(BuildContext context, String type) {
    var controller = Get.put(CallResponseController());
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return SizedBox(
          height: 400,
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                child: Text(
                  type == "time" ? "Select a Time" : 'Select a Date/time',
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              Expanded(
                child: CupertinoDatePicker(
                  initialDateTime: DateTime.now(),
                  minimumYear: DateTime.now().year,
                  maximumYear: DateTime.now().year + 5,
                  mode: type == "time"
                      ? CupertinoDatePickerMode.time
                      : CupertinoDatePickerMode.dateAndTime,
                  onDateTimeChanged: (DateTime newDate) {
                    if (type == "time") {
                      controller.onSelectedTime("${newDate.hour}:${newDate.minute} ");
                    } else {
                      controller.onSelectedReminder(newDate.toString());
                    }
                  },
                ),
              ),
              CupertinoButton(
                child: const Text('Done'),
                onPressed: () {
                  DateTime newDate = controller.selectedDate ?? DateTime.now();
                  String time = controller.selectedTime;
                  if (type == "time" && controller.selectedTime != "") {
                    DateTime selectedDateTime = DateTime(
                        newDate.year,
                        newDate.month,
                        newDate.day,
                        int.parse(time.toString().split(":").first),
                        int.parse(time.toString().split(":").last));

                    // Check if the selected time is in the past
                    if (selectedDateTime.isBefore(DateTime.now())) {
                      // Show an error message or handle accordingly
                      Message().toast("Selected time cannot be in the past.",
                          alert: true);
                    } else {
                      controller.onSelectedTime(time);
                      Navigator.pop(context);
                    }
                  }else{
                    String  selectedReminder="";
                    if(controller.selectedReminder=="At task due time"||controller.selectedReminder=="30 minutes before"||controller.selectedReminder=="1 hour before"||controller.selectedReminder== "1 day before"||controller.selectedReminder=="1 week before"){
                      selectedReminder=DateTime.now().toString();
                    }else{
                      selectedReminder=controller.selectedReminder;
                    }
                    DateTime dateReminder= DateTime.parse(selectedReminder);
                    DateTime selectedDateTime = DateTime(
                        dateReminder.year,
                        dateReminder.month,
                        dateReminder.day,
                        dateReminder.hour,
                        dateReminder.minute);
                    if(selectedDateTime.isBefore(DateTime.now())) {
                      Message().toast("Selected time cannot be in the past.", alert: true);
                    }else{
                      controller.onSelectedReminder(controller.selectedReminder);
                      Navigator.pop(context);
                    }
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }

  reminderShow(String selectedReminder) {

    String value="";
    if(selectedReminder=="At task due time"||selectedReminder=="30 minutes before"||selectedReminder=="1 hour before"||selectedReminder== "1 day before"||selectedReminder=="1 week before"){
      value=selectedReminder;
    }else{
      DateTime newDate=DateTime.parse(selectedReminder);
      String time = convertToAmPm("${newDate.hour}:${newDate.minute}");
      value="${newDate.day}/${newDate.month}/${newDate.year}  $time";
    }
    return value;
  }
}
