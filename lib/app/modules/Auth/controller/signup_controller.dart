import 'package:crm_project/app/widgets/firebase_exception.dart';

import '../../../../exports.dart';

class SignUpController extends GetxController {
  // Firebase Authentication instance
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Text editing controllers
  final TextEditingController emailController = TextEditingController();
  final TextEditingController confirmController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // Observable loading state
   bool loading = false;

  // Method to handle sign-up action
  Future<void> onSignUpTap() async {
    if (Validation().signUp(
        email: emailController.text.trim(),
        confirm: confirmController.text.trim(),
        password: passwordController.text.trim())) {
      setLoading(true);
      keyBoardOff();

      try {
        // Create user with email and password
        UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
        );

        // Create new user in Firestore
        await createNewUser(
          provider: "gmail",
          uid: userCredential.user!.uid,
          email: userCredential.user!.email.toString(),
          emailVerified: userCredential.user!.emailVerified,
          photoURL: "",
          name: "",
        );

        // Navigate to the next screen
        Get.offAllNamed(AppRoutes.passKeyScreen);
      } on FirebaseAuthException catch (e) {
        // Handle Firebase exceptions
        FirebaseErrorHandler.showError(e);
      } catch (e) {
        // Handle any other exceptions
        FirebaseErrorHandler.showError(e);
      } finally {
        setLoading(false);
      }
    }
  }

  // Private method to set loading state
  void setLoading(bool value) {
    loading = value;
    update();
  }
}
