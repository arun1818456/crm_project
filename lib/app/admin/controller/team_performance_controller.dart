import '/../../exports.dart';

class TeamPerformanceController extends GetxController {
  final CollectionReference _ref = FirebaseFirestore.instance.collection("users");
  UserDataModel? userData;
  List<String> myMemberList = [];
  List<String> invalidUserList = [];
  List<Map<String, dynamic>> userProfiles = [];
  late Future<void> loadData;

  @override
  void onInit() {
    super.onInit();
    loadData = loadUserData();
  }

  Future<void> loadUserData() async {
    final LocalStorage storage = LocalStorage();
    userData = storage.getUserData();

    if (userData?.uid != null) {
      // Fetch the admin document and extract team members
      DocumentSnapshot adminDoc = await _ref.doc(userData!.uid).get();
      myMemberList = List<String>.from(adminDoc["team_members"] ?? []);

      // Load user profiles and validate member IDs
      await _getUserProfiles(myMemberList);
    } else {
      // Handle cases where userData is null or uid is missing
      // You can log an error or notify the user here
    }

    update();
  }

  Future<void> _getUserProfiles(List<String> memberUIds) async {
    final FirebaseFirestore firestore = FirebaseFirestore.instance;

    // Clear previous lists to avoid duplicates
    userProfiles.clear();
    invalidUserList.clear();

    // Fetch user profiles for each member UID
    for (String uid in memberUIds) {
      DocumentSnapshot userDoc = await firestore.collection('users').doc(uid).get();
      if (userDoc.exists) {
        userProfiles.add({
          'uid': uid,
          'name': userDoc['name'],
          'image': userDoc['profile_url'],
        });
      } else {
        invalidUserList.add(uid); // Track invalid IDs
      }
    }

    // Update Firestore to remove invalid member IDs
    if (invalidUserList.isNotEmpty) {
      await _ref.doc(userData!.uid).update({
        'team_members': FieldValue.arrayRemove(invalidUserList),
      });
    }
    // Save the length of valid user profiles to local storage
    LocalStorage().saveAdminTeamLength(userProfiles.length);
  }
}
