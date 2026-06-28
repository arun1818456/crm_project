

import '../../../exports.dart';

class PaymentMethod {
  String selectedDuration = "";
  String userTypeData = "";
  int member = 1;
  int price = 300;

  buyNowPayment(
      {required int prices,
      required String duration,
      required int members,
      required String userType}) {
    selectedDuration = duration;
    userTypeData = userType;
    member = members;
    price = prices;
    Razorpay razorpay = Razorpay();
    var options = {
      'key': 'rzp_test_T6Z9RRVSgmR8u1',
      'amount': prices * 100,
      'name': 'Let Wolf',
      'description':
          'On the Let Wolf CRM lead management payment page, securely process payments to unlock advanced features for managing leads, tracking follow-ups, and optimizing your sales process.',
      'retry': {'enabled': true, 'max_count': 3},
      'send_sms_hash': true,
      'external': {
        'wallets': ['paytm']
      }
    };
    razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, handlePaymentErrorResponse);
    razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, handlePaymentSuccessResponse);
    razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, handleExternalWalletSelected);
    razorpay.open(options);
  }

  void handlePaymentErrorResponse(
    PaymentFailureResponse response,
  ) {
    showAlertDialog(Get.context!, "Payment Failed",
        "Code: ${response.code}\nDescription: ${response.message}\nMetadata:${response.error.toString()}");
  }

  void handlePaymentSuccessResponse(PaymentSuccessResponse response) async {
    if (response.paymentId != null) {
      String a = selectedDuration.toString().split(" ")[0];
      int totalDays = 30;
      if (selectedDuration == "1 year") {
        totalDays = 365;
      } else {
        totalDays = int.parse(a) * 30;
      }

      try {
        DateTime startDate = DateTime.now();
        DateTime endDate = startDate.add(Duration(days: totalDays));
        String? id = FirebaseAuth.instance.currentUser?.uid;

        onPaymentUserUpdate(
            id: id!,
            member: member,
            paymentId: response.paymentId!,
            endDate: endDate.toIso8601String(),
            startDate: startDate.toIso8601String(),
            userTypeData: userTypeData);
        Get.offAllNamed(
          AppRoutes.successfulPage,
        );
        await sendMessageServer(
            uid: id,
            title: "Congratulations",
            description:
                "Congratulation You have SuccessFully For getting $selectedDuration Subscription Pack",
            type: MessageType().congratulation());

        Get.offAllNamed(
          AppRoutes.successfulPage,
        );
      } catch (e) {
        Message().toast("Error updating subscription details: $e", error: true);
      }
    }
  }

  void handleExternalWalletSelected(ExternalWalletResponse response) {
    showAlertDialog(
        Get.context!, "External Wallet Selected", "${response.walletName}");
  }

  void showAlertDialog(BuildContext context, String title, String message) {
    Widget continueButton = ElevatedButton(
      child: const Text("Continue"),
      onPressed: () {
        Get.back();
      },
    );
    // set up the AlertDialog
    AlertDialog alert = AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [continueButton],
    );
    // show the dialog
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }
}
