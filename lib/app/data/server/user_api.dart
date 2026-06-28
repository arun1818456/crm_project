import '/exports.dart';
import 'package:flutter/foundation.dart';

createNewUser({
  String? uid,
  String? name,
  String? email,
  String? provider,
  String? photoURL,
  bool? emailVerified,
}) async {
  CollectionReference users = FirebaseFirestore.instance.collection('users');
  String? fcmToken = await getFCM();
  Map<String, dynamic> data = {
    'admin_uid': "",
    'uid': uid,
    'name': name,
    'email': email,
    'provider': provider,
    'profile_url': photoURL,
    'email_verified': emailVerified,
    'device_token': fcmToken,
    'new_user': true,
    'trial': false,
    'subscription_mode': false,
    'member_pack': 0,
    'phone': "",
    'user_type': "",
    'last_login': "",
    'bonus': "",
    'subscription_start_day': "",
    'payment_id': "",
    'subscription_last_day': "",
    'joining_date': DateTime.now().toString(),
    'team_members': []
  };
  LocalStorage().saveUserData(UserDataModel.fromJson(data));
  await users.doc(uid).set(data).onError(
    (error, stackTrace) {
      Message().toast(error, error: true);
    },
  );
}

updateDetailUserData({
  String? id,
  String? profileUrl,
  String? name,
  String? adminUid,
  String? phone,
  String? userType,
  String? subLastDay,
  String? subStartDay,
  bool? subMode,
}) async {
  DocumentReference userRef = FirebaseFirestore.instance.collection('users').doc(id);
  Map<String, dynamic> data = {
    "admin_uid": adminUid,
    "profile_url": profileUrl,
    "name": name,
    "phone": phone,
    "user_type": userType,
    "subscription_last_day": subLastDay,
    "subscription_mode": subMode,
    "subscription_start_day": subStartDay
  };
  await userRef.update(data).onError(
    (error, stackTrace) {
      Message().toast(error.toString(), error: true);
    },
  );
}

onPaymentUserUpdate({
  required String id,
  required String paymentId,
  required String startDate,
  required String endDate,
  required String userTypeData,
  required int member,
}) async {
  DocumentReference userRef =
      FirebaseFirestore.instance.collection('users').doc(id);
  Map<String, dynamic> data = {
    "payment_id": paymentId,
    "subscription_mode": true,
    "new_user": false,
    "subscription_start_day": startDate,
    "subscription_last_day": endDate,
    "user_type": userTypeData,
    "member_pack": member
  };
  await userRef.update(data).onError(
    (error, stackTrace) {
      Message().toast(error.toString(), error: true);
    },
  );
}

Future<String?> getFCM() async {
  final FirebaseMessaging firebaseMessaging = FirebaseMessaging.instance;
  try {
    String? token = await firebaseMessaging.getToken();
    return token;
  } catch (e) {
    if (kDebugMode) {
      print(e);
    }
  }
  return null;
}

tokenUpdate(uid) async {
  String? fcmToken = await getFCM();

  DocumentReference userRef = FirebaseFirestore.instance.collection('users').doc(uid);
  Map<String, dynamic> data = {
    'device_token': fcmToken,
    'last_login': DateTime.now().toString(),
  };
  await userRef.update(data).onError(
    (error, stackTrace) {
      Message().toast(error.toString(), error: true);
    },
  );
}
