import 'package:crm_project/app/modules/screens/leads/controller/short_by_controller.dart';
import '../../../../../exports.dart';
import '../../../../values/list_values.dart';

class ShortByFilter extends StatefulWidget {
  const ShortByFilter({super.key});

  @override
  State<ShortByFilter> createState() => _ShortByFilterState();
}

class _ShortByFilterState extends State<ShortByFilter> {

  String timeType="Newest to Oldest";
  String countType="High to Low";

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: ShortByController(),
      builder: (controller) {
        return LoadingPage(
          loading: false,
          child: Scaffold(
            body: body(controller),
          ),
        );
      },
    );
  }

  Widget body(ShortByController controller) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          gap(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                  onPressed: () {
                    Get.back();
                    controller.selectedFilter="";
                    controller.selectedFilter="";
                    controller.update();
                  },
                  child: Text(
                    "Cancel",
                    style: w_600.copyWith(
                        fontSize: 18, color: AppColors.blueColor),
                  )),
              TextButton(
                  onPressed: () {
                  var controller =  Get.put(HomeController());
                  controller.onInit();
                  controller.update();
                    Get.back();
                  },
                  child: Text(
                    "Apply",
                    style: w_600.copyWith(
                        fontSize: 18, color: AppColors.blueColor),
                  )),
            ],
          ),
          const Divider(),
          Text(
            "Organize Contacts",
            style: w_500.copyWith(fontSize: 12),
          ),
          Text(
            "Organize by Time",
            style: w_600.copyWith(fontSize: 18),
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 15),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(width: 1, color: AppColors.greyColor)),
            child: ListView.separated(
              padding: const EdgeInsets.only(top: 0),
              shrinkWrap: true,
              itemCount: 4,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    // Check if the selected filter matches the current index
                    if (controller.selectedFilter == shortByFiler1[index]) {
                      // Toggle the timeType based on the selected type
                      if (controller.selectedType == "Newest to Oldest") {
                        timeType = "Oldest to Newest";
                        controller.rotationAngle =  180.0 ;
                      } else {
                        timeType = "Newest to Oldest";
                        controller.rotationAngle =  0.0;

                      }
                    } else {
                      // Set timeType to "Newest to Oldest" if no match
                      timeType = "Newest to Oldest";
                      controller.rotationAngle =  0.0;
                    }

// Call the changingFilterData function with the selected filter and timeType
                    controller.changingFilterData(shortByFiler1[index], timeType);
                    setState(() {

                    });
                  },
                  child: Container(
                      decoration: BoxDecoration(
                          color:controller.selectedFilter==shortByFiler1[index]?AppColors.blueColor.withOpacity(.2): Colors.white,
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(index == 0 ? 20 : 0),
                              topRight: Radius.circular(
                                index == 0 ? 20 : 0,
                              ),
                              bottomRight: Radius.circular(
                                index == 3 ? 20 : 0,
                              ),
                              bottomLeft: Radius.circular(
                                index == 3 ? 20 : 0,
                              )
                          )
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 25, ),
                      height: 50,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          if(controller.selectedFilter==shortByFiler1[index])
                            AnimatedRotation(
                              duration: Duration(milliseconds: 300), // Animation duration
                              turns: controller.rotationAngle / 360, // Convert degrees to turns
                              child: Image.asset(
                                "assets/icons/up_down_mark.png",
                                height: 25,
                                width: 25,
                              ),
                            )else gap(width: 25),
                          gap(width: 15),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                shortByFiler1[index],
                                style: w_600.copyWith(
                                    color: AppColors.blackColor
                                ),
                              ),
                              if(controller.selectedFilter==shortByFiler1[index])
                              Text(
                                controller.selectedType,
                                style: w_500.copyWith(
                                  fontSize: 12,
                                    color: AppColors.blackColor
                                ),
                              ),
                            ],
                          ),
                        ],
                      )),
                );
              },
              separatorBuilder: (context, index) {
                return const Divider(
                  height: 0,
                );
              },
            ),
          ),
          Text(
            "Organize by Count",
            style: w_600.copyWith(fontSize: 18),
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 15),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(width: 1, color: AppColors.greyColor)),
            child: ListView.separated(
              padding: const EdgeInsets.only(top: 0),
              shrinkWrap: true,
              itemCount: 3,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    if (controller.selectedFilter == shortByFiler2[index]) {
                      // Toggle the timeType based on the selected type
                      if (controller.selectedType == "High to Low") {
                        countType = "Low to High";
                        controller.rotationAngle = 180.0;
                      } else {
                        countType = "High to Low";
                        controller.rotationAngle = 0.0;
                      }
                    } else {
                      // Set timeType to "Newest to Oldest" if no match
                      countType = "High to Low";
                      controller.rotationAngle = 0.0;
                    }
                    controller.changingFilterData(shortByFiler2[index], countType);
                  },
                  child: Container(
                      decoration: BoxDecoration(
                          color:controller.selectedFilter==shortByFiler2[index]?AppColors.blueColor.withOpacity(.2): Colors.white,
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(index == 0 ? 20 : 0),
                              topRight: Radius.circular(
                                index == 0 ? 20 : 0,
                              ),
                              bottomRight: Radius.circular(
                                index == 2 ? 20 : 0,
                              ),
                              bottomLeft: Radius.circular(
                                index == 2 ? 20 : 0,
                              )
                          )
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 25,),
                      height: 50,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          if(controller.selectedFilter==shortByFiler2[index])
                            AnimatedRotation(
                              duration: Duration(milliseconds: 300), // Animation duration
                              turns: controller.rotationAngle / 360, // Convert degrees to turns
                              child: Image.asset(
                                "assets/icons/up_down_mark.png",
                                height: 25,
                                width: 25,
                              ),
                            )else gap(width: 25),
                          gap(width: 15),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                shortByFiler2[index],
                                style: w_600.copyWith(
                                    color: AppColors.blackColor
                                ),
                              ),
                              if(controller.selectedFilter==shortByFiler2[index])
                                Text(
                                  controller.selectedType,
                                  style: w_500.copyWith(
                                      fontSize: 12,
                                      color: AppColors.blackColor
                                  ),
                                ),
                            ],
                          ),
                        ],
                      )),
                );
              },
              separatorBuilder: (context, index) {
                return const Divider(
                  height: 0,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
