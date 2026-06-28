import '../../../../exports.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ForgotPasswordController>(
      init: ForgotPasswordController(),
      builder: (controller) {
        return Scaffold(
          body: LoadingPage(
            loading: controller.loading,
            child: SingleChildScrollView(
              child: SizedBox(
                height: Get.height,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    gap(height: 50),
                    Image.asset(
                      appLogo,
                      height: 90,
                      width: 90,
                    ),
                    gap(height: 30),
                    _buildForgotPasswordForm(controller),
                    gap(height: Get.width * 0.5), // Space at the bottom
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // Method to build the form
  Widget _buildForgotPasswordForm(ForgotPasswordController controller) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      width: Get.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppColors.fadeColor,
      ),
      child: Column(
        children: [
          gap(height: 15),
          Text(
            "Forgot Password",
            style: w_500.copyWith(
              fontSize: 20,
              color: AppColors.blueColor,
            ),
          ),
          MyTextFieldForm(
            keyboardType: TextInputType.emailAddress,
            tfController: controller.emailController,
            hintText: "Enter your email",
            topPadding: 16,
            horizontalPadding: 16,
            kImage: Icons.email,
            bottomPadding: 20,
          ),
          CustomButton(
            onPressed: () {
              controller.onTapSendResetEmail();
            },
            leftPadding: 16,
            rightPadding: 16,
            text: "Send Reset Link",
            color: AppColors.blueColor,
            textColor: AppColors.whiteColor,
          ),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {
                Get.back();
              },
              child: const Text(
                "Back to Login",
                style: TextStyle(color: AppColors.blackColor),
              ),
            ),
          ),
          gap(height: 20),
        ],
      ),
    );
  }
}
