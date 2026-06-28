import 'package:firebase_database/firebase_database.dart';

sendMessageServer({
  required String uid,
  required String type,
  required String title,
  required String description,
}) async {
  DatabaseReference dbRef = FirebaseDatabase.instance.ref();
  final sendingData = {
    "message_type": type,
    "title": title,
    "description": description,
    "read": false,
    "create_at": DateTime.now().toString()
  };
  await dbRef.child("notifications/$uid/data/").push().set(sendingData);
}
 // type of message send by the person for notification
 class MessageType {
  congratulation() {
    return "congratulation";
  }

  todayTask() {
    return "today_task";
  }

  missedMeeting() {
    return "missed_meeting";
  }

  planExpire() {
    return "plan_expire";
  }

  mostImportant() {
    return "most_important";
  }
  sharing() {
    return "sharing";
  }
}
