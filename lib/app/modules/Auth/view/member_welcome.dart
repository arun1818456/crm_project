import '../../../../exports.dart';

class MemberWelcome extends StatelessWidget {
  const MemberWelcome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center( // Center widget to simplify alignment
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0), // Adding padding for better layout
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildLogo(),
              gap(height: 50, width: Get.width),
              _buildWelcomeText(),
              _buildGoButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Image.asset(
      appLogo,
      height: Get.width / 3,
      width: Get.width / 3,
    );
  }

  Widget _buildWelcomeText() {
    return Text(
      "Welcome to the team, ${Get.arguments}!  \n"
          "Let Wolf Super simplify data management and sales.",
      style: w_700.copyWith(fontSize: 22, color: AppColors.blueColor),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildGoButton() {
    return CustomButton(
      onPressed: () {
        Get.offAllNamed(
          AppRoutes.mainScreen,
          arguments: {"expire": false, "user_type": "team_member"},
        );
      },
      text: "Go",
      color: AppColors.blueColor,
      topPadding: 30,
      width: 100,
      textColor: AppColors.whiteColor,
    );
  }
}
