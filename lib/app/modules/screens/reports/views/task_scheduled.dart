import '../../../../../exports.dart';

class TaskScheduled extends StatefulWidget {
  const TaskScheduled({super.key});

  @override
  State<TaskScheduled> createState() => _TaskScheduledState();
}

class _TaskScheduledState extends State<TaskScheduled> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Align(
            alignment: Alignment.center,
            child: Text("Task Scheduled",style: w_600.copyWith(color: AppColors.blueColor,fontSize: 20),),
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
