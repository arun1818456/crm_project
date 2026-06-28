import '../../../exports.dart';

class OwnProfile extends StatelessWidget {
  const OwnProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.fadeColor,
        leading: const CustomCircularButton(),
        title: const Text("Profile & Performance"),
        centerTitle: true,
      ),
      body: body(),
    );
  }

  Widget body() {
    return Center(
      child: TextButton(
          onPressed: () async {
            await FirebaseAuth.instance.signOut();
            // Navigate back to login or welcome screen after sign out
            Get.offAllNamed(AppRoutes.loginScreen);
            LocalStorage().deleteAllData();
          },
          child: Text(
            "Log Out",
            style: w_700.copyWith(color: AppColors.redColor),
          )),
    );
  }
}
