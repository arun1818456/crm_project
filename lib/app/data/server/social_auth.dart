import '../../../exports.dart';
import '../../routes/checking_routes.dart';

googleSign() async {
  try {
    const List<String> scopes = <String>[
      'email',
      'https://www.googleapis.com/auth/contacts.readonly',
    ];
    final GoogleSignInAccount? googleUser = await GoogleSignIn(scopes: scopes).signIn();
    final GoogleSignInAuthentication? googleAuth = await googleUser?.authentication;
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth?.accessToken,
      idToken: googleAuth?.idToken,
    );
    UserCredential userCredential = await FirebaseAuth.instance.signInWithCredential(credential);
    User? user = userCredential.user;

    if (user != null) {
      String uid = user.uid;
      CollectionReference users = FirebaseFirestore.instance.collection('users');
      DocumentSnapshot userSnapshot = await users.doc(uid).get();
      if (userSnapshot.exists) {
        Map<String, dynamic>? userDoc = userSnapshot.data() as Map<String, dynamic>?;
        tokenUpdate(userDoc?["uid"]);
        LocalStorage().saveUserData(UserDataModel.fromJson(userDoc!));
        checkingRoute(
          subscriptionMode: userDoc["subscription_mode"],
          userType: userDoc["user_type"],
          newUser: userDoc["new_user"] == true,
        );
      } else {
        await createNewUser(
            uid: user.uid,
            provider: "google",
            email: user.email,
            name: user.displayName,
            emailVerified: user.emailVerified,
            photoURL: user.photoURL);
        Get.toNamed(
          AppRoutes.passKeyScreen,
        );
      }
    }
  } catch (e) {
    if (e.toString().contains('cloud_firestore/unavailable')) {
      Message()
          .toast("Service unavailable. Please try again later.", error: true);
    } else {
      Message().toast("Error during Google Sign-In: $e", error: true);
    }
  }
}
