import 'package:crm_project/app/values/list_values.dart';

import '../../../../exports.dart';

class TeamSubscriptionScreen extends StatefulWidget {
  const TeamSubscriptionScreen({super.key});

  @override
  State<TeamSubscriptionScreen> createState() => _TeamSubscriptionScreenState();
}

class _TeamSubscriptionScreenState extends State<TeamSubscriptionScreen> {
  final controller = Get.put(TeamSubscriptionController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: body(),
    );
  }

  Widget body() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Subscription Price and User Count Section
          Container(
            width: Get.width,
            color: AppColors.fadeColor,
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                gap(height: 50),
                Text(
                  "₹300/month",
                  style: w_600.copyWith(fontSize: 28, height: 1),
                ),
                Text(
                  "per user",
                  style: w_600.copyWith(height: 0.6, fontSize: 18),
                ),
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 15),
                  height: 60,
                  width: Get.width / 2,
                  decoration: BoxDecoration(
                    color: AppColors.greyColor.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Obx(() {
                    return Center(
                      child: Text(
                        "₹ ${controller.price}/-",
                        style: w_400.copyWith(fontSize: 30),
                      ),
                    );
                  }),
                ),
                Obx(() {
                  return RichText(
                    text: TextSpan(
                      text: "You have selected ",
                      style: w_400.copyWith(fontSize: 16),
                      children: [
                        TextSpan(
                          text: "${controller.selectedCount} user",
                          style: w_500.copyWith(
                              fontSize: 16, color: AppColors.blueColor),
                        ),
                      ],
                    ),
                  );
                }),
                CustomButton(
                  onPressed: () {
                    controller.onTapBuyNow();
                  },
                  text: "Buy Now",
                  leftPadding: 18,
                  rightPadding: 18,
                  topPadding: 5,
                  color: AppColors.blueColor,
                  textColor: AppColors.whiteColor,
                  bottomPadding: 10,
                  width: Get.width * 0.7,
                ),
                Text(
                  "Selected Team Size",
                  style: w_400.copyWith(fontSize: 16),
                ),
                _teamSizeSelection(),
                Text(
                  "How long do you need this CRM",
                  style: w_400.copyWith(fontSize: 16),
                ),
                _durationSelectionButton(),
              ],
            ),
          ),

          // Admin and User Capabilities Section
          SubscriptionDetailWidget(
            singleTitleText: "Admin Capabilities",
            dataList: adminCapabilities,
          ),
          SubscriptionDetailWidget(
            singleTitleText: "User Capabilities",
            dataList: userCapabilities,
          ),

          // Navigate to Personal Subscription Screen
          TextButton(
            onPressed: () {
              Get.toNamed(AppRoutes.subscriptionScreen);
            },
            child: Text(
              "I want this CRM for Myself",
              style: w_400.copyWith(color: AppColors.blueColor, fontSize: 18),
            ),
          ),
        ],
      ),
    );
  }

  // Team Size Selection Widget
  Widget _teamSizeSelection() {
    return SizedBox(
      width: Get.width * 0.7,
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              if (controller.selectedCount.value > 1 &&
                  controller.selectedDuration.value.isNotEmpty) {
                controller.counterTeamSize("-");
              } else {
                Message().toast("Please Select Duration", alert: true);
              }
            },
            child: Image.asset(
              removeCount,
              height: 45,
              width: 45,
            ),
          ),
          Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              height: 45,
              decoration: BoxDecoration(
                color: AppColors.greyColor.withOpacity(0.5),
                borderRadius: BorderRadius.circular(100),
              ),
              child: Obx(() {
                return Center(
                  child: Text(
                    "${controller.selectedCount}",
                    style: w_500,
                  ),
                );
              }),
            ),
          ),
          GestureDetector(
            onTap: () {
              if (controller.selectedCount.value < 50 &&
                  controller.selectedDuration.value.isNotEmpty) {
                controller.counterTeamSize("+");
              } else {
                Message().toast("Please Select Duration", alert: true);
              }
            },
            child: Image.asset(
              addCount,
              height: 45,
              width: 45,
            ),
          ),
        ],
      ),
    );
  }

  // Duration Selection Button
  Widget _durationSelectionButton() {
    return Obx(() {
      return CustomButton(
        bottomPadding: 30,
        onPressed: () {
          // Displaying a dropdown on button press
          showModalBottomSheet(
            context: context,
            builder: (BuildContext context) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: durations.map((duration) {
                  return ListTile(
                    title: Text(duration),
                    onTap: () {
                      controller.onTapDuration(duration);
                      Get.back(); // Close the bottom sheet after selection
                    },
                  );
                }).toList(),
              );
            },
          );
        },
        text: controller.selectedDuration.value.isEmpty
            ? "Select duration"
            : controller.selectedDuration.value,
        color: AppColors.blackColor.withOpacity(0.7),
        textColor: AppColors.whiteColor,
        width: Get.width * 0.7,
        topPadding: 10,
        buttonHeight: 38,
      );
    });
  }
}
