import '../../../exports.dart';

class TeamPerformance extends StatefulWidget {
  const TeamPerformance({super.key});

  @override
  State<TeamPerformance> createState() => _TeamPerformanceState();
}

class _TeamPerformanceState extends State<TeamPerformance> {


  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init:TeamPerformanceController() ,
      builder: (controller) {
      return Scaffold(
        appBar: AppBar(
          leading: const CustomCircularButton(),
          backgroundColor: AppColors.fadeColor,
          title: Text(
            "My Team Performance",
            style: w_700.copyWith(color: AppColors.blueColor),
          ),
        ),
        body: FutureBuilder<void>(
          future: controller.loadData,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              // While loading, show a loading indicator
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              // Handle error state
              return Center(
                child: Text(
                  "Error loading data: ${snapshot.error}",
                  style: w_600.copyWith(color: Colors.red),
                ),
              );
            } else {
              // Data is loaded, build the UI
              return body(controller);
            }
          },
        ),
      );
    },);
  }

  Widget body(TeamPerformanceController controller) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: controller.userProfiles.isNotEmpty
          ? Column(
        children: [
          const MySearchFieldBox(),
          gap(height: 10),
          const MyFolderTextWidget(
            title: 'All Team Performance',
          ),
          ListView.separated(
            shrinkWrap: true,
            itemCount: controller.userProfiles.length,
            itemBuilder: (context, index) {
              return Container(
                color: Colors.transparent,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(100),
                      child: Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          color: AppColors.fadeColor,
                          image: const DecorationImage(
                            image: AssetImage(personBg),
                          ),
                        ),
                        child: controller.userProfiles[index]["image"] !=
                            null
                            ? NetworkImageWidget(
                            imageUrl: controller.userProfiles[index]
                            ["image"] ??
                                "")
                            : const SizedBox(),
                      ),
                    ),
                    gap(width: 10),
                    Padding(
                      padding: const EdgeInsets.only(top: 13),
                      child: Text(
                        "${controller.userProfiles[index]["name"]}",
                        style: w_700,
                      ),
                    ),
                  ],
                ),
              );
            },
            separatorBuilder: (BuildContext context, int index) {
              return const Divider();
            },
          )
        ],
      )
          : Container(
        alignment: Alignment.center,
        height: Get.width,
        child: Text(
          "No Team Member Present",
          style: w_600.copyWith(color: AppColors.blueColor),
        ),
      ),
    );
  }
}
