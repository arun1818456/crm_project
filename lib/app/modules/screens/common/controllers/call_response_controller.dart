import 'package:crm_project/app/data/server/lead_response_apis.dart';
import 'package:crm_project/app/data/server/utilities_apis.dart';
import 'package:crm_project/app/data/utils/checking_report_count.dart';
import 'package:crm_project/app/modules/screens/common/controllers/add_call_data_controller.dart';
import 'package:crm_project/exports.dart';

class CallResponseController extends GetxController {
  TextEditingController textController = TextEditingController();
  var callController = Get.put(CallingScreenController());
  DateTime? selectedDate;
  String selectedTime = '';
  String selectedReminder = "";
  bool isStage = false;
  onSelectedDate(DateTime value) {
    selectedDate = value;
    update();
  }

  onSelectedTime(String value) {
    selectedTime = value;
    update();
  }

  onSelectedReminder(String value) {
    selectedReminder = value;
    update();
  }

  onTapSaveButton() async {
    keyBoardOff();
    var controller = Get.put(AddCallDataController());
    var callRes = controller.selectedValue;
    if (callRes == "Got a Callback" || callRes == "Got a meeting") {
      if (textController.text == "") {
        Message().toast("Please Enter Response", alert: true);
      } else if (selectedDate == null) {
        Message().toast("Please Select follow up date ", alert: true);
      } else if (selectedTime == "") {
        Message().toast("Please Select follow up Time ", alert: true);
      } else if (selectedReminder == "") {
        Message().toast("Please Select Reminder", alert: true);
      } else {
        DateTime newDate = selectedDate ?? DateTime.now();
        DateTime selectedDateTime = DateTime(
            newDate.year,
            newDate.month,
            newDate.day,
            int.parse(selectedTime.toString().split(":").first),
            int.parse(selectedTime.toString().split(":").last));
         bool nav=false;
        if(selectedReminder=="At task due time"||selectedReminder=="30 minutes before"||selectedReminder=="1 hour before"||selectedReminder== "1 day before"||selectedReminder=="1 week before"){
           nav=true;
         }else{
          DateTime dateReminder= DateTime.parse(selectedReminder);
          if(dateReminder.isAfter(selectedDateTime)){
            Message().toast("Selected Reminder cannot be After Then selected DateTime", alert: true);
             nav=false;
          }else if(dateReminder.isBefore(selectedDateTime)){
            Message().toast("Selected Reminder cannot be in the past.", alert: true);
            nav=false;
          }else{
            nav=true;
          }
        }

        if (selectedDateTime.isBefore(DateTime.now())) {
          Message().toast("Selected time cannot be in the past.", alert: true);
        } else if(nav==true) {
          if (isStage == false) {
            checkingCount(taskScheduled: true);
            createNewResponseData(
                initResponse: callRes,
                note: textController.text.trim(),
                title: callRes,
                type: "other",
                isFollowUpDone: false,
                stageStart: true,
                followUpDate: selectedDate.toString(),
                followUpTime: selectedTime,
                reminder: selectedReminder,
                leadPhn: callController.leadsDetailsModel.phoneNumber!);
            callController.leadsDetailsModel.talkingCalls =
                (callController.leadsDetailsModel.talkingCalls! + 1);
            editLeadData(
                callController.userData.uid!,
                callController.leadsDetailsModel.leadId!,
                callController.leadsDetailsModel);
            callController.update();
            Get.back();
            Get.back();
          } else {
            Get.toNamed(AppRoutes.staging);
          }
        }
      }
    }

    //don't pick call and not result
    else if (callRes == "Didn't pick up" || callRes == "No result") {
      if (textController.text == "") {
        Message().toast("Please Enter Response", alert: true);
      } else if (selectedDate != null ||
          selectedTime != "" ||
          selectedReminder != "" ||
          isStage == true) {
        if (selectedDate == null) {
          Message().toast("Please Select follow up date ", alert: true);
        } else if (selectedTime == "") {
          Message().toast("Please Select follow up Time ", alert: true);
        } else if (selectedReminder == "") {
          Message().toast("Please Select Reminder", alert: true);
        } else {
          DateTime newDate = selectedDate ?? DateTime.now();
          DateTime selectedDateTime = DateTime(
              newDate.year,
              newDate.month,
              newDate.day,
              int.parse(selectedTime.toString().split(":").first),
              int.parse(selectedTime.toString().split(":").last));
          if (selectedDateTime.isBefore(DateTime.now())) {
            Message()
                .toast("Selected time cannot be in the past.", alert: true);
          } else {
            if (isStage == true) {
              Get.toNamed(AppRoutes.staging);
            } else {
              await createNewResponseData(
                  initResponse: callRes,
                  note: textController.text.trim(),
                  title: callRes,
                  type: "other",
                  followUpDate: selectedDate.toString(),
                  followUpTime: selectedTime,
                  isFollowUpDone: true,
                  leadPhn: callController.leadsDetailsModel.phoneNumber!,
                  reminder: selectedReminder);
              if (callRes == "Didn't pick up") {
                callController.leadsDetailsModel.callMissed =
                    (callController.leadsDetailsModel.callMissed! + 1);
              } else {
                callController.leadsDetailsModel.talkingCalls =
                    (callController.leadsDetailsModel.talkingCalls! + 1);
              }
              callController.update();
              editLeadData(
                  callController.userData.uid!,
                  callController.leadsDetailsModel.leadId!,
                  callController.leadsDetailsModel);
              //   Navigate all data
              Get.back();
              Get.back();
            }
          }
        }
      } else if (textController.text.trim() != "" && isStage == false) {
        showCustomDialog(callRes);
      }
    }
  }

  void showCustomDialog(callRes) {
    showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.blueColor,
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 15),
          actionsAlignment: MainAxisAlignment.spaceBetween,
          content: Text(
            'Do you really want to skip the follow-up with this client?',
            style: w_500.copyWith(color: AppColors.whiteColor, fontSize: 22),
            textAlign: TextAlign.center,
          ),
          actions: [
            TextButton(
              child: Text('Yes',
                  style: w_700.copyWith(color: AppColors.whiteColor)),
              onPressed: () {
                createNewResponseData(
                    type: "other",
                    initResponse: callRes,
                    note: textController.text.trim(),
                    title: callRes,
                    followUpDate: "",
                    followUpTime: "",
                    isFollowUpDone: true,
                    leadPhn: callController.leadsDetailsModel.phoneNumber!,
                    reminder: selectedReminder);
                if (callRes == "Didn't pick up") {
                  callController.leadsDetailsModel.callMissed =
                      (callController.leadsDetailsModel.callMissed! + 1);
                } else {
                  callController.leadsDetailsModel.talkingCalls =
                      (callController.leadsDetailsModel.talkingCalls! + 1);
                }
                callController.update();
                editLeadData(
                    callController.userData.uid!,
                    callController.leadsDetailsModel.leadId!,
                    callController.leadsDetailsModel);
                Get.back();
                Get.back();
                Get.back();
              },
            ),
            TextButton(
              child: Text('No',
                  style: w_700.copyWith(color: AppColors.whiteColor)),
              onPressed: () {
                Get.back();
              },
            ),
          ],
        );
      },
    );
  }
}
