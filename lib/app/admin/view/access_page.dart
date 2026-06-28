


import '../../../exports.dart';

class AccessPage extends StatefulWidget {
  const AccessPage({super.key});

  @override
  State<AccessPage> createState() => _AccessPageState();
}

class _AccessPageState extends State<AccessPage> {
  final controller = Get.put(AccessController());
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: AccessController(),
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: AppColors.fadeColor,
            leading: const CustomCircularButton(),
            title: const Text("Access Control"),
            centerTitle: true,
          ),
          body: body(),
        );
      },
    );
  }

  Widget body() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        gap(height: 40),
        Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(5),
          height: 100,
          width: 100,
          decoration: BoxDecoration(
              color: AppColors.fadeColor,
              borderRadius: BorderRadius.circular(15)),
          child: Center(
            child: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                    text: "${controller.creditCount}\n",
                    style: w_700.copyWith(
                        fontSize: 60, color: AppColors.blueColor),
                    children: const [TextSpan(text: "Credits", style: w_500)])),
          ),
        ),
         Text("You can give access to ${controller.userData?.memberPack} people"),
        MyTextFieldForm(
          readOnly: true,
          tfController: controller.passKeyController,
          topPadding: 15,
          hintText: "00000000",
          horizontalPadding: 50,
          textAlign: TextAlign.center,
        ),
        CustomButton(
          onPressed: controller.passKeyController.text.isEmpty
              ? () {
                  controller.onTapGeneratePassKey();
                }
              : () {
                  String shareText =
                      "Your Pass Key is: ${controller.passKeyController.text}\n\n"
                      "Join LetWolf to streamline your lead management process! "
                      "Easily track, manage, and convert leads into customers. "
                      "Don’t miss out on optimizing your workflow!"
                      "Don’t share to anyone ";
                  Share.share(shareText);
                },
          text: controller.passKeyController.text.isEmpty
              ? "Click to Generate Passkey"
              : "Share",
          rightPadding: 50,
          leftPadding: 50,
          topPadding: 20,
          color: AppColors.blueColor,
          textColor: AppColors.whiteColor,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
          child: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                  text: "Buy more credits ",
                  style: const TextStyle(
                    color: AppColors.blueColor,
                    fontWeight: FontWeight.bold,
                  ),
                  children: [
                    TextSpan(
                      text: "to give access to more users(employees)",
                      style: w_500.copyWith(fontSize: 16),
                    ),
                  ])),
        ),
      ],
    );
  }
}
