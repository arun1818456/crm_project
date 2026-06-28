import 'package:firebase_database/firebase_database.dart';
import '../../../../../exports.dart';

class TaskController extends GetxController {
  final DatabaseReference dbRef = FirebaseDatabase.instance.ref();
  late Stream<DatabaseEvent> dataStream;
  User? user = FirebaseAuth.instance.currentUser;
  int  barStatusData = 0;
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    dataStream = dbRef.child("data_list/${user?.uid}/data").onValue.asBroadcastStream();

  }
  barStatus(int value) {
    barStatusData = value;
    update();
  }
}
