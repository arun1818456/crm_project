import '../../../../exports.dart';
import '../../../values/list_values.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SubscriptionController());

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            gap(height: 50),
            SubscriptionDetailWidget(
              dataList: singleSubData,
              widgetTitle: Obx(() {
                return RichText(
                  text: TextSpan(
                    text: "₹${controller.price}/",
                    style: w_700.copyWith(
                      fontSize: 30,
                      color: AppColors.blueColor,
                    ),
                    children: [
                      TextSpan(
                        text: "month",
                        style: w_500.copyWith(
                          fontSize: 20,
                          color: AppColors.blueColor,
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),
            const SizedBox(height: 10), // Added spacing for better layout
            const Text(
              "How long do you need this CRM?",
              style: w_500,
            ),
            Obx(() {
              return CustomButton(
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
                color: AppColors.blackColor.withOpacity(.7),
                textColor: AppColors.whiteColor,
                width: Get.width * 0.7,
                topPadding: 10,
                buttonHeight: 38,
              );
            }),
            const SizedBox(height: 15), // Added spacing for better layout
            CustomButton(
              onPressed: () {
                controller.onTapBuyNow();
              },
              text: "Buy Now",
              leftPadding: 18,
              rightPadding: 18,
              topPadding: 15,
              color: AppColors.blueColor,
              textColor: AppColors.whiteColor,
              bottomPadding: 10,
            ),
            TextButton(
              onPressed: () {
                Get.toNamed(AppRoutes.teamSubscriptionScreen);
              },
              child: Text(
                "I want this CRM for multiple users",
                style: w_400.copyWith(
                  color: AppColors.blueColor,
                  fontSize: 18,
                ),
              ),
            ),
            gap(height: 50),
          ],
        ),
      ),
    );
  }
}
