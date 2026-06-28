import 'package:firebase_database/firebase_database.dart';

import '../../../../../exports.dart';

class ReportController extends GetxController {
  late Stream<DatabaseEvent> dataStream;
  final DatabaseReference dbRef = FirebaseDatabase.instance.ref();
   String selectedFilter="Today";

  @override
  void onInit() {
    super.onInit();
    dataStream = dbRef.child("reports").onValue.asBroadcastStream();
  }
  List reportList = [
    "Total Calls",
    "Task Scheduled",
    "Done Tasks",
    "Missed Tasks",
    "On Trial",
    "Conversion",
  ];
  List counts = [0, 0, 0, 0, 0, 0];
  final dataMap = <String, double>{
    "Total Calls"   : 0,
    "Task Scheduled": 0,
    "Done Tasks"    : 0,
    "Missed Tasks"  : 0,
    "On Trial"      : 0,
    "Conversion"    : 0,
  };

  final colorList = [
    AppColors.blueColor.withOpacity(.4),
    Colors.red.withOpacity(.4),
    Colors.green.withOpacity(.4),
    Colors.blue.withOpacity(.4),
    Colors.yellow.withOpacity(.4),
    Colors.black45.withOpacity(.4),
  ];
}
