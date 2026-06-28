

import 'package:crm_project/app/modules/screens/common/controllers/staging_controller.dart';

import '../../../../../exports.dart';
import '../../../../values/list_values.dart';

class StagingScreen extends StatefulWidget {
  const StagingScreen({super.key});

  @override
  State<StagingScreen> createState() => _StagingScreenState();
}

class _StagingScreenState extends State<StagingScreen> {
  var data=Get.put(CallingScreenController());

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: StagingController(),
      builder: (controller) {
      return  Scaffold(
        body: body(controller),
      );
    },);
  }
  Widget body(StagingController controller) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          gap(height: 40),
          TextButton(
              onPressed: () {
                Get.back();
              },
              child: Text(
                "Cancel",
                style: w_600.copyWith(fontSize: 18, color: AppColors.blueColor),
              )),
          const Divider(),
          Text(
            "Select your current stage in the sales process with ${data.leadsDetailsModel.name}",
            style: w_600.copyWith(fontSize: 21, color: AppColors.blueColor),
          ),
          Row(
            children: [
              Expanded(
                child: ListView.builder(
                  padding:  EdgeInsets.zero,
                  shrinkWrap: true,
                  itemCount: 4,
                  itemBuilder: (context, index) {

                    return Container(
                      padding: EdgeInsets.only(left: 5,top: 10),
                        height: 50,
                        child: Text(
                          stageList[index],
                          style: w_600,
                        ));
                  },
                ),
              ),
              Container(
                width: Get.width-120,
                margin: const EdgeInsets.symmetric(vertical: 20),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20), border: Border.all()),
                child: ListView.separated(
                  padding: const EdgeInsets.only(top: 0),
                  shrinkWrap: true,
                  itemCount: 4,
                  itemBuilder: (context, index) {

                    return InkWell(
                      onTap: () {
                        controller.onTapSelectedValue(stageResponseList[index]);
                      },
                      child: Container(
                          decoration: BoxDecoration(
                              color: controller.selectedValue == stageResponseList[index]
                                  ? AppColors.blueColor
                                  : Colors.white,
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
                                  ))),
                          padding:
                          const EdgeInsets.symmetric(horizontal: 35, vertical: 10),
                          height: 50,
                          child: Text(
                            stageResponseList[index],
                            style: w_600.copyWith(
                                color: controller.selectedValue == stageResponseList[index]
                                    ? AppColors.whiteColor
                                    : AppColors.blackColor),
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
          Align(
            alignment: Alignment.centerRight,
            child: CustomButton(
              topPadding: 30,
              width: Get.width / 3 + 20,
              onPressed: () {
                controller.onTapDoneValue();
              },
              text: "Done",
              color: AppColors.blueColor,
              textColor: AppColors.whiteColor,
            ),
          )
        ],
      ),
    );
  }
}
