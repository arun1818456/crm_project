import 'package:crm_project/app/data/server/utilities_apis.dart';
import 'package:crm_project/app/data/utils/checking_report_count.dart';
import 'package:crm_project/app/modules/screens/common/controllers/call_response_controller.dart';
import 'package:crm_project/exports.dart';

import '../../../../data/server/lead_response_apis.dart';
import 'add_call_data_controller.dart';

class StagingController extends GetxController {
  String selectedValue = "";

  onTapSelectedValue(value) {
    selectedValue = value;
    update();
  }

  onTapDoneValue() async {
    var data = Get.put(CallResponseController());
    var callRes = Get.put(AddCallDataController());
    var callController = Get.put(CallingScreenController());
    if (selectedValue != "") {
      await createNewResponseData(
          initResponse: callRes.selectedValue,
          note: data.textController.text.trim(),
          title: selectedValue,
          type: "other",
          followUpDate: data.selectedDate.toString(),
          followUpTime: data.selectedTime,
          isFollowUpDone: false,
          leadPhn: data.callController.leadsDetailsModel.phoneNumber!,
          reminder: data.selectedReminder);

      ///calling details Data
      if (callRes.selectedValue == "Didn't pick up") {
        callController.leadsDetailsModel.callMissed =
            (callController.leadsDetailsModel.callMissed! + 1);
      } else {
        callController.leadsDetailsModel.talkingCalls = (callController.leadsDetailsModel.talkingCalls! + 1);
        callController.leadsDetailsModel.trial = true;
      }
      ///Report Data
      if (callRes.selectedValue == "Got a Callback" ||
          callRes.selectedValue == "Got a meeting") {
        checkingCount(taskScheduled: true);
      }

///////////////////////

      callController.update();
      editLeadData(
          callController.userData.uid!,
          callController.leadsDetailsModel.leadId!,
          callController.leadsDetailsModel);

      // Tgo clear the data
      callRes.selectedValue = "";
      data.textController.clear();
      selectedValue = "";
      data.selectedReminder = "";
      data.selectedDate = null;
      data.selectedTime = "";
      data.update();
      callRes.update();
      //   Navigate all data
      Get.back();
      Get.back();
      Get.back();
    } else {
      Message().toast("Please select Stage Your Sale Process", alert: true);
    }
  }
}
