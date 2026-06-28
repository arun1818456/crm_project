

import 'package:crm_project/app/data/server/reports_apis.dart';
import 'package:firebase_database/firebase_database.dart';

checkingCount({
  bool totalCalls=false,
  bool taskScheduled=false,
  bool doneTask=false,
  bool missedTask=false,
  bool conversion=false,
  bool onTrial=false,
}) async {
  DateTime dateTime = DateTime.now();
  String dateId = "${dateTime.year}-${dateTime.month.toString().padLeft(2, '0')}-${dateTime.day.toString().padLeft(2, '0')}";
  // String dateId = "2024-11-18";
  final dbRef = FirebaseDatabase.instance.ref();
  var responseSnapshot = await dbRef
      .child("reports/$dateId")
      .once();

  if (responseSnapshot.snapshot.value != null) {
    var responseData =responseSnapshot.snapshot.value as Map<dynamic, dynamic>;
    Map sendingData={
      "total_calls":totalCalls?responseData["total_calls"]+1:responseData["total_calls"],
      "on_trial":onTrial?responseData["on_trial"]+1:responseData["on_trial"],
      "missed_task":missedTask?responseData["missed_task"]+1:responseData["missed_task"],
      "task_scheduled":taskScheduled?responseData["task_scheduled"]+1:responseData["task_scheduled"],
      "done_task":doneTask?responseData["done_task"]+1:responseData["done_task"],
      "conversion":conversion?responseData["conversion"]+1:responseData["conversion"],
    };
    editReportData(sendingData: sendingData, dateId: dateId);
  }else{
    createReport(dateId: dateId, type: "total_calls", );
  }
}