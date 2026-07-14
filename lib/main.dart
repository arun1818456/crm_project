import 'package:firebase_database/firebase_database.dart';
import 'app/data/server/notification_services.dart';
import 'exports.dart';

GetStorage localStorage = GetStorage();
NotificationService notificationService = NotificationService();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  handleInitialFireBaseBackendData();
  initApp();
}

initApp() async {
  await GetStorage.init();
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandle);
  SystemChannels.textInput.invokeMethod('TextInput.hide');
  notificationService.requestNotificationPermission();
  // notificationService.initInfo();
  runApp(const MyApp());
}

Future<void> _firebaseMessagingBackgroundHandle(RemoteMessage message)async {
  // await Firebase.initializeApp();

}
Future<void> handleInitialFireBaseBackendData() async {
  final user = FirebaseAuth.instance.currentUser;
  DatabaseReference dbRef = FirebaseDatabase.instance.ref();

  try {
    if (user != null) {
      final userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();
      if (userDoc.exists) {
        if (userDoc["subscription_mode"] == true) {
          DateTime expiryDate =
              DateTime.parse(userDoc["subscription_last_day"]);
          DateTime now = DateTime.now();
          if (userDoc["user_type"] == "team_admin" ||
              userDoc["user_type"] == "my_self") {
            if (expiryDate.isBefore(now)) {
              FirebaseFirestore.instance
                  .collection('users')
                  .doc(user.uid)
                  .update({"subscription_mode": false});
            } else {
              // Calculate the difference in days
              Duration difference = expiryDate.difference(now);
              if (difference.inDays <= 3) {
                final sendingData = {
                  "message_type": "plan_expire",
                  "title": "Subscription Expiration Warning",
                  "description":
                      "Your subscription plan will expire in just ${difference.inDays} days. Please take a moment to renew your plan to ensure uninterrupted access to all features and benefits",
                  "read": false,
                  "lead_Id": "",
                  "meeting_time": "",
                  "plan_expire": "",
                  "create_at": DateTime.now().toString()
                };
                await dbRef
                    .child("notifications/${user.uid}/data/")
                    .push()
                    .set(sendingData);
              }
            }
          } else if (userDoc["user_type"] == "team_member") {
            if (expiryDate.isBefore(now)) {
              FirebaseFirestore.instance
                  .collection('users')
                  .doc(user.uid)
                  .update({"subscription_mode": false});
            }
          }
        }
      }
    }
  } catch (e) {
    print("Error fetching subscription data: $e");
  }
}
