import 'package:firebase_database/firebase_database.dart';

import '../../../../../exports.dart';

class CallingScreenController extends GetxController {
  final DatabaseReference dbRef = FirebaseDatabase.instance.ref();
  late Stream<DatabaseEvent> dataStream;
  // User? user = FirebaseAuth.instance.currentUser;
  UserDataModel userData=UserDataModel();
  TextEditingController textEditingController = TextEditingController();
  TextEditingController noteController = TextEditingController();
  bool meetingValue = false;
  int barStatusData = 0;
  LeadsDetailsModel leadsDetailsModel = LeadsDetailsModel();
  bool a = false;
  @override
  void onInit() {
    super.onInit();
    dataStream = dbRef
        .child(
            "lead_response/${userData.uid}/${leadsDetailsModel.phoneNumber?.split(".")[0]}")
        .onValue
        .asBroadcastStream();
    getUserData();
  }
  getUserData(){
    LocalStorage storage = LocalStorage();
    userData = storage.getUserData()!;
  }
  changeMeetingValue(v) {
    meetingValue = v;
    update();
  }

  barStatus(int index) {
    barStatusData = index;
    update();
  }

  onTapShare() {}

  Future<void> onTapNote() async {
    if (noteController.text != "") {
      leadsDetailsModel.notes = noteController.text;
      await dbRef
          .child("data_list/${userData.uid}/data/${leadsDetailsModel.leadId}")
          .update({"notes": noteController.text.trim()})
          .then(
            (value) {},
          )
          .onError(
            (error, stackTrace) {
              Message().toast("$error", error: true);
            },
          );
      update();
    } else {
      Message().toast("Please Enter note");
    }
  }
}
