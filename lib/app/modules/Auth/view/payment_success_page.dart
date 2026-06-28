import '../../../../exports.dart';

class SuccessFullPage extends StatefulWidget {
  const SuccessFullPage({super.key});

  @override
  State<SuccessFullPage> createState() => _SuccessFullPageState();
}

class _SuccessFullPageState extends State<SuccessFullPage> {
  String userType = "";
  String paymentId = "wait...";
  String subscriptionLastDay = DateTime.now().toString();

  @override
  void initState() {
    super.initState();
    _navigateToNextScreen();
  }

  void _navigateToNextScreen() async {
    // Small delay to simulate loading
    await Future.delayed(const Duration(milliseconds: 100));

    final auth = FirebaseAuth.instance;
    final user = auth.currentUser;

    if (user != null) {
      final userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();

      userType = userDoc["user_type"];
      setState(() {
        paymentId = userDoc["payment_id"];
        subscriptionLastDay = userDoc["subscription_last_day"];
      });

      // Redirecting after a delay
      await Future.delayed(const Duration(seconds: 10));
      if (userType == "my_self") {
        Get.offAllNamed(AppRoutes.mainScreen,
            arguments: {"expire": false, "user_type": userType});
      } else {
        Get.offAllNamed(AppRoutes.startPage,
            arguments: {"expire": false, "user_type": userType});
      }
    } else {
      Get.offAllNamed(AppRoutes.loginScreen);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              paymentCheck,
              height: Get.width / 2,
              width: Get.width / 2,
            ),
            gap(height: 20),
            Text(
              "Thank You!",
              style: w_700.copyWith(fontSize: 45, color: AppColors.blueColor),
            ),
            Text(
              "Payment done successfully",
              style: w_700.copyWith(fontSize: 22),
            ),
            gap(height: 20),
            Text(
              "You will be redirected to the home page shortly or click below to return to the home page.",
              style: w_500.copyWith(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            gap(height: 20),
            CustomButton(
              width: Get.width / 2,
              color: AppColors.blueColor,
              textColor: AppColors.whiteColor,
              onPressed: () {
                if (userType == "team_admin") {
                  Get.offAllNamed(AppRoutes.startPage,
                      arguments: {"expire": false, "user_type": userType});
                } else {
                  Get.offAllNamed(AppRoutes.mainScreen,
                      arguments: {"expire": false, "user_type": userType});
                }
              },
              text: "Home",
            ),
            _buildTransactionInfo(),
          ],
        ),
      ),
    );
  }

  Widget _buildTransactionInfo() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      margin: const EdgeInsets.symmetric(vertical: 25),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildTransactionDetail("Transaction ID", paymentId),
          _buildTransactionDetail("Paid On", dateConverter(subscriptionLastDay)),
        ],
      ),
    );
  }

  Widget _buildTransactionDetail(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: w_700.copyWith(fontSize: 16),
        ),
        Text(value),
      ],
    );
  }

  String dateConverter(String date) {
    DateTime dateTime = DateTime.parse(date);
    return '${dateTime.day.toString().padLeft(2, '0')}/'
        '${dateTime.month.toString().padLeft(2, '0')}/'
        '${dateTime.year}';
  }
}
