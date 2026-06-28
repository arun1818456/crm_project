import 'dart:math';

import '../../../exports.dart';

class AccessController extends GetxController {
  CollectionReference ref = FirebaseFirestore.instance.collection('pass_key');
  TextEditingController passKeyController = TextEditingController();
  UserDataModel? userData;
  int creditCount=0;
  @override
  void onInit() {
    super.onInit();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    LocalStorage storage = LocalStorage();
    userData = storage.getUserData();
    int totalUser=userData?.memberPack??0;
    int member= storage.readAdminTeamLength()??0;
    print(member);
    creditCount=(totalUser-member);
    update();
  }

  onTapGeneratePassKey() async {
    if(creditCount>0){
      String? token=await getFCM();
      Set<String> existingKeys = {'1234567', '2345678', '3456789'};
      final Random random = Random();
      String passkey;

      do {
        // Generate a 7-digit passkey
        passkey = (random.nextInt(9000000) + 1000000).toString();
      } while (existingKeys.contains(passkey));
      passKeyController.text = passkey;
      await ref.doc(passkey).set({
        "admin_id": userData?.uid,
        "admin_name": userData?.name,
        "pass_key": passkey,
        "fcm_token":token,
        "subscription_last_day": userData?.subscriptionLastDay,
        "subscription_mode": userData?.subscriptionMode,
        "subscription_start_day": userData?.subscriptionStartDay
      });
      update();
    }
  }
}
