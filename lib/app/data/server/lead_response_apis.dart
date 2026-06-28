import 'package:firebase_database/firebase_database.dart';

import '../../../exports.dart';

createNewResponseData({
  required String initResponse,
  required String note,
  required String title,
  required String type,
  required String leadPhn,
  required bool isFollowUpDone,
  String? followUpDate,
  String? followUpTime,
  bool? stageStart,
  String? reminder,
}) async {
  var phnId = leadPhn.toString().split(".")[0];
  UserDataModel? user = LocalStorage().getUserData();
  DatabaseReference dbRef = FirebaseDatabase.instance.ref();
  Map<String, dynamic> sendingData = {
    "init_response": initResponse,
    "note": note,
    "title": title,
    "type": type,
    "follow_up_date": followUpDate??"",
    "follow_up_time": followUpTime??"",
    "reminder": reminder,
    "is_follow_done": isFollowUpDone,
    "is_stage_start": stageStart ?? false,
    "create_at": DateTime.now().toIso8601String(),
  };
  if (user?.uid != null) {
    await dbRef
        .child("lead_response/${user?.uid}/$phnId/")
        .push()
        .set(sendingData)
        .then(
          (value) {},
        )
        .onError(
      (error, stackTrace) {
        Message().toast("Error:-$error", error: true);
      },
    );
  } else {
    Message().toast(
        "Some Error on adding Response Please Take restart the Application to Smooth running",
        error: true);
  }
}

upDateLeadResponse({
  required String leadId,
  required String phoneId,
}) {
  UserDataModel? user = LocalStorage().getUserData();
  DatabaseReference dbRef = FirebaseDatabase.instance.ref();
  dbRef
      .child("lead_response/${user?.uid}/$phoneId/$leadId/")
      .update({"is_follow_done": true});
}
