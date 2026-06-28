
import '../../../exports.dart';


class AdminHome extends StatefulWidget {
  const AdminHome({super.key});

  @override
  State<AdminHome> createState() => _AdminHomeState();
}
class _AdminHomeState extends State<AdminHome> {
   final controller = Get.put(AdminHomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.fadeColor,
        centerTitle: true,
        title: Text(
          "Admin DashBoard",
          style: w_700.copyWith(color: AppColors.blueColor),
        ),
        actions: [

          Stack(
            children: [
              CustomCircularButton(
                onTap: () {
                  Get.toNamed(AppRoutes.notificationScreen);
                },
                imagePath: notifications,
              ),
              StreamBuilder(
                stream: controller.notificationStream,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: SizedBox());
                  }
                  if (snapshot.hasData &&
                      snapshot.data!.snapshot.value != null) {
                    Map<dynamic, dynamic> data = snapshot
                        .data!.snapshot.value as Map<dynamic, dynamic>;
                    List<Map<String, dynamic>> notificationsList = [];
                    int unreadCount = 0;
                    data.forEach((key, value) {
                      Map<String, dynamic> item =
                      Map<String, dynamic>.from(value);
                      notificationsList.add(item);
                      if (item['read'] == false) {
                        unreadCount++;
                      }
                    });
                    return unreadCount > 0
                        ? Positioned(
                        right: 10,
                        top: 08,
                        child: Container(
                          height: 18,
                          width: 18,
                          decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(100)),
                          child: Center(
                              child: Text(
                                "$unreadCount",
                                style: const TextStyle(
                                    fontSize: 9, color: Colors.white),
                              )),
                        ))
                        : const SizedBox();
                  } else {
                    return const SizedBox();
                  }
                },
              ),
            ],
          ),
          gap(width: 10)
        ],
      ),
      body: body(),
    );
  }

  Widget body() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          gap(height: 20),
          containerBody(team, "My team \nperformance",() {
            Get.toNamed(AppRoutes.teamPerformance);
          },),
          containerBody(
              access, "Give CRM access \nto employees",() {
            Get.toNamed(AppRoutes.accessPage);
              },),
          containerBody(ownPerformance,
              "Your Own profile \n & performance",() {
              Get.toNamed(AppRoutes.ownProfile);
              },),
          Text(
            "Allow employees to view each other's performance",
            style: w_500.copyWith(fontSize: 16),
            textAlign: TextAlign.center,
          ),
          gap(height: 10),
          CustomSwitch(value: false, onChanged: (v) {},width: 60,),
          gap(height: 20),
          Image.asset(appLogo,height: Get.width/3,width: Get.width/3,),
          gap(height: 20),
        ],
      ),
    );
  }

  Widget containerBody(String image, String text,GestureTapCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 90,
        margin: const EdgeInsets.symmetric(vertical: 10),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
            color: AppColors.fadeColor, borderRadius: BorderRadius.circular(10)),
        child: Row(
          children: [
            Image.asset(
              image,
              height: 80,
              width: 80,
            ),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 25),
              width: 1,
              color: AppColors.blueColor,
            ),
            Text(text, style: w_500.copyWith(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
