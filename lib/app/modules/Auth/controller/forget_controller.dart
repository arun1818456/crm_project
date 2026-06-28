import 'package:crm_project/app/widgets/firebase_exception.dart';

import '../../../../exports.dart';

class ForgotPasswordController extends GetxController {
  // Text editing controller for the email input
  final TextEditingController emailController = TextEditingController();

  // Observable loading state
  bool loading = false;
/*------------[ On Tap Buttons ]--------------------------------------------------------------*/
  // Method to send a password reset email
  Future<void> onTapSendResetEmail() async {
    // Validate email input
    if (_isEmailValid(emailController.text)) {
      keyBoardOff();
      _setLoading(true);

      try {
        // Send password reset email
        await FirebaseAuth.instance.sendPasswordResetEmail(
          email: emailController.text.trim(),
        );

        // Show success message
        Get.back();
        Get.snackbar(
          "Reset Link Sent",
          "A password reset link has been sent to your email.",
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.green,
          colorText: Colors.white,
          duration: const Duration(seconds: 5),
        );
      } on FirebaseAuthException catch (error) {
        // Handle Firebase exceptions
        FirebaseErrorHandler.showError(error);
      } catch (e) {
        // Handle any other exceptions
        FirebaseErrorHandler.showError(e);
      } finally {
        _setLoading(false);
      }
    }
  }

  // Private method to validate email
  bool _isEmailValid(String email) {
    return email.isNotEmpty && Validation().testEmail(email.trim());
  }

  // Private method to set loading state
  void _setLoading(bool value) {
    loading = value;
    update();
  }
}
