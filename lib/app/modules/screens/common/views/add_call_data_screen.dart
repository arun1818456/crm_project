import 'package:crm_project/app/modules/screens/common/controllers/add_call_data_controller.dart';

import '../../../../../exports.dart';
import '../../../../values/list_values.dart';

class AddCallDataScreen extends StatefulWidget {
  const AddCallDataScreen({super.key});

  @override
  State<AddCallDataScreen> createState() => _AddCallDataScreenState();
}

class _AddCallDataScreenState extends State<AddCallDataScreen> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: AddCallDataController(),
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

  Widget body(AddCallDataController controller) {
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
            "Choose an outcome for this call to make follow-up easier.",
            style: w_600.copyWith(fontSize: 22, color: AppColors.blueColor),
          ),
          Container(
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
                    controller.onTapSelectedValue(callingScreenList[index]);
                  },
                  child: Container(
                      decoration: BoxDecoration(
                          color: controller.selectedValue == callingScreenList[index]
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
                        callingScreenList[index],
                        style: w_600.copyWith(
                            color: controller.selectedValue == callingScreenList[index]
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
          CustomButton(
            topPadding: 30,
            width: Get.width / 3 + 20,
            onPressed: () {
              if(controller.selectedValue!=""){
              Get.toNamed(AppRoutes.callResponseScreen);
              }else{
                Message().toast("Please Select Response call",alert: true);
              }
            },
            text: "Next",
            color: AppColors.blueColor,
            textColor: AppColors.whiteColor,
          )
        ],
      ),
    );
  }
}
