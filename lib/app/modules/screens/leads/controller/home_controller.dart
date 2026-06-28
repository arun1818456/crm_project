import 'package:firebase_database/firebase_database.dart';

import '../../../../../exports.dart';

class HomeController extends GetxController {
  final DatabaseReference dbRef = FirebaseDatabase.instance.ref();
  late Stream<DatabaseEvent> dataStream;
  late Stream<DatabaseEvent> notificationStream;
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  User? user = FirebaseAuth.instance.currentUser;
  bool imageLoading=false;
  String searchQuery = '';
  int uniqueCount = 0;
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    dataStream = dbRef.child("data_list/${user?.uid}/data").onValue.asBroadcastStream();
    notificationStream = dbRef
        .child("notifications/${user?.uid}/data")
        .onValue
        .asBroadcastStream();
  }

  // n-Button Functions



  getUniquePhoneNumberCount(List<Map<String, dynamic>> leadsList) {
    // Use a Set to store unique phone numbers
    Set<String> uniquePhoneNumbers = {};

    // Iterate over the leads list and add phone numbers to the Set
    for (var lead in leadsList) {
      String phone = lead['phone_number']?.toString().toLowerCase() ?? '';
      if (phone.isNotEmpty) {
        uniquePhoneNumbers.add(phone); // Set automatically handles uniqueness
      }
    }

    // Return the size of the uniquePhoneNumbers Set
    uniqueCount = uniquePhoneNumbers.length;
    // update();
  }
}
