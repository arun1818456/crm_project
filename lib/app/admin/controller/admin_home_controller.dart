import 'package:firebase_database/firebase_database.dart';
import '../../../exports.dart';

class AdminHomeController extends GetxController {
  final DatabaseReference dbRef = FirebaseDatabase.instance.ref();
  User? user = FirebaseAuth.instance.currentUser;
  late Stream<DatabaseEvent> notificationStream;
  @override
  void onInit() {
    super.onInit();
    notificationStream = dbRef.child("notifications/${user?.uid}/data").onValue.asBroadcastStream();

  }
}

