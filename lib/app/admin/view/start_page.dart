import '../../../exports.dart';

class StartPage extends StatefulWidget {
  const StartPage({super.key});

  @override
  State<StartPage> createState() => _StartPageState();
}

class _StartPageState extends State<StartPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: body(),
    );
  }

  Widget body() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      // crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(
          appLogo,
          height: Get.width / 3,
          width: Get.width / 3,
        ),
        SizedBox(
          height: 40,
          width: Get.width,
        ),
        Text(
          "Ready to manage your team \nwith the easier solution?",
          style: w_600.copyWith(color: AppColors.blueColor),
          textAlign: TextAlign.center,
        ),
        CustomButton(
          onPressed: () async {
            var userId=FirebaseAuth.instance.currentUser;
            final userDoc = await FirebaseFirestore.instance
                .collection('users')
                .doc(userId!.uid)
                .get();
            final userData = userDoc.data()!;
            await LocalStorage().saveUserData(UserDataModel.fromJson(userData));
            Get.offAllNamed(AppRoutes.adminHome,arguments: {"expire":false,"user_type":"team_admin"});
          },
          text: "Go",
          width: Get.width / 3,
          color: AppColors.blueColor,
          textColor: AppColors.whiteColor,
          topPadding: 20,
        )
      ],
    );
  }
}
