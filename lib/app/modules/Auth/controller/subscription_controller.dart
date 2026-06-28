import '../../../../exports.dart';

class SubscriptionController extends GetxController {
  // Reactive properties
  RxString selectedDuration = "".obs; // Selected subscription duration
  RxInt price = 300.obs; // Base price per month




  // Handle duration selection
  void onTapDuration(String duration) {
    selectedDuration.value = duration;

    // Calculate the price based on the selected duration
    int multiplier = duration == "1 year" ? 12 : int.parse(duration.split(" ")[0]);
    price.value = multiplier * 300;

    update(); // Update the state
    Get.back(); // Close the duration selection dialog
  }

  // Handle the Buy Now action
  void onTapBuyNow() {
    if (selectedDuration.value.isNotEmpty) {
      PaymentMethod().buyNowPayment(
        prices: price.value,
        duration: selectedDuration.value,
        userType: "my_self",
        members: 1,
      );
    } else {
      Message().toast("Select Duration For Buying", alert: true);
    }
  }
  // Show an alert dialog
  void showAlertDialog(BuildContext context, String title, String message) {
    Widget continueButton = ElevatedButton(
      child: const Text("Continue"),
      onPressed: () {
        Get.back(); // Close the dialog
      },
    );

    // Set up the AlertDialog
    AlertDialog alert = AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [continueButton],
    );

    // Show the dialog
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }
}
