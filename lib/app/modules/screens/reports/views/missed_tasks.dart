
import '../../../../../exports.dart';

class MissedTasks extends StatefulWidget {
  const MissedTasks({super.key});

  @override
  State<MissedTasks> createState() => _MissedTasksState();
}

class _MissedTasksState extends State<MissedTasks> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Align(
            alignment: Alignment.center,
            child: Text("Missed Tasks",style: w_600.copyWith(color: AppColors.blueColor,fontSize: 20),),
          ),
          gap(height: 30),
          MyFolderTextWidget(
            title: "Meetings",
            onTap: () {
              // Get.toNamed(AppRoutes.uniqueViewScreen);
            },
            count: "8",
          ),
          const Divider(height: 10,),
          MyFolderTextWidget(
            title: "Callbacks",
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
