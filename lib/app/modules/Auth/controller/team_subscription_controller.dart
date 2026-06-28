import '../../../../exports.dart';

class TeamSubscriptionController extends GetxController {
  // Observable properties
  RxInt price = 300.obs; // Base price per user
  var selectedDuration = "".obs; // Selected subscription duration
  RxInt selectedCount = 1.obs; // Number of users

/*---------------------[ On Tap Buttons ]-------------------------------------------------------------------------------------------*/

  // Handle duration selection
  void onTapDuration(String duration) {
    selectedDuration.value = duration;
    _updatePrice(); // Update price based on selected duration and count
    Get.back(); // Close the modal
  }

  // Handle team size (number of users)
  void counterTeamSize(String action) {
    if (action == "-" && selectedCount.value > 1) {
      selectedCount.value--;
    } else if (action == "+") {
      selectedCount.value++;
    }
    _updatePrice(); // Update price whenever count changes
  }

  // Update price based on the selected duration and team size
  void _updatePrice() {
    String durationInMonths = selectedDuration.value.split(" ")[0];
    int months = (selectedDuration.value == "1 year") ? 12 : int.parse(durationInMonths);
    price.value = months * 300 * selectedCount.value; // Price calculation
  }

  // Handle the Buy Now action
  void onTapBuyNow() {
    if (price.value > 300 && selectedDuration.value.isNotEmpty && selectedCount.value > 1) {
      PaymentMethod().buyNowPayment(
        prices: price.value,
        duration: selectedDuration.value,
        userType: "team_admin",
        members: selectedCount.value,
      );
    } else {
      Message().toast("Please select a team count greater than 1", alert: true);
    }
  }
}
