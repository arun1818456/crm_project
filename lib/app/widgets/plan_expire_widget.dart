

import 'dart:ui';

import '../../exports.dart';

class PlainValidate extends StatelessWidget {
  final Widget child;
  final bool planExpire;
  final String userType;

  const PlainValidate({
    super.key,
    required this.child,
    this.planExpire = false,
    required this.userType,
  });

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: planExpire,
      child: Stack(
        children: [
          child,
          if (planExpire)
            const ModalBarrier(
              dismissible: false,
              color: Colors.black45,
            ),
          if (planExpire)
            BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 1.0, sigmaY: 1.0),
              child: Container(
                padding: const EdgeInsets.all(15),
                color: Colors.white.withOpacity(0.7), // White with some opacity
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset(
                        appLogo,
                        height: Get.width / 3,
                        width: Get.width / 3,
                      ),
                      gap(height: 20, width: Get.width),
                      RichText(
                        text: TextSpan(
                          children: [
                             TextSpan(
                                text: "Your subscription plan has expired. To continue ",
                                style: w_500.copyWith(fontSize: 21)
                            ),TextSpan(
                              text:userType=="team_member"?"contact your Admin": "enjoying our services",
                              style: w_700.copyWith( fontWeight: FontWeight.bold), // Highlight style
                            ),
                            TextSpan(
                              text:userType== "team_member"?"to make the payment or click here to renew it yourself":". Please renew your subscription.",
                              style: w_500.copyWith(fontSize: 21),
                            ),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),
                      CustomButton(
                        leftPadding: 16,rightPadding: 16,topPadding: 20,
                        onPressed: () {},
                        text: "Renew Now",
                        color: AppColors.blueColor,
                        textColor: AppColors.whiteColor,
                      )
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
