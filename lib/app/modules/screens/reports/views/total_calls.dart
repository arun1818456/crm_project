import '../../../../../exports.dart';

class TotalCallScreen extends StatelessWidget {
  const TotalCallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Align(
            alignment: Alignment.center,
            child: Text("Total Calls",style: w_600.copyWith(color: AppColors.blueColor,fontSize: 20),),
          ),
          gap(height: 30),
          MyFolderTextWidget(
            title: "Call Missed",
            onTap: () {
              // Get.toNamed(AppRoutes.uniqueViewScreen);
            },
            count: "8",
          ),
          const Divider(height: 10,),
          MyFolderTextWidget(
            title: "Talked Calls",
            onTap: () {
              // Get.toNamed(AppRoutes.uniqueViewScreen);
            },
            count: "2",
          ),
        ],
      ),
    );
  }
}
