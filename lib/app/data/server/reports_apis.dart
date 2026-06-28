

import 'package:firebase_database/firebase_database.dart';

createReport({
  required String dateId,
  required String type,
}) async {
  DatabaseReference dbRef = FirebaseDatabase.instance.ref();
  final sendingData = {
    "total_calls":type=="total_calls"?1: 0,
    "task_scheduled": type=="task_scheduled"?1: 0,
    "done_task":  type=="done_task"?1: 0,
    "missed_task":  type=="missed_task"?1: 0,
    "on_trial": type=="on_trial"?1: 0,
    "conversion": type=="conversion"?1: 0,
  };
  await dbRef.child("reports/$dateId").set(sendingData);
}

editReportData({
  required Map sendingData,
  required String dateId,
}) async {
  DatabaseReference dbRef = FirebaseDatabase.instance.ref();
  await dbRef.child("reports/$dateId").set(sendingData);
}
