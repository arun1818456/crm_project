import '../../../../exports.dart';

class PassKeyScreen extends StatefulWidget {
  const PassKeyScreen({super.key});

  @override
  State<PassKeyScreen> createState() => _PassKeyScreenState();
}

class _PassKeyScreenState extends State<PassKeyScreen> {
  final controller = Get.put(PassKeyController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LoadingPage(
        loading: controller.loading,
        child: SingleChildScrollView(
          child: SizedBox(
            height: Get.height,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _buildPassKeyContainer(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPassKeyContainer() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 40),
      margin: const EdgeInsets.symmetric(horizontal: 16),
      width: Get.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppColors.fadeColor,
      ),
      child: Column(
        children: [
          gap(height: 15),
          _buildLogo(),
          _buildPassKeyInput(),
          _buildSubmitButton(),
          _buildDivider(),
          _buildNoPasskeyButton(),
        ],
      ),
    );
  }

  Widget _buildLogo() {
    return Image.asset(
      appLogo,
      height: 100,
      width: 100,
    );
  }

  Widget _buildPassKeyInput() {
    return MyTextFieldForm(
      keyboardType: TextInputType.number,
      tfController: controller.passController,
      hintText: "Enter Passkey",
      filterPattern: [LengthLimitingTextInputFormatter(7)],
      topPadding: 16,
      onChange: (v) {
        if (controller.passController.text.length == 7) {
          keyBoardOff();
        }
      },
      bottomPadding: 15,
      horizontalPadding: 16,
      kImage: Icons.lock,
    );
  }

  Widget _buildSubmitButton() {
    return CustomButton(
      onPressed: () {
        controller.onTapSubmittedButton();
      },
      leftPadding: 16,
      rightPadding: 16,
      text: "Submit",
      color: AppColors.blueColor,
      textColor: AppColors.whiteColor,
    );
  }

  Widget _buildDivider() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 18, vertical: 20),
      child: Row(
        children: [
          Expanded(
            child: Divider(color: AppColors.blackColor),
          ),
          Text("   or   "),
          Expanded(
            child: Divider(color: AppColors.blackColor),
          ),
        ],
      ),
    );
  }

  Widget _buildNoPasskeyButton() {
    return CustomButton(
      onPressed: () {
        LocalStorage().deleteAdminData();
        Get.toNamed(AppRoutes.detailsScreen);
      },
      leftPadding: 16,
      rightPadding: 16,
      text: "I don't have passkey",
      color: AppColors.blackColor,
      textColor: AppColors.whiteColor,
      bottomPadding: 16,
    );
  }
}
