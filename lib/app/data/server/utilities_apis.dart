import 'package:crm_project/app/data/server/push_notification_services.dart';
import 'package:firebase_database/firebase_database.dart';

import '../../../exports.dart';

Future<void> createBlockLead(
    {required String uid, required LeadsDetailsModel data}) async {
  DocumentReference userRef =
      FirebaseFirestore.instance.collection('block_leads').doc(uid);
  DatabaseReference dbRef = FirebaseDatabase.instance.ref();
  var leadId = data.leadId;
  Map<String, dynamic> dataMap = data.toMap();
  await userRef.set(dataMap).then(
    (value) async {
      await dbRef.child("data_list/$uid/data/$leadId").remove();
    },
  ).onError(
    (error, stackTrace) {
      Message().toast(error, error: true);
    },
  );
}

Future<void> manageBackendAdmin(
    Map admin, String teamName, String userId) async {
  final CollectionReference ref =
      FirebaseFirestore.instance.collection("users");
  List oldMembers = [];
  sendMessageServer(
    uid: "${admin["admin_id"]}",
    type: MessageType().todayTask(),
    title: "New Joining",
    description: "New Team Member $teamName has joined your Pass key",
  );
  PushNotificationServices().sendFCMMessage(
      title: "️🙋🏻 🙋🏻‍♂️  ️New Joining ️️ ☺️ ☺",
      body: "New Team Member $teamName has joined your Pass key",
      fcm: admin["fcm_token"],
      type: "message");
  await FirebaseFirestore.instance
      .collection("pass_key")
      .doc("${admin["pass_key"]}")
      .delete();

  DocumentSnapshot adminDoc = await ref.doc("${admin["admin_id"]}").get();

  oldMembers = adminDoc["team_members"] ?? [];
  oldMembers.add(userId);

  Map<String, dynamic> data = {
    "team_members": oldMembers,
  };

  await ref.doc(admin["admin_id"]).update(data).onError(
    (error, stackTrace) {
      Message().toast(error.toString(), error: true);
    },
  );
}


editLeadData(String userId,String leadId, LeadsDetailsModel data) {
  Map<String, dynamic> dataMap = data.toMap();
  final DatabaseReference dbRef = FirebaseDatabase.instance.ref();
  dbRef.child('data_list/$userId/data/$leadId').set(dataMap).then((_) {
    // Message().toast("Data saved successfully!");
  }).catchError((error) {
    Message().toast("Failed to save data: $error", alert: true);
  });
}
